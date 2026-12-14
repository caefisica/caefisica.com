# Content

[Español](../es/contenido.md)

Where each file in `content/` goes and how it is named.

## Structure

```text
content/
├── unmsm/
│   ├── pregrado/plan-2018/<CODE>/     course guides
│   ├── posgrado/                      master's and doctorate
│   └── facultad/                      faculty information
├── apuntes/<topic>/                   notes by topic
├── blog/<NNN-name>/index.md           blog posts
├── unmsm/docentes/_index.md           list of who teaches the syllabi
├── personas/_content.gotmpl           one page per person in the registries
├── personas/<slug>/index.md           written text about a person
├── fisicos/_index.md                  the map of Peruvian physicists
├── videos/_content.gotmpl             one page per playlist in playlists.yaml
├── tesis/_content.gotmpl              one page per thesis in data/theses.json
├── grabaciones/_index.md              list of data/recordings.json
├── equipo/_index.md                   the team, from data/team.yaml
├── contacto/, privacidad/
├── redes.md
└── _index.md                          home page
```

## Names

| Item            | Rule                                      | Example                                    |
| --------------- | ----------------------------------------- | ------------------------------------------ |
| Course folder   | Course code in capitals.                  | `CBE013`                                   |
| Syllabus folder | Academic term `YYYY-I` or `YYYY-II`.      | `2022-I`                                   |
| Person slug     | Full name in lowercase with hyphens.      | `carlos-vladimir-landauro-saenz`           |
| Blog post       | Three-digit number and a hyphenated name. | `003-faq`                                  |
| Resource YAML   | Any name; the shortcode cites it.         | `books-theoretical.yaml`, `playlists.yaml` |

Hugo lowercases addresses: `CBE013` is published at
`/unmsm/pregrado/plan-2018/cbe013/`.

## Description

`description` says in one sentence what the page holds, such as "The thermal and
caloric equations of state, and the isothermal, isobaric and isochoric
processes". Search engines show it, and a section index puts it under the page
title. A course does not show it there: its row carries the code and the
credits. Without such a sentence, leave the field empty.

On a top-level section's index, the header crumb already names the section, so
`headline` is the h1: a short statement of what the section shows, such as
"Quién contrata físicos en el Perú". Without it the title stays for screen
readers only and the page opens on its content.

`unmsm/pregrado/_index.md` is not published (`build.render: never`):
`/unmsm/pregrado/` redirects to `plan-2018/`, the only plan.

## People

Each person has one page, `/personas/<slug>/`, and the slug is their only key.
The slug is in one of two registries:

- [`data/physicists.json`](../../data/physicists.json): the physicists on the
  map. See [physicists](fisicos.md).
- [`data/people.toml`](../../data/people.toml): everyone else, such as those who
  write the guides. Each entry has `slug`, `name` and, optionally, `about`.

A slug cannot be in both. To write about a person, create
`content/personas/<slug>/index.md`; the template adds the registry data. The
photo goes in `static/images/personas/<slug>.webp` or `.jpg`, and its source in
[`data/photos.yaml`](../../data/photos.yaml).

The page puts the name at the top and, under it, an intro in written copy only:
`role` on a written page, else `about` from `data/people.toml`. A person in
`data/physicists.json` without `role` has no intro; their current post and their
highest degree with its institution, such as "Doctorado, TU Chemnitz", are
facts. The facts follow in one row of label and value cells, between two rules,
and the sections come after them. Each section starts with
`<h2 id="…">Title <span class="count">N</span></h2>`. A list of eight rows or
more shows five and a button with the rest.

These fields name a person by slug:

| Where                                              | Field          |
| -------------------------------------------------- | -------------- |
| Syllabus                                           | `professor`    |
| Guide and blog post                                | `contributors` |
| List in `playlists.yaml`                           | `person`       |
| Speaker in `data/recordings.json`                  | `slug`         |
| Research group (`gi.md`)                           | `head.person`  |
| Member in [`data/team.yaml`](../../data/team.yaml) | `person`       |

A slug in neither registry stops the build. A playlist without `person` shows
the `lecturer` text without a link.

[`/equipo/`](../../layouts/equipo/list.html) draws the org chart from
`data/team.yaml`, then the other authors with their number of publications, and
how to collaborate. [`/unmsm/docentes/`](../../layouts/docentes/list.html) lists
each syllabus `professor` with their courses.
[`/personas/`](../../layouts/personas/list.html) lists everyone from A to Z.

## Create a file

`hugo new content` copies an archetype from [`archetypes/`](../../archetypes).
Hugo picks the archetype by the first folder of the target; for others, pass
`--kind`:

| Archetype     | How it is chosen                      |
| ------------- | ------------------------------------- |
| `blog.md`     | Automatic in `content/blog/`.         |
| `pregrado.md` | `--kind pregrado`, for course guides. |
| `offering.md` | `--kind offering`, for syllabi.       |
| `default.md`  | Any other folder.                     |

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO999/_index.md
```

The `blog`, `pregrado` and `default` archetypes create the page with
`draft: true`; `offering`, with `draft: false`. `bun run dev` shows drafts; the
site build (`bun run build`) does not publish them.

## Chapters with an original

A chapter that adapts another text has two views on one page: the chapter, and
the original at `/original/` plus its address. Do not create a page for the
original.

1. Put the original in `transcripts/<source>/`, split into files `pXX-cYY.md`.
2. Add `source: <source>` to the chapter's front matter.
3. In the course's `_index.md`, cascade `outputs: ["html", "original"]` and the
   `originalCredit` line that heads each original.
4. State the author and the licence once, in the course's text.

The review bot at [review.rising.sh](https://review.rising.sh) writes the files;
do not edit them by hand. Each one's front matter gives `status` (`machine`,
`disputed`, `blurry` or `checked`) and `page`. The text of a `checked` file is
Markdown without HTML, and the `checked` files that follow each other read as
one text. Any other file shows its page, its status and a link to the review
site, with only its formulas processed; a `blurry` one shows no text.

## Text format

Content is Markdown processed by goldmark. Unescaped HTML is on
(`unsafe = true`), and so are GitHub-style heading ids (`markup.toml`). To
insert tables, images, PDFs and notices, use the [shortcodes](shortcodes.md).
For formulas, add `math: true` to the front matter and write LaTeX: `$...$` or
`\(...\)` inside text, `$$...$$` or `\[...\]` for a block. Goldmark leaves what
is between those delimiters alone, so write `\\` and `_` without escaping them.
`bun run fix` can still read a formula as Markdown: write `\ast` for an
asterisk, and do not start a line of a formula with `+` or `-`. The build fails
on a block formula that has such a line.

Typst draws the formulas when the site is built. If it cannot read one, the
build fails and names the file and the formula. Equations are not numbered
automatically: write `\tag{3}` inside a block to give it the number 3, and
`$\eqref{3}$` in the text to link to it.

A link to a Google Drive file or folder (`/file/d/…` or `/drive/folders/…`) in
the text or in a book list leads to the same item in the Drive index
(`driveIndex` in `params.toml`), which plays or previews it. When the index does
not hold the item, it sends the reader to Google Drive. Write the link as Drive
gives it; [`render-link.html`](../../layouts/_markup/render-link.html) and
[`drive-url.html`](../../layouts/_partials/site/drive-url.html) rewrite it.
