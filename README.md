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
