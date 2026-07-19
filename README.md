# preload.sh

A minimal, static personal blog built with [Zola](https://www.getzola.org/).
Monospace throughout (self-hosted [Fira Code](https://github.com/tonsky/FiraCode)
with ligatures), light/dark mode, and an appearance reminiscent of RFC pages.

## Requirements

- [Zola](https://www.getzola.org/) (`brew install zola`) — builds the whole site.

No Node, no npm; Zola is a single static binary and the published site is fully static.

Editing the diagrams/charts (see [Diagrams and charts](#diagrams-and-charts)) needs a small
extra toolchain — [D2](https://d2lang.com), matplotlib, and a file watcher — managed with
[mise](https://mise.jdx.dev) so local and CI render identically:

```bash
brew install mise        # then add `mise activate zsh` to your shell rc
mise install             # zola, d2, watchexec, python, uv (pinned in .mise.toml)
mise run setup           # matplotlib, into the mise-managed .venv
```

## Develop

```bash
zola serve            # live-reloading dev server at http://127.0.0.1:1111
mise run dev          # same, plus auto-re-rendering diagrams on save (see below)
```

Use plain `zola serve` for prose and template work; use `mise run dev` when editing diagram
or chart sources so saved changes re-render and live-reload automatically.

## Build

```bash
zola build            # renders the site into ./public
```

## Deployment

Deployment is automated but gated. On a merge into `main`,
`.github/workflows/deploy.yml`:

1. **Builds** the site automatically.
2. **Waits for approval** — the deploy job targets the `production`
   environment, which has a required reviewer, so it pauses until you click
   *Review deployments → Approve* in the Actions tab.
3. **Publishes** the built `public/` to the `gh-pages` branch, which GitHub
   Pages serves. `static/CNAME` keeps the site on the `preload.sh` custom
   domain.

One-time setup in the repo (Settings):

- **Environments → New environment** named `production`, add yourself under
  *Required reviewers* (this is the "approve" button).
- **Pages → Build and deployment → Source: Deploy from a branch →
  `gh-pages` / `root`** (set this after the first successful deploy creates the
  branch).
- **Pages → Custom domain →** `preload.sh`, and point DNS at GitHub Pages. To
  use the default `*.github.io` URL instead, delete `static/CNAME` and set
  `base_url` to `https://<user>.github.io/<repo>`.

## Writing posts

Posts live in `content/posts/` as Markdown with TOML front matter:

```markdown
+++
title = "My Post"
date = 2026-06-27
description = "One-line summary used for the page meta and feed."
[taxonomies]
tags = ["networking", "c++"]
authors = ["L. O'Boyle II", "J. Guest"]  # one or more; omit to default to the owner
[extra]
number = 2                          # this post's Request-for-Posts (RFP) number
updates = ["posts/hello-world.md"] # RFC-style "Updates:" — builds on these posts
# obsoletes = ["posts/old.md"]     # RFC-style "Obsoletes:" — replaces these posts
+++

Body in Markdown. The first tag is shown as the RFC "Category".

{% note(label="Warning") %}
A callout box, RFC-style.
{% end %}
```

### Syntax highlighting

Fenced code blocks are highlighted and follow the light/dark toggle. Zola is set
to emit CSS classes (`[markdown.highlighting] style = "class"` in `config.toml`),
and the token colours are defined in `static/style.css` as `--syn-*` variables
(GitHub-light / GitHub-dark palettes) under `:root` and `[data-theme="dark"]` —
so changing a colour is a one-line edit, not a theme regeneration.

Note: `style = "class"` still requires a `theme = "..."` to be set, so Zola
writes `giallo-*.css` into `public/` at build time. Those files are **not**
linked (we supply our own token colours), so they are harmless build artifacts.

The header renders like an RFC masthead:

```
preload.sh                  L. O'Boyle II
Request for Posts: 2          Independent
Category: networking          2026-06-27
Updates: 1
```

`updates` / `obsoletes` take content paths; each referenced post's own
`extra.number` is what gets displayed and linked, so there is nothing to keep
in sync by hand. RFP numbers are assigned and validated by tooling — see
[Managing RFP numbers](#managing-rfp-numbers).

### Diagrams and charts

Diagrams and charts are rendered to static SVGs at author time (no client-side JS) and
embedded with the `figure` shortcode. Sources live in `assets/diagrams/`:

- `*.d2` — node/edge diagrams ([D2](https://d2lang.com)).
- `*.py` — data charts (matplotlib); each script writes its own `static/diagrams/<name>.svg`.

```bash
mise run gen          # render every source -> static/diagrams/*.svg
mise run dev          # render + watch + zola serve (auto-reload on save)
```

Embed the result by its filename stem (no `.svg`):

```markdown
{{ figure(src="cmake-pipeline",
          caption="The configure → generate → build flow.",
          alt="CMake pipeline from source tree to built binaries") }}
```

The SVG is inlined, so it scales and follows the light/dark theme; `caption`/`alt`/`label`
are optional. Author SVGs with a transparent background and theme-neutral colours so they
read in both modes (D2: `style.fill: transparent`; matplotlib: `savefig(..., transparent=True)`).
**Commit both** the `assets/diagrams/` source and the generated `static/diagrams/*.svg` —
CI (`mise run gen-check`) fails if they drift out of sync.

### Linking to a post from prose

Two ways to reference another post inside Markdown:

- **By number** — the `rfp` shortcode renders an "RFP N" link:

  ```markdown
  start with {{ rfp(n=1) }} for the introduction
  ```

  Numbers map to paths in `rfps.toml`, generated from post front matter by the
  RFP tooling below. `get_url` validates each target at build time.

- **Internal link** — for custom link text, use Zola's `@/` syntax (also
  build-checked):

  ```markdown
  see [Hello World!](@/posts/hello-world.md)
  ```

### Managing RFP numbers

Each post's `[extra] number` is the single source of truth. `scripts/rfp.py`
(no dependencies, any Python 3) generates `rfps.toml` from it and validates the
set:

```bash
scripts/rfp.py new "My Post"   # scaffold a post with the next number, then sync
scripts/rfp.py sync            # regenerate rfps.toml from post front matter
scripts/rfp.py check           # verify numbers are unique + map is in sync
```

Numbers are assigned sequentially (`max + 1`) and never reused; deleting a post
just retires its number (gaps are allowed, RFC-style).

Two safety nets keep this honest:

- **git hook** — `.githooks/pre-commit` re-syncs `rfps.toml`, stages it, and
  runs `check`, blocking a commit with duplicate or missing numbers. Enable it
  once per clone:

  ```bash
  git config core.hooksPath .githooks
  ```

- **CI** — `.github/workflows/ci.yml` runs `scripts/rfp.py check`, a full
  `zola build`, and `mise run gen-check` (diagrams in sync) on every PR into `main`.

## Authors

`authors` is a taxonomy, so Zola builds an authors index at `/authors/` and a
page per author at `/authors/<name>/` listing all of their posts. A post may
have several authors; each is listed (RFC-style, with affiliation) in the
header and linked to their page. Posts that omit `authors` default to the site
owner — but to appear on the authors pages a post must declare them.

Give an author an affiliation, an optional profile link, and an optional bio in
`config.toml`:

```toml
[extra.authors."J. Guest"]
affiliation = "Example Labs"
url = "https://example.com"      # shown as a "profile" link
bio = "guest"                    # -> bios/guest.md, rendered on the author page
```

Authors without an entry fall back to `extra.affiliation`.

### Shared bios

Bios live in `bios/` (a plain directory at the project root, **not** under
`content/`), one Markdown file per author with no front matter — e.g.
`bios/loboyle.md`. The same prose can appear in two places from this single
source:

- The author page renders it automatically (via the `bio = "<name>"` key above).
- A post can include it with the `bio` shortcode:

  ```markdown
  ## About Lawrence

  {{ bio(name="loboyle") }}
  ```

Both read `bios/<name>.md` with `load_data` + the `markdown` filter, so editing
the one file updates the post and the author page together.

`/about/` is about the *site* (what it covers, the RFP concept, a colophon);
personal bios live on the author pages.

## Error pages

Error pages are themed (and, fittingly, cite the RFC that defines each status
code). The shared look comes from the `error_block` macro in
`templates/macros.html`.

- **404** — `templates/404.html`, which Zola emits as `/404.html`. This is the
  one almost every host serves automatically.
- **Other codes** — one Markdown stub per code in `content/errors/` (403, 410,
  429, 500, 502, 503), each setting `path` and an `[extra]` block
  (`code`/`name`/`blurb`/`rfc`/`section`) rendered by `templates/error_page.html`.
  They build to `/403/`, `/500/`, etc. Add a code by copying a stub.

All error pages carry `<meta name="robots" content="noindex">` and are excluded
from `sitemap.xml` (the override filters entries with `extra.http_error`).

### Wiring them to a server

The 404 is a flat file (`/404.html`); the others are directory pages
(`/<code>/index.html`). Point your server's error handler at them:

```nginx
# nginx — within the server block, root = the built public/ dir
error_page 404 /404.html;
error_page 403 /403/index.html;
error_page 410 /410/index.html;
error_page 429 /429/index.html;
error_page 500 /500/index.html;
error_page 502 /502/index.html;
error_page 503 /503/index.html;
```

```caddy
# Caddyfile
handle_errors {
	@404 expression {err.status_code} == 404
	rewrite @404 /404.html
	rewrite * /{err.status_code}/
	file_server
}
```

On static hosts (GitHub Pages, Cloudflare Pages, Netlify) typically only
`/404.html` is honored automatically; most 5xx pages are served by the
platform and can't be customized.

## Feeds

Both feed formats are generated and advertised in every page's `<head>`:

- **Atom** — `/atom.xml`
- **RSS 2.0** — `/rss.xml`

Because `tags` and `authors` have `feed = true`, Zola also builds a feed per
term, so readers can subscribe to a single topic or author — e.g.
`/tags/networking/atom.xml` or `/authors/l-o-boyle-ii/rss.xml` (both `.xml`
formats exist for each).

## Social previews

Open Graph tags in every page's `<head>` control how links unfurl in chat apps
and social sites. Title, description, URL, and type are derived from the page
(posts are `article`, everything else `website`); the shared card image is
`static/og-image.png` (1200×630, regenerated by `scripts/gen-favicons.sh`).
Override the image for a single post with `[extra] image = "<path>"`.

## Layout

```
config.toml            # site config (title, base_url, taxonomies)
content/               # Markdown
  _index.md            #   home page
  about.md             #   /about (about the site)
  posts/               #   blog posts (+ _index.md section)
  errors/              #   one stub per HTTP error code (403, 500, …)
bios/                  # shared author bios (plain Markdown, no front matter)
assets/                # source images (lotus.png) — not served
  diagrams/            #   diagram/chart sources (*.d2, *.py) -> static/diagrams/
rfps.toml              # generated RFP citation map (scripts/rfp.py)
.mise.toml             # dev toolchain (zola, d2, watchexec, python, uv) + tasks
requirements.txt       # python deps for charts (matplotlib)
scripts/rfp.py         # assign / sync / check RFP numbers
scripts/gen-favicons.sh # regenerate favicons from assets/lotus.png
scripts/gen-diagrams.sh # render assets/diagrams/* -> static/diagrams/*.svg
scripts/dev.sh         # zola serve + diagram watcher (mise run dev)
templates/             # Tera templates
  base.html            #   shell: masthead, nav, theme toggle, footer
  index.html           #   home
  page.html            #   single post (RFC header, TOC, numbered sections)
  section.html         #   post listing
  404.html             #   /404.html error page
  error_page.html      #   template for the other error codes
  sitemap.xml          #   override that drops error pages
  authors/*.html       #   authors index + per-author pages
  taxonomy_*.html      #   tag index / per-tag pages
  macros.html          #   RFC header, tag chips, error block
  shortcodes/          #   note, rfp (cite by number), bio (shared include), figure (SVG)
static/                # served as-is: style.css, fonts/, favicons, images
  diagrams/            #   generated SVGs (committed; rendered by gen-diagrams.sh)
.githooks/pre-commit   # syncs rfps.toml + runs the RFP check
.github/workflows/     # CI: RFP check, zola build, diagram gen-check on PRs
public/                # build output (git-ignored)
```

Theme colours, the document column width, and typography live as CSS custom
properties at the top of `static/style.css`.
