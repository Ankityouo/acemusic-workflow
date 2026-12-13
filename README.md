# ACE Music — One-Click Desktop Workflow

Desktop launcher workflow for **ACE Music V1 Flash**, the open-source
text-to-song music model that runs on consumer GPUs — including a
low-VRAM mode for 4 GB cards.

This repo is **only the workflow layer** (scripts + shortcuts). It does not
bundle the model, the app, or the weights. Install the official ACE Music
app first (step 1), then run `setup.cmd` (step 2).

## What this gives you

| Shortcut | What it does |
|---|---|
| **ACE Music** | Starts the service with the default profile and opens the web UI |
| **ACE Music (4GB - RAM mode)** | Low-VRAM profile: staged LM, hybrid DiT/decoder (VRAM + RAM), audio models capped at 4 GiB VRAM |
| **Stop ACE Music** | Stops everything and frees the GPU |

## Requirements

- Windows 10/11
- NVIDIA GPU — 8 GB+ VRAM for the default mode; **4 GB VRAM + 16 GB system RAM** for the low-VRAM mode
- ~9 GB free disk for model weights (DiT ~5.9 GB, language model ~2.6 GB INT8, decoder ~0.7 GB)
- The official ACE Music app installed — it provides `acemusic.exe` in `%USERPROFILE%\.local\bin`

## Install

1. **Install the official ACE Music app** from the
   [official site](https://acemusic.ai/acemusic-v1-flash/) (download/installer
   link on that page). Its first launch downloads the model weights.
2. **Download or clone this repo** and run `setup.cmd`.
   It copies the three scripts to `%USERPROFILE%\.local\bin` and creates the
   desktop shortcuts.
3. **Double-click "ACE Music"** — the UI opens in your browser at
   `http://127.0.0.1:23765`.

Optional, for real 4 GB cards: install the INT4 language model, then use the
4 GB shortcut:

```
acemusic download --precision int4
```

## How the scripts work

- They first run `acemusic.exe service stop`, so a stale service can never
  block a fresh start.
- After starting, they read the URL the service *actually* reports from
  `%USERPROFILE%\.config\acemusic\service.json` — never a guessed port —
  and open the browser there.
- The 4 GB mode runs on port 23766 with `--staged` and keeps its song library
  separate in `%USERPROFILE%\Music\ACE Music (4GB RAM mode)`.

## Performance (verified on RTX 5070 Ti 16 GB, Dec 2026)

- First launch after install: models load in roughly 60–80 s, then the UI is
  ready
- After warm-up: each DiT window (15 steps) takes ~1.5–5 s; audio streams
  while the song is still being written
- Generated songs and cover art land in the app's output folder

Tip: installing the optional kernels `causal_conv1d` and
`flash-linear-attention` in the app's runtime speeds generation up
noticeably. Without them, PyTorch reference fallbacks are used — correct,
but slower.

## Troubleshooting

- **"ACE Music could not be started"** — run the **Stop ACE Music** shortcut
  first, then start again. The error window prints the service output.
- **Slow generation** — install the two optional kernels mentioned above.
- **4 GB mode is still slow** — that mode keeps part of the model in RAM;
  make sure you have 16 GB+ system RAM and a large pagefile, and use the
  INT4 language model (`acemusic download --precision int4`).
- **Browser opens the wrong page** — the service writes the real URL to
  `service.json`; if a stale file confuses it, stop the service, delete
  `%USERPROFILE%\.config\acemusic\service.json`, and start again.

## License

- The scripts and shortcuts in this repo: MIT (see `LICENSE`).
- The ACE Music app, model, and weights have their own licenses — check the
  official site/repo before commercial use. This repo adds convenience, not
  rights to the model.

## Credits

- Model & app: ACE Music V1 Flash — official site:
  <https://acemusic.ai/acemusic-v1-flash/>