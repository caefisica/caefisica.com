// Fails when a reader cannot open a Drive file or folder the site links. A
// link in the text leads to the drive index (layouts/_partials/site/drive-url.html),
// whose /id/ route answers a relative redirect to the item's page when it
// holds the item and an absolute one to Google when it does not. Any other
// link, and a lesson of a Drive playlist, opens on Google. A visitor has no
// Google login, so the check sends none and follows no redirect: Drive answers
// 200 for a public item, 401 (file) or 302 to the login page (folder) for a
// private one, and 404 for a deleted one. Only 200 passes. lychee skips
// drive.google.com, so this script owns those links.
import { Glob } from "bun";

const TEXT = ["content/**/*.{md,yaml}", "config/**/*.toml"];
const PLAYLISTS = "data/playlists/*.json";
const LINK =
  /https:\/\/drive\.google\.com\/(?:file\/d|drive\/(?:u\/\d+\/)?folders)\/([\w-]+)/g;
const CONCURRENCY = 8;
const ATTEMPTS = 4;
const { driveIndex } = Bun.TOML.parse(
  await Bun.file("config/_default/params.toml").text(),
) as { driveIndex: string };

// Drive id → the URL a visitor opens on Google, the first file that links it,
// and whether the site sends the reader through the drive index.
const links = new Map<
  string,
  { url: string; source: string; indexed: boolean }
>();

function add(id: string, url: string, source: string, indexed: boolean) {
  if (!links.has(id)) links.set(id, { url, source, indexed });
}

for (const pattern of TEXT) {
  for await (const file of new Glob(pattern).scan(".")) {
    const text = await Bun.file(file).text();
    for (const match of text.matchAll(LINK)) {
      const id = match[1]!;
      const url = match[0].includes("/folders/")
        ? `https://drive.google.com/drive/folders/${id}`
        : `https://drive.google.com/file/d/${id}/view`;
      add(id, url, file, true);
    }
  }
}

// Lessons of a Drive playlist play from layouts/_partials/videos/lesson-url.html.
for await (const file of new Glob(PLAYLISTS).scan(".")) {
  const data = await Bun.file(file).json();
  if (data.host !== "drive") continue;
  for (const lesson of data.lessons as { id: string }[]) {
    add(
      lesson.id,
      `https://drive.google.com/file/d/${lesson.id}/view`,
      file,
      false,
    );
  }
}

async function head(url: string): Promise<Response> {
  for (let attempt = 1; ; attempt++) {
    const response = await fetch(url, { method: "HEAD", redirect: "manual" });
    const retry = response.status === 429 || response.status >= 500;
    if (!retry || attempt === ATTEMPTS) return response;
    await Bun.sleep(2 ** attempt * 1000);
  }
}

async function inIndex(id: string): Promise<boolean> {
  const response = await head(`${driveIndex}/id/${id}`);
  return response.headers.get("location")?.startsWith("/") ?? false;
}

const queue = [...links.entries()];
const dead: { url: string; source: string; status: number }[] = [];
await Promise.all(
  Array.from({ length: CONCURRENCY }, async () => {
    for (let entry = queue.pop(); entry; entry = queue.pop()) {
      const [id, link] = entry;
      if (link.indexed && (await inIndex(id))) continue;
      const { status } = await head(link.url);
      if (status !== 200) dead.push({ ...link, status });
    }
  }),
);

for (const { status, url, source } of dead.sort((a, b) =>
  a.source.localeCompare(b.source),
)) {
  console.error(`${status} ${url} (${source})`);
}
if (dead.length) {
  console.error(`${dead.length} of ${links.size} Drive links do not open.`);
  process.exit(1);
}
console.log(`All ${links.size} Drive links open.`);
