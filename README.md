# alessandro-DST.github.io

Personal portfolio. One hand-written `index.html`, no build step, no dependencies.

## Run locally

Open `index.html` in a browser, or serve the folder:

```sh
python3 -m http.server 8000   # http://localhost:8000
```

## Diagram

The infrastructure diagram is a static inline SVG in `index.html`. Hovering a box shows
its details via the SVG `<title>` element (no JavaScript).

> **⚠ Diagram data policy:** this is a public page in a public repo. Only sanitized,
> generic data belongs in the diagram — never real IP addresses, hostnames, credentials
> or internal domain names.

## Deployment (GitHub Pages)

Pushing to `main` runs `.github/workflows/deploy.yml`, which uploads the repo root as-is.
One-time setup: **Settings → Pages → Source: GitHub Actions**.
