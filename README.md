# cmolina's Runtipi App Store

A curated collection of self-hosted applications for the [Runtipi](https://runtipi.io/) platform.

## Available Apps

| App | Description |
|-----|-------------|
| <img src="apps/airtrail/metadata/logo.jpg" width="32" height="32"><br>**[AirTrail](https://github.com/johanohly/AirTrail)** | Personal flight tracking system with interactive maps |
| <img src="apps/bentopdf/metadata/logo.jpg" width="32" height="32"><br>**[BentoPDF](https://github.com/bentosmth/bentopdf)** | Privacy-first, client-side PDF toolkit — 100+ tools (merge, split, convert, compress, OCR, sign) that run entirely in your browser |
| <img src="apps/dawarich/metadata/logo.jpg" width="32" height="32"><br>**[Dawarich](https://github.com/Freika/dawarich)** | Self-hosted alternative to Google Location History — track, visualize, and control your location data on an interactive map |
| <img src="apps/goandbypasscloudflare/metadata/logo.jpg" width="32" height="32"><br>**[GoAndBypassCloudflare](https://github.com/athuld/GoAndBypassCloudflare)** | Drop-in FlareSolverr replacement: solves Cloudflare challenges in a pooled Camoufox browser |
| <img src="apps/isponsorblocktv/metadata/logo.jpg" width="32" height="32"><br>**[iSponsorBlockTV](https://github.com/iSponsorBlockTV/iSponsorBlockTV)** | Automatically skip YouTube sponsors, intros, outros, and ads on Apple TV, Android TV, Roku, and more |
| <img src="apps/libation/metadata/logo.jpg" width="32" height="32"><br>**[Libation](https://github.com/rmcrackan/Libation)** | Free, open-source Audible audiobook manager — download, remove DRM, and truly own your audiobooks |
| <img src="apps/openobserve/metadata/logo.jpg" width="32" height="32"><br>**[OpenObserve](https://github.com/openobserve/openobserve)** | Unified observability platform for logs, metrics, traces, and RUM — Parquet storage at 140x lower cost than Elasticsearch |
| <img src="apps/portkey/metadata/logo.jpg" width="32" height="32"><br>**[Portkey AI Gateway](https://github.com/Portkey-AI/gateway)** | Open-source AI gateway for routing to 250+ LLMs with observability, caching, and rate limiting |
| <img src="apps/rustorizer/metadata/logo.jpg" width="32" height="32"><br>**[Rustorizer](https://github.com/dqev/rustorizer)** | Turn raster images (PNG, JPG) into clean, editable SVG vector art, in the browser or over an HTTP API |
| <img src="apps/shelfmark/metadata/logo.jpg" width="32" height="32"><br>**[Shelfmark](https://github.com/calibrain/shelfmark)** | Self-hosted book and audiobook search and download hub |
| <img src="apps/windmill/metadata/logo.jpg" width="32" height="32"><br>**[Windmill](https://github.com/windmill-labs/windmill)** | Open-source developer platform to turn scripts into webhooks, workflows and UIs |

## Repository Structure

```
apps/
├── <app-id>/
│   ├── config.json          # App configuration and form fields
│   ├── docker-compose.json  # Docker services definition
│   └── metadata/
│       ├── description.md   # App description
│       └── logo.jpg         # App logo
├── ...
tests/
└── apps.test.ts             # Validation tests
```

## Adding Apps

Use the `/add-app <app-name>` skill (for use with an AI agent) to add a new app to this store. The skill will:

1. Research the app and find its Docker image
2. Create the required configuration files
3. Download the app logo
4. Update this README with the new app
5. Run validation tests
6. Create a PR with the new app

## Updating Apps

Use the `/update-app <app-name>` command to update an app to its latest version.

## License

This app store configuration is provided as-is for personal use.
