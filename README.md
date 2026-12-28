# Apps site — Ismael Mohamed

The Flutter apps portfolio. Arabic first, English toggle. Static HTML, CSS and JavaScript
in `site/`; GitHub Pages serves that folder through the workflow in `.github/workflows/deploy.yml`.

Live: https://somvv3a.github.io/flutter-portfolio/

## Files

- `site/index.html` — the page. Every translatable element carries `data-ar` and `data-en`.
- `site/style.css` — all styling. Dark indigo, one lilac accent.
- `site/app.js` — language toggle and the try-it overlay (loads the real app build in an iframe).
- `site/assets/shots/` — app screenshots.
- `lib/`, `pubspec.yaml`, `test/` — the original Flutter portfolio app, kept for history.
  The live site no longer builds from it.

## Deploying a change

Edit files under `site/`, commit, push to `main`. The workflow uploads `site/` to Pages.
Nothing to build.
