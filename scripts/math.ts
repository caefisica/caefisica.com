// Renders every LaTeX formula in content/, transcripts/ and publication titles
// to MathML with Typst and writes assets/math.json, which layouts/_partials/math/formula.html reads. With
// --watch it keeps running and renders the formulas that a change adds. The
// pipeline is documented in docs/en/architecture.md.
import { watch } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { $, Glob } from "bun";
import { adapt } from "./mathml";

// The Markdown that pages print.
const SOURCES = ["content", "transcripts"];
const OUTPUT = "assets/math.json";
// The data files whose "title" fields layouts/_partials/research/title.html
// prints.
const TITLES = ["physicists.json", "groups.json", "researchers/*.json"];

// layouts/_partials/math/text.html finds formulas with the same pattern.
const FORMULA = /\$\$(.+?)\$\$|\\\[(.+?)\\\]|\$([^$]+?)\$|\\\((.+?)\\\)/gs;
const REFERENCE = /^\\eqref\{(.+)\}$/;
const TAG = /\\tag\{([^}]*)\}/;
// Goldmark reads these lines as a list, a heading, the end of a paragraph or,
// since markup.toml turns on block attributes, an attribute list such as {},
// {#id}, {.class} or {k=v} (a group like {p'} is not one). It does so before it
// looks for formulas, so the page prints the LaTeX source or drops it.
const MARKDOWN_LINE =
  /\n[ \t]*(?:(?:[-+*]|1[.)]|#{1,6})[ \t].*|\{[ \t]*(?:[}#.]|[A-Za-z_:][\w:.-]*[ \t]*=).*|=+[ \t]*(?=\n)|(?=\n))/;
// math/text.html takes the formulas out of a transcript before goldmark.
const TRANSCRIPT = /^transcripts\//;
// A bar on its own, or else one of the places where a bar has another meaning:
// a sized delimiter, a double bar or the columns of an array.
const BAR =
  /(\\(?:left|right|middle|[bB]igg?[lrm]?)\s*(?:\||\\vert)|\\\||\\begin\{array\}\s*\{[^}]*\})|\||\\vert(?![a-zA-Z])/g;

// The extra space of a row end such as \\[2pt]. MiTeX prints it as text, and
// math.css already spaces the rows.
const ROW_GAP = /\\\\\s*\[\s*-?[\d.]+\s*(?:pt|em|ex|mm|cm)\s*\]/g;

// MiTeX writes some commands with layout elements, which Typst leaves out of
// MathML. The scope gives those commands a form that MathML has. math.css draws
// the boxed, overline and underline rows. Typst splits the words of a \text at
// its punctuation and drops the spaces there, so prose writes them as one
// element; a browser trims a plain space at its ends. MiTeX writes N_1! as
// N_(1)!, where Typst reads the factorial as part of the subscript.
const PREAMBLE = String.raw`#import "@preview/mitex:0.2.7": mitex-convert, mitex-scope
#let row(class, body) = html.elem("mrow", attrs: (class: class), math.equation(body))
#let letters(it) = if it.has("text") { it.text } else if it.has("children") { it.children.map(letters).join() } else if it.has("body") { letters(it.body) }
#let operator(it) = { let name = letters(it); math.op(if name in (none, "") { math.upright(it) } else { name.trim() }) }
#let sides = (l: left, c: center, r: right)
#let side(columns) = { let first = letters(columns).clusters().find(it => it in sides); sides.at(first, default: center) }
#let words(it) = if it.has("text") { it.text } else if it.has("children") { it.children.map(words).join(default: "") } else if it.func() == smartquote { if it.double { "\"" } else { "\u{2019}" } } else { " " }
#let prose(it) = math.class("normal", words(it).replace(regex("^ | $"), "\u{a0}"))
#let scope = mitex-scope + (
  textmath: prose,
  boxed: row.with("boxed"),
  operatorname: operator,
  aligned: it => math.display(it),
  alignedat: (arg0: none, it) => math.display(it),
  mitexarray: (arg0: none, ..rows) => math.mat(delim: none, align: side(arg0), ..rows),
)
#show math.overline: it => row("overline", it.body)
#show math.underline: it => row("underline", it.body)
#let convert(tex) = mitex-convert(mode: "math", tex).replace(regex("([^\\\\]\\))!"), it => it.captures.first() + " !")
#let formula(tex, block) = html.elem("section", math.equation(block: block, eval("$" + convert(tex) + "$", scope: scope)))
#let block(tex) = formula(tex, true)
#let inline(tex) = formula(tex, false)
`;
const PREAMBLE_LINES = PREAMBLE.split("\n").length - 1;

type Source = { type: "block" | "inline"; tex: string; file: string };
type Rendered = { html: string; tag?: string };

const rendered = new Map<string, Rendered>();
const broken = new Set<string>();

const source = (match: RegExpMatchArray) =>
  match[1] ?? match[2] ?? match[3] ?? match[4]!;
const collapse = (tex: string) => tex.replace(/\s+/g, " ").trim();

function add(formulas: Map<string, Source>, formula: Source): void {
  const key = new Bun.CryptoHasher("sha1")
    .update(`${formula.type} ${formula.tex}`)
    .digest("hex");
  if (!formulas.has(key)) formulas.set(key, formula);
}

async function findTitleFormulas(formulas: Map<string, Source>): Promise<void> {
  const files: string[] = [];
  for (const pattern of TITLES) {
    for await (const file of new Glob(pattern).scan("data")) {
      files.push(join("data", file));
    }
  }
  for (const file of files.sort()) {
    JSON.parse(await Bun.file(file).text(), (key, value) => {
      if (key !== "title" || typeof value !== "string") return value;
      for (const match of value.replace(/\$\$/g, () => "$").matchAll(FORMULA)) {
        add(formulas, { type: "inline", tex: collapse(source(match)), file });
      }
      return value;
    });
  }
}

async function findFormulas(): Promise<Map<string, Source>> {
  const formulas = new Map<string, Source>();
  const files: string[] = [];
  for (const dir of SOURCES) {
    for await (const file of new Glob("**/*.md").scan(dir)) {
      files.push(join(dir, file));
    }
  }
  for (const file of files.sort()) {
    const text = await Bun.file(file).text();
    const tags = new Set<string>();
    const references = new Set<string>();
    for (const match of text.matchAll(FORMULA)) {
      const block = match[1] ?? match[2];
      const lineStart = text.lastIndexOf("\n", match.index) + 1;
      const quoted = /^\s*>/.test(text.slice(lineStart, match.index));
      const raw = source(match);
      const tex = collapse(quoted ? raw.replace(/\n\s*> ?/g, "\n") : raw);
      const split = block?.match(MARKDOWN_LINE);
      if (split && !TRANSCRIPT.test(file)) {
        console.error(
          `${file}: Markdown splits a formula at "${split[0].trim()}". Join that line to the one before it.`,
        );
        process.exitCode = 1;
      }
      const reference = tex.match(REFERENCE);
      if (reference) {
        references.add(reference[1]!);
        continue;
      }
      const tag = tex.match(TAG);
      if (tag) tags.add(tag[1]!);
      const type = block === undefined ? "inline" : "block";
      add(formulas, { type, tex, file });
    }
    for (const reference of references) {
      if (tags.has(reference)) continue;
      console.error(
        `${file}: \\eqref{${reference}} has no \\tag{${reference}}`,
      );
      process.exitCode = 1;
    }
  }
  await findTitleFormulas(formulas);
  return formulas;
}

// MiTeX leaves a space after a plain bar, which Typst draws: |x| comes out as
// | x |. An ordinary symbol has no such space. The tag is left out because the
// page puts the number beside the formula. A braced comma, the decimal comma
// 2{,}5, is an ordinary symbol in TeX, but MiTeX drops the braces and Typst
// spaces it as punctuation.
const toMitex = (tex: string) =>
  tex
    .replace(TAG, "")
    .replace(ROW_GAP, "\\\\ ")
    .replace(BAR, (_, other?: string) => other ?? "\\mathord{|}")
    .replace(/\{,\}/g, "\\mathord{,}")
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
    // Typst can write download progress before the error.
    const reason = error.match(/^error:.*$/m)?.[0] ?? error.trim();
    console.warn(`${file}: ${reason}\n  ${tex}`);
    broken.add(key);
    pending = pending.filter(([other]) => other !== key);
  }
  if (!pending.length) return;
  const html = await Bun.file(`${base}.html`).text();
  const sections = [...html.matchAll(/<section>(.*?)<\/section>/gs)];
  if (sections.length !== pending.length) {
    throw new Error(
      `Typst wrote ${sections.length} of ${pending.length} formulas`,
    );
  }
  for (const [index, [key, { type, tex }]] of pending.entries()) {
    rendered.set(key, {
      html: adapt(sections[index]![1]!, type),
      tag: tex.match(TAG)?.[1],
    });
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
  for (const dir of SOURCES) {
    watch(dir, { recursive: true }, (_, file) => {
      if (!file?.endsWith(".md")) return;
      clearTimeout(timer);
      timer = setTimeout(() => {
        last = last.then(render).catch((error) => console.error(error));
      }, 50);
    });
  }
}
