# Architecture

[Español](../es/architecture.md)

The site is a Hugo project with no external theme: templates, styles and scripts
live here. `hugo` generates static HTML in `public/`, `pagefind` indexes it and
the Cloudflare Worker `web` serves that folder (see
[deployment](despliegue.md)). There is no server code.

```text
content/ + data/ + config/ ──▶ layouts/ ──▶ hugo ──▶ pagefind ──▶ public/ ──▶ Cloudflare
                               assets/ ──▶ esbuild + Tailwind CSS
```

## The path of a page

We follow the guide of the course `CBE013`
([`content/unmsm/pregrado/plan-2018/CBE013/_index.md`](../../content/unmsm/pregrado/plan-2018/CBE013/_index.md)),
published at `/unmsm/pregrado/plan-2018/cbe013/` (Hugo lowercases addresses).

**The content.** The guide is a branch bundle: `_index.md` carries the front
matter (`id`, `credits`, `prerequisites`, `semester`, `contributors`) and the
Markdown body; the `books-*.yaml` and `playlists.yaml` files and the term
folders (`2022-I/…`) are its resources and child pages. How `content/` is
organised: [content](contenido.md).

**The template.** [`content/unmsm/_index.md`](../../content/unmsm/_index.md)
sets `type: docs` and `showInformationBox: true` in `cascade` for the whole
section, and
[`content/unmsm/pregrado/plan-2018/_index.md`](../../content/unmsm/pregrado/plan-2018/_index.md)
sets `layout: "single"` for its descendants of type `section`. Hugo resolves
`type` + `layout` to
[`layouts/docs/single.html`](../../layouts/docs/single.html), which defines the
`main` block of [`layouts/baseof.html`](../../layouts/baseof.html). `baseof`
wraps every page: `head`, header, the content inside `data-pagefind-body` and
the footer scripts.

**The partials.** The partials in
[`layouts/_partials/`](../../layouts/_partials) are grouped by function: `site/`
(header, footer, `<head>`, scripts), `docs/` (guides and syllabi), `article/`
(pieces of any article), `data/` (lookups in the content), `media/` (images and
PDFs), `ui/` (icons, dates, avatars), and `home/` and `search/` for their pages.
`single.html` calls
[`docs/layout.html`](../../layouts/_partials/docs/layout.html) with the body of
[`docs/guide.html`](../../layouts/_partials/docs/guide.html):

- `docs/layout.html` builds the frame: the section menu, whose title links to
  the first section; breadcrumbs from below that section (one line; on narrow
  screens, only the link to the parent), title, body, footer, previous/next
  pagination, comments and, from `xl`, the table of contents
  (`article/toc.html`), which `toc: false` hides.
- [`docs/sidebar.html`](../../layouts/_partials/docs/sidebar.html) draws the
  menu with [`docs/tree.html`](../../layouts/_partials/docs/tree.html), which
  walks the section with
  [`docs/nav-node.html`](../../layouts/_partials/docs/nav-node.html). A section
  whose courses have `semester` is a curriculum: its courses group into one
  "Ciclo N" branch per term, with
  [`docs/semesters.html`](../../layouts/_partials/docs/semesters.html).
- [`article/byline.html`](../../layouts/_partials/article/byline.html) resolves
  each slug of `contributors` to its page `/personas/<slug>/` with
  `data/person.html` and draws date, authors and reading time.
- [`docs/course-info.html`](../../layouts/_partials/docs/course-info.html) draws
  the course data (code, credits, prerequisites, lecturers and terms with
  `silabo*.pdf`) on pages with `showInformationBox` and `id`. Each `professor`
  slug resolves with `data/person.html`.
- [`article/page-footer.html`](../../layouts/_partials/article/page-footer.html)
  puts the date of the last commit and the "Edita esta página" link.
- The syllabus `2022-I/index.md` uses `layout: "offering"`:
  [`layouts/docs/offering.html`](../../layouts/docs/offering.html) passes to
  `docs/layout.html` the body of `docs/offering.html`, which shows the lecturer
  with `docs/offering-info.html` and each `silabo*.pdf` of the bundle as a
  document (`media/document.html`, see the PDF viewer below).

**The shortcodes.** The body uses `infobox-alert` and `resource-table`
([`layouts/_shortcodes/`](../../layouts/_shortcodes), see
[shortcodes](shortcodes.md)). `resource-table` calls `docs/resource-table.html`,
which does `Get` on the YAML inside the bundle and unmarshals it with
`transform.Unmarshal` into a list of rows, one per book or playlist, with a
button per link.

**The styles and the scripts.**

- [`site/head/styles.html`](../../layouts/_partials/site/head/styles.html)
  compiles a stylesheet with `css.TailwindCSS` (Tailwind v4). The rules live in
  three files: [`assets/css/site.css`](../../assets/css/site.css) (tokens, base
  and components every page uses),
  [`assets/css/docs.css`](../../assets/css/docs.css) (tables, code, Markdown,
  documentation menus and pagination) and
  [`assets/css/math.css`](../../assets/css/math.css) (formulas and their fonts).
  Two entry points import them:
  - [`assets/css/app.css`](../../assets/css/app.css), for every page except the
    home page, imports the three. Hugo generates `hugo_stats.json`
    (`build.buildStats.enable`) and `app.css` reads it with `@source`: only the
    utilities the templates use are emitted.
  - [`assets/css/home.css`](../../assets/css/home.css), for the home page,
    imports only `site.css` and takes the utilities of the templates the home
    page paints, so the stylesheet that blocks its first paint is small. A rule
    the home page does not use goes in `docs.css`.

  Both are linked fingerprinted.

- [`site/head/scripts.html`](../../layouts/_partials/site/head/scripts.html)
  inlines `assets/js/color-mode.ts` to apply the theme before first paint.
- [`site/scripts.html`](../../layouts/_partials/site/scripts.html) compiles the
  `.ts` files of `assets/js/` with `js.Build` (esbuild) through
  `site/script.html`. The base bundle gathers the navigation
  (`assets/js/navigation.ts`), keyboard focus on scrolling tables and formulas
  (`scroll-focus.ts`), instant.page according to `params.toml`, and clipboard
  only if the content has a `<pre>`; highlight.js and `math.ts` (copying
  formulas) load only where they are used, and the video player (`player.ts`)
  only on the pages of `/videos/` and on YouTube or Facebook talks, and the mp4
  one (`video.ts`) only on Educast ones. The search (`assets/js/search.ts`, over
  the Pagefind API) loads on every page, with its Ctrl/⌘ K and `/` shortcuts;
  its dialog is in
  [`search/dialog.html`](../../layouts/_partials/search/dialog.html). The base
  bundle and the search are requested after `load` and the first paint
  (`site/load-after.html`).
- [`media/document.html`](../../layouts/_partials/media/document.html) draws a
  PDF as a document: title, size, "Descargar" and, with `open`, the viewer open;
  without `open`, "Ver" unfolds it. It marks the page with `.Store.Set "pdf"`,
  and `site/scripts.html` then loads
  [`assets/js/pdf-viewer.ts`](../../assets/js/pdf-viewer.ts), which imports
  pdf.js only when a viewer opens and draws one page at a time on a `<canvas>`.
  If the PDF does not load, the viewer shows the error and leaves the "Abrir en
  otra pestaña" link.
- `module.toml` mounts `pdfjs-dist` from `node_modules` in `assets/js/vendor/`,
  and the Jost fonts (`.woff2` only) in `static/fonts/jost/`.
  `assets/js/vendor/` is not edited. The Jost `@font-face` rules are in
  `site.css`, and `site/head/fonts.html` preloads the upright Jost.

**The formulas.** Hugo cannot run Typst, so
[`scripts/math.ts`](../../scripts/math.ts) runs first. It finds every LaTeX
formula in `content/`, in `transcripts/` and in the publication titles of
`data/`, translates it with the
[MiTeX](https://typst.app/universe/package/mitex) package and exports it as
MathML with Typst. [`scripts/mathml.ts`](../../scripts/mathml.ts) then corrects
what browsers draw differently from Typst. The result is `assets/math.json`,
which git ignores: the MathML of each formula, under a key made from its type
and text.

- [`_markup/render-passthrough.html`](../../layouts/_markup/render-passthrough.html)
  receives from goldmark the formulas of a page with `math: true`, and
  `math/formula.html` places the MathML of each one. In transcriptions,
  `math/text.html` finds them in the text. Its pattern and the key are repeated
  in `scripts/math.ts`: change them together. `research/title.html` draws the
  formulas of a publication title the same way.
- The browser draws the formulas, without a script. Their text can be selected,
  and a screen reader reads the MathML. The LaTeX goes in `data-tex`:
  `assets/js/math.ts` puts it in the copied text.
- The fonts in `static/fonts/math/` are parts of New Computer Modern Math that
  [`scripts/math-font.py`](../../scripts/math-font.py) cuts by the
  `unicode-range` of each rule in `math.css`. A page loads only the parts it
  uses. A character outside the ranges shows in another font: add it to a range
  and run the script again. The script also seats each accent mark on the
  baseline with a width, and makes fraction and root bars one pixel thick:
  without this, Safari and Chrome draw a `\vec` beside its letter and Safari
  drops the bars.
- No browser breaks a line inside `<math>`, so `scripts/mathml.ts` splits a long
  inline formula into several. A block formula wider than the column scrolls.
- The site search leaves formulas out, because their letters in a row are not
  words. Feed readers remove MathML, so the RSS feed uses a page's `description`
  when its summary has formulas.
- A formula that Typst cannot read stops the build. In a transcription or a
  publication title its source is shown instead: the first is still under
  review, and the second comes from the publisher.
- Typst's HTML output is experimental. When you raise the Typst version in
  `mise.toml` or the MiTeX version in `scripts/math.ts`, look at a page with
  formulas.

**The figures.** [`scripts/figures.ts`](../../scripts/figures.ts) compiles each
`.typ` file in `content/` to an SVG under `assets/figuras/`, at the same path,
which git ignores. It swaps the colours of
[`assets/typst/figura.typ`](../../assets/typst/figura.typ) for the theme's
variables, prefixes the SVG's ids so two figures on a page do not clash, and
sizes it in pixels. It skips a figure whose SVG is newer than the figure and
than `figura.typ`. The `svg` shortcode inlines the result
([shortcodes](shortcodes.md#svg)). A figure that Typst cannot compile stops the
build.

**The build.** `bun run build` runs `scripts/math.ts`, `scripts/figures.ts`,
`hugo --gc --minify` and `pagefind --site public`. `bun run dev` keeps
`scripts/math.ts` watching `content/` and `transcripts/`, and
`scripts/figures.ts` watching `content/` and `assets/typst/`, beside the Hugo
server. Hugo writes the pages, `_headers`, `_redirects` and `sitemap.xml` to
`public/`; Pagefind indexes `data-pagefind-body` and writes `public/pagefind/`.
The menu, the breadcrumbs, the footer and the pagination carry
`data-pagefind-ignore="all"`, so results show only the page's text.

**The server.** [`wrangler.toml`](../../wrangler.toml) defines the Worker `web`:
`assets.directory = "./public"` serves it and missing routes return `404.html`
(`not_found_handling = "404-page"`). Its script, `worker/index.ts`, answers only
`/api/search`, which logs searches. The host comes from `baseURL` in
[`config/_default/config.toml`](../../config/_default/config.toml). Details:
[deployment](despliegue.md).

## Code map

| Path            | Responsibility                                                                                                                                                                                                                                                                                                                                                                                                                             |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `content/`      | Markdown pages, resource YAML and PDFs. See [content](contenido.md).                                                                                                                                                                                                                                                                                                                                                                       |
| `transcripts/`  | The originals that chapters adapt, written by the review bot. See [content](contenido.md#chapters-with-an-original).                                                                                                                                                                                                                                                                                                                       |
| `layouts/`      | Hugo Go templates, shortcodes and partials.                                                                                                                                                                                                                                                                                                                                                                                                |
| `assets/`       | CSS, TypeScript, fonts and icons that Hugo compiles.                                                                                                                                                                                                                                                                                                                                                                                       |
| `static/`       | Files copied as they are: favicons, images, fonts.                                                                                                                                                                                                                                                                                                                                                                                         |
| `data/`         | JSON and YAML read with `hugo.Data`: CSP headers, months, home page and members.                                                                                                                                                                                                                                                                                                                                                           |
| `config/`       | Hugo configuration per environment.                                                                                                                                                                                                                                                                                                                                                                                                        |
| `archetypes/`   | Templates for `hugo new`.                                                                                                                                                                                                                                                                                                                                                                                                                  |
| `scripts/`      | `openalex.ts` and `playlists.ts` write `data/researchers/` and `data/playlists/`; `landmask.ts`, `assets/maps/land.bin`; `math.ts` and `mathml.ts` write the formulas to `assets/math.json`, and `math-font.py` their fonts; `figures.ts` compiles the Typst figures to `assets/figuras/`; `csp.ts` checks the built pages against the CSP; `views.ts` checks that `docs.css` shows every view radio; `searches.ts` prints the search log. |
| `worker/`       | The Worker script: `/api/search` writes the search log. See [deployment](despliegue.md).                                                                                                                                                                                                                                                                                                                                                   |
| `.github/`      | Workflows, issue templates and `CONTRIBUTING.md`.                                                                                                                                                                                                                                                                                                                                                                                          |
| `wrangler.toml` | Deployment. See [deployment](despliegue.md).                                                                                                                                                                                                                                                                                                                                                                                               |

## Configuration

`config/_default/` has `config.toml` (outputs, permalinks), `markup.toml`,
`menus.toml`, `module.toml` and `params.toml`.

- The site uses no taxonomies (`disableKinds`). The `blog` permalink is in
  `[permalinks]`.
- `home` also produces `_redirects` and `_headers` (output formats `REDIRECTS`
  and `HEADERS`), generated by `layouts/index.redirects` and
  `layouts/index.headers`. The CSP comes from `data/fixes/headers.yml`.
- `layouts/sitemap.xml` generates `/sitemap.xml`. A page with
  `sitemap_exclude: true` in its front matter is left out.
- `params.toml` turns on the site's features in `options` (dark mode,
  highlighting).
- Markdown images (`_markup/render-image.html`) and those of the `img` shortcode
  go through [`media/picture.html`](../../layouts/_partials/media/picture.html),
  which builds the `srcset` with the widths in `params.toml` and uses the
  browser's lazy loading (`loading="lazy"`).

Other folders in `layouts/`: each section uses the folder with its name.
`personas` has no content files except the written pages: its adapter
`content/personas/_content.gotmpl` creates one page per person in
`data/physicists.json` and `data/people.toml` (see
[people](contenido.md#people)). That page gathers their courses with
`data/person-courses.html` and numbers its sources with `data/cite-marks.html`.
`equipo` and `docentes` (`/unmsm/docentes/`) list people; `fisicos` is the map.
`videos` has no content files: its adapter `content/videos/_content.gotmpl`
creates one page per playlist in the courses' `playlists.yaml` (see
[courses](cursos.md#playlists)), and `assets/js/player.ts` plays each lesson on
the same page. `grabaciones` has none either: its adapter creates one page per
series and one per talk from `data/recordings.json` (see
[talks](grabaciones.md)). `organizaciones` creates one page per place in
`data/physicists.json` (see [organisations](organizaciones.md)), and `grupos`,
one per group in `data/groups.json` (see [research groups](grupos.md)).
`revista` is a single page that lists `data/journal.json` (see
[journal](revista.md)), `oportunidades` one that lists `data/opportunities.json`
plus, through its adapter, one per employer with physics calls (see
[opportunities](oportunidades.md)), and `proyectos` one that lists
`data/grants.json` (see [projects](proyectos.md)).

## Glossary

| Term                | Meaning                                                                                               |
| ------------------- | ----------------------------------------------------------------------------------------------------- |
| bundle              | A folder with an `index.md` and its resources (YAML, PDFs, images). A branch bundle uses `_index.md`. |
| guide               | The `_index.md` of a course: its data, its text and its resources.                                    |
| syllabus (offering) | One term of a course: a `2022-I/` folder with `layout: "offering"` and its `silabo*.pdf`.             |
| partial             | A reusable template in `layouts/_partials/`, called with `partial`.                                   |
| shortcode           | A tag in the Markdown body, defined in `layouts/_shortcodes/`.                                        |
| content adapter     | `_content.gotmpl`: creates pages from a file in `data/` instead of one `.md` per page.                |
| `cascade`           | Front matter that a section passes to all its descendants.                                            |
| slug                | A person's key in `data/physicists.json` or `data/people.toml`; their page is `/personas/<slug>/`.    |
