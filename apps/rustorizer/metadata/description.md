Rustorizer turns bitmap images into SVG vector art. Drop in a PNG, JPG, or sprite and get an editable SVG back that scales without blurring — logos, icons, clipart, and photo-style artwork included.

The web studio runs in your browser, and the same engine is also exposed as an HTTP API and a CLI.

## Features

- **Browser studio** — upload an image, tune settings, download the SVG
- **Presets** — clipart, gradient, photo, and line art, plus background removal
- **Two algorithms** — default and no-overlap tracing
- **Deterministic output** — the same input and settings always produce the same SVG
- **HTTP API** — `POST /v1/vectorize` for files, `/v1/vectorize/json` for base64, `/v1/palettes` for palette suggestions
- **Debug mode** — X-ray view to inspect the traced shapes

## Setup

1. Open `http://<host>:8093/studio` (the root `/` is the project website, `/docs` the documentation).
2. Upload an image, pick a preset (or the no-overlap algorithm), and export.

### Example (curl)

```bash
curl http://<host>:8093/v1/vectorize \
  -F file=@logo.png \
  -F 'options={"preset":"clipart"}'
```
