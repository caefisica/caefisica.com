// Compiles every Typst figure in content/ to an SVG in assets/figuras/, which
// the svg shortcode inlines. With --watch it recompiles a figure when it
// changes. The pipeline is documented in docs/en/architecture.md.
import { stat, watch } from "node:fs/promises";
import { dirname, join, relative } from "node:path";
import { $, Glob } from "bun";

const CONTENT = "content";
const OUTPUT = "assets/figuras";
const LIBRARY = "assets/typst/figura.typ";
// Typst starts a process per figure; more at once only queue on the CPU.
const PARALLEL = navigator.hardwareConcurrency;

// The colours of figura.typ, keyed by hex, and the theme variable each becomes.
// cetz draws in black and fills with white unless a figure says otherwise.
const THEME: Record<string, string> = {
  "000000": "var(--fg)",
  "1f2130": "var(--fg)",
  "6b6d7a": "var(--muted)",
  "5e6ad2": "var(--accent)",
  c2410c: "var(--figure-warm)",
  ffffff: "var(--bg)",
};
const PAINT = /\b(fill|stroke)="#([0-9a-f]{6})([0-9a-f]{2})?"/gi;
// Typst names glyphs and clip paths by their content, so two figures on one
// page would repeat an id. Each figure prefixes its own.
const ID = /\bid="([^"]+)"|\bhref="#([^"]+)"|url\(#([^)]+)\)/g;
// Typst sizes the SVG in points. One point is 4/3 of a CSS pixel, so 12pt text
// prints at the 16px of the page.
const SIZE =
  /^<svg viewBox="0 0 ([\d.]+) ([\d.]+)" width="[\d.]+pt" height="[\d.]+pt"/;

export function theme(svg: string, prefix: string): string {
  const size = svg.match(SIZE);
  if (!size) throw new Error("Typst wrote an SVG without its usual size");
  const [width, height] = [size[1], size[2]].map((pt) =>
    Math.round((Number(pt) * 4) / 3),
  );
  return svg
    .replace(
      SIZE,
      `<svg viewBox="0 0 ${size[1]} ${size[2]}" width="${width}" height="${height}"`,
    )
    .replace(PAINT, (paint, property: string, hex: string, alpha?: string) => {
      const variable = THEME[hex.toLowerCase()];
      if (!variable) return paint;
      const opacity = alpha
        ? ` ${property}-opacity="${(parseInt(alpha, 16) / 255).toFixed(3)}"`
        : "";
      return `${property}="${variable}"${opacity}`;
    })
    .replace(ID, (_, id?: string, href?: string, url?: string) =>
      id
        ? `id="${prefix}-${id}"`
        : href
          ? `href="#${prefix}-${href}"`
          : `url(#${prefix}-${url})`,
    );
}

const target = (source: string) =>
  join(OUTPUT, relative(CONTENT, source)).replace(/\.typ$/, ".svg");

async function modified(file: string): Promise<number> {
  return (await stat(file).catch(() => undefined))?.mtimeMs ?? 0;
}

async function compile(source: string): Promise<void> {
  const output = target(source);
  const raw = `${output}.raw`;
  await $`mkdir -p ${dirname(output)}`;
  const result =
    await $`typst compile --root . --ignore-system-fonts --format svg ${source} ${raw}`
      .nothrow()
      .quiet();
  if (result.exitCode !== 0) {
    throw new Error(`${source}: ${result.stderr.toString().trim()}`);
  }
  const prefix = `f${Bun.hash(source).toString(36)}`;
  await Bun.write(output, theme(await Bun.file(raw).text(), prefix));
  await $`rm -f ${raw}`;
}

// A figure is compiled again when it or figura.typ is newer than its SVG.
async function render(): Promise<void> {
  const library = await modified(LIBRARY);
  const sources = await Array.fromAsync(
    new Glob("**/*.typ").scan({ cwd: CONTENT, absolute: false }),
  );
  const stale: string[] = [];
  for (const file of sources.map((name) => join(CONTENT, name))) {
    const built = await modified(target(file));
    if (built < Math.max(library, await modified(file))) stale.push(file);
  }
  const failures: string[] = [];
  for (let start = 0; start < stale.length; start += PARALLEL) {
    const batch = stale.slice(start, start + PARALLEL).map((file) =>
      compile(file).catch((error: Error) => {
        failures.push(error.message);
      }),
    );
    await Promise.all(batch);
  }
  if (failures.length) throw new Error(failures.join("\n\n"));
  if (stale.length)
    console.log(`${stale.length} figures compiled to ${OUTPUT}`);
}

if (import.meta.main) {
  await render();
  if (process.argv.includes("--watch")) {
    let queue = Promise.resolve();
    const follow = async (dir: string) => {
      for await (const { filename } of watch(dir, { recursive: true })) {
        if (!filename?.endsWith(".typ")) continue;
        queue = queue.then(() =>
          render().catch((error) => console.error(error)),
        );
      }
    };
    await Promise.all([follow(CONTENT), follow(dirname(LIBRARY))]);
  }
}
