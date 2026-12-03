# alessandro-DST.github.io

Personal portfolio. Hand-written HTML, no build step, no dependencies:

- `index.html`: home page (about + project previews)
- `projects.html`: the project write-ups
- `activities.html`: events and programmes (PoliTALK, I3P Startup Academy)
- `blog.html`: blog (work in progress; posts will go in `blog/`, one HTML file each)
- `style.css`: the few shared styles
- `theme.js`: the light/dark toggle (optional: without JavaScript the site follows the system theme)
- `404.html`: shown by GitHub Pages for missing pages (uses root-relative links: `/style.css`)
- `img/`, `video/`: media

## Run locally

Open `index.html` in a browser, or serve the folder:

```sh
python3 -m http.server 8000   # http://localhost:8000
```

## Diagram

The infrastructure diagram is a static inline SVG in `projects.html`. Hovering a box shows
its details via the SVG `<title>` element (no JavaScript).

> **⚠ Diagram data policy:** this is a public page in a public repo. Only sanitized,
> generic data belongs in the diagram — never real IP addresses, hostnames, credentials
> or internal domain names.

## Deployment (GitHub Pages)

Pushing to `main` runs `.github/workflows/deploy.yml`, which uploads the repo root as-is.
One-time setup: **Settings → Pages → Source: GitHub Actions**.

## Updating

When you change content, update the "Last updated" line in the footer of each page.

## Writing a blog post

Posts are written in Markdown and turned into plain HTML pages with
[pandoc](https://pandoc.org) (`sudo apt install pandoc`). Nothing runs on GitHub: you
commit the generated `.html` like any other page.

1. Copy `blog/_new-post.md` to `blog/<short-name>.md` (the name becomes the address,
   e.g. `blog/plain-html.md` → `/blog/plain-html.html`) and fill in the header at the top.
2. Write the post. Images go in `img/blog/` and are referenced as `../img/blog/<file>`.
3. Run `./blog/build.sh <short-name>` (or `./blog/build.sh` to rebuild every post).
   It writes `blog/<short-name>.html` and prints the line to add to the list on `blog.html`.
4. Paste that line into `blog.html` (newest first), open the page locally to check it, push.

The page layout lives in `blog/.templates/` (hidden folders are not published).
