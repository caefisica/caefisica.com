// Renders every LaTeX formula in content/ to SVG with Typst and writes
// assets/math.json, which layouts/_partials/math/formula.html reads. With
// --watch it keeps running and renders the formulas that a change adds. The
// pipeline is documented in docs/en/architecture.md.
import { watch } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { $, Glob } from "bun";

const CONTENT = "content";
const OUTPUT = "assets/math.json";

// layouts/_partials/math/text.html finds formulas with the same pattern.
const FORMULA = /\$\$(.+?)\$\$|\\\[(.+?)\\\]|\$([^$]+?)\$|\\\((.+?)\\\)/gs;
const REFERENCE = /^\\eqref\{(.+)\}$/;
const TAG = /\\tag\{([^}]*)\}/;
// A bar on its own, or else one of the places where a bar has another meaning:
// a sized delimiter, a double bar or the columns of an array.
const BAR =
  /(\\(?:left|right|middle|[bB]igg?[lrm]?)\s*(?:\||\\vert)|\\\||\\begin\{array\}\s*\{[^}]*\})|\||\\vert(?![a-zA-Z])/g;

// Typst lets an inline formula overflow its line by part of the paragraph
// leading. The measurements use a leading so large that none of it counts.
const PREAMBLE = String.raw`#import "@preview/mitex:0.2.7": mi, mitex
#set text(font: "New Computer Modern", size: 10pt, top-edge: "bounds", bottom-edge: "bounds")
#let height(it, edge) = measure({ set par(leading: 100em); set text(bottom-edge: edge); it }).height
#let formula(it, depth) = html.elem("section", attrs: (depth: str(calc.round(depth / 10pt, digits: 3))), html.frame(it))
#let block(tex) = formula(mitex(tex), 0pt)
#let inline(tex) = { let it = mi(tex); context formula(it, height(it, "bounds") - height(it, "baseline")) }
`;
const PREAMBLE_LINES = PREAMBLE.split("\n").length - 1;

type Source = { type: "block" | "inline"; tex: string; file: string };
type Rendered = { svg: string; glyphs: string[]; tag?: string };

const rendered = new Map<string, Rendered>();
const broken = new Set<string>();
// Typst names a glyph with a 32-digit hash. The pages use a short id instead.
const glyphs = new Map<string, { id: string; symbol: string }>();

async function findFormulas(): Promise<Map<string, Source>> {
  const formulas = new Map<string, Source>();
  const files = await Array.fromAsync(new Glob("**/*.md").scan(CONTENT));
  for (const file of files.sort()) {
    const text = await Bun.file(join(CONTENT, file)).text();
    const tags = new Set<string>();
    const references = new Set<string>();
    for (const match of text.matchAll(FORMULA)) {
      const block = match[1] ?? match[2];
      const lineStart = text.lastIndexOf("\n", match.index) + 1;
      const quoted = /^\s*>/.test(text.slice(lineStart, match.index));
      const source = block ?? match[3] ?? match[4]!;
      const tex = (quoted ? source.replace(/\n\s*> ?/g, "\n") : source)
        .replace(/\s+/g, " ")
        .trim();
      const reference = tex.match(REFERENCE);
      if (reference) {
        references.add(reference[1]!);
        continue;
      }
      const tag = tex.match(TAG);
      if (tag) tags.add(tag[1]!);
      const type = block === undefined ? "inline" : "block";
      const key = new Bun.CryptoHasher("sha1")
        .update(`${type} ${tex}`)
        .digest("hex");
      if (!formulas.has(key)) formulas.set(key, { type, tex, file });
    }
    for (const reference of references) {
      if (tags.has(reference)) continue;
      console.error(
        `${file}: \\eqref{${reference}} has no \\tag{${reference}}`,
      );
      process.exitCode = 1;
    }
  }
  return formulas;
}

const round = (svg: string) =>
  svg.replace(/\d+\.\d{3,}/g, (n) => String(Number(Number(n).toFixed(2))));

function glyphId(hash: string, shape: string): string {
  const known = glyphs.get(hash);
  if (known) return known.id;
  const id = `m_${glyphs.size.toString(36)}`;
  const symbol = `<symbol id="${id}" overflow="visible">${round(shape)}</symbol>`;
  glyphs.set(hash, { id, symbol });
  return id;
}

// The formulas of a page share one set of <symbol> elements, and each drawing
// takes the color of the text around it.
function compact(svg: string, { type, tex }: Source, depth: string): Rendered {
  const used = new Map<string, string>();
  const drawing = svg
    .replace(/^<svg[^>]*>/, "")
    .replace(
      /<symbol id="(\w+)"[^>]*>(.*?)<\/symbol>/gs,
      (_, hash: string, shape: string) => {
        used.set(hash, glyphId(hash, shape));
        return "";
      },
    )
    .replace(/<defs[^>]*>\s*<\/defs>/g, "")
    .replace(/xlink:href="#(\w+)"/g, (_, hash) => `href="#${used.get(hash)}"`)
    .replace(/ (fill="#000000"|fill-rule="nonzero"|[xy]="0")/g, "")
    .replace(/ stroke-(linecap="butt"|linejoin="miter"|miterlimit="4")/g, "")
    .replace(/"#000000"/g, '"currentColor"');
  const [, width, height] = svg.match(/width: ([\d.]+)em; height: ([\d.]+)em/)!;
  const [, viewBox] = svg.match(/viewBox="([^"]+)"/)!;
  const em = (n: string) => `${Number(Number(n).toFixed(3))}em`;
  const align = type === "inline" ? `;vertical-align:-${em(depth)}` : "";
  const style = `width:${em(width!)};height:${em(height!)}${align}`;
  // A formula that is only a \tag has no drawing, and Hugo's minifier writes the
  // rest of a page wrongly after an empty <svg>.
  const empty = Number(width) === 0;
  return {
    svg: empty
      ? ""
      : `<svg class="math" role="img" aria-label="${Bun.escapeHTML(tex)}" viewBox="${round(viewBox!)}" style="${style}">${round(drawing)}`,
    glyphs: [...used.values()],
    tag: tex.match(TAG)?.[1],
  };
}

// MiTeX leaves a space after a plain bar, which Typst draws: |x| comes out as
// | x |. An ordinary symbol has no such space. The tag is left out because the
// page puts the number beside the formula.
const toMitex = (tex: string) =>
  tex
    .replace(TAG, "")
    .replace(BAR, (_, other?: string) => other ?? "\\mathord{|}")
    .trim();

// Typst stops at the first formula that it cannot read. Its error names the
// line, so the loop drops that formula and compiles the rest.
async function compile(formulas: [string, Source][]): Promise<void> {
  const base = join(tmpdir(), `caefisica-math-${process.pid}`);
  let pending = formulas;
  while (pending.length) {
    const lines = pending.map(
      ([, { type, tex }]) => `#${type}(${JSON.stringify(toMitex(tex))})`,
    );
    await Bun.write(`${base}.typ`, PREAMBLE + lines.join("\n"));
    const result =
      await $`typst compile --ignore-system-fonts --features html --format html ${base}.typ ${base}.html`
        .nothrow()
        .quiet();
    if (result.exitCode === 0) break;
    const error = result.stderr.toString();
    const line = [...error.matchAll(/caefisica-math-\d+\.typ:(\d+):/g)]
      .map((match) => Number(match[1]) - PREAMBLE_LINES - 1)
      .find((index) => index >= 0);
    const failed = line === undefined ? undefined : pending[line];
    if (!failed) throw new Error(error);
    const [key, { file, tex }] = failed;
    console.warn(`${file}: ${error.split("\n", 1)[0]}\n  ${tex}`);
    broken.add(key);
    pending = pending.filter(([other]) => other !== key);
  }
  if (!pending.length) return;
  const html = await Bun.file(`${base}.html`).text();
  const sections = [
    ...html.matchAll(/<section depth="([^"]*)">(.*?)<\/section>/gs),
  ];
  if (sections.length !== pending.length) {
    throw new Error(
      `Typst drew ${sections.length} of ${pending.length} formulas`,
    );
  }
  for (const [index, [key, source]] of pending.entries()) {
    const [, depth, svg] = sections[index]!;
    rendered.set(key, compact(svg!, source, depth!));
  }
  await $`rm -f ${base}.typ ${base}.html`;
}

async function render(): Promise<void> {
  const formulas = await findFormulas();
  const missing = [...formulas].filter(
    ([key]) => !rendered.has(key) && !broken.has(key),
  );
  await compile(missing);
  const output = JSON.stringify({
    formulas: Object.fromEntries(
      [...formulas.keys()]
        .filter((key) => rendered.has(key))
        .map((key) => [key, rendered.get(key)]),
    ),
    glyphs: Object.fromEntries(
      [...glyphs.values()].map(({ id, symbol }) => [id, symbol]),
    ),
  });
  const file = Bun.file(OUTPUT);
  if ((await file.exists()) && (await file.text()) === output) return;
  await Bun.write(OUTPUT, output);
  console.log(`${missing.length} formulas rendered to ${OUTPUT}`);
}

await render();

if (process.argv.includes("--watch")) {
  process.exitCode = 0;
  let last = Promise.resolve();
  let timer: Timer | undefined;
  watch(CONTENT, { recursive: true }, (_, file) => {
    if (!file?.endsWith(".md")) return;
    clearTimeout(timer);
    timer = setTimeout(() => {
      last = last.then(render).catch((error) => console.error(error));
    }, 50);
  });
}
