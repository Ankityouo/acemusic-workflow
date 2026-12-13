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
| **ACE Music** | Auto-detects your GPU memory, starts the right profile, opens the web UI |
| **Stop ACE Music** | Stops everything and frees the GPU |

The launcher picks the profile for you — there is nothing to choose at
install time:

| Your VRAM | Profile used |
|---|---|
| 8 GB or more (8 / 12 / 16 / 24 GB) | Standard profile — more VRAM just makes it faster |
| Below 8 GB (4 / 6 GB) | 4 GB VRAM + RAM hybrid: staged LM, hybrid DiT/decoder, audio models capped at 4 GiB VRAM |

If GPU detection ever fails, the launcher starts the standard profile and
tells you; `ace-music-4gb-ram.cmd` stays installed in
`%USERPROFILE%\.local\bin` so you can always force the low-VRAM mode by hand.

## Requirements

- Windows 10/11
- NVIDIA GPU — 8 GB+ VRAM for the default mode; **4 GB VRAM + 16 GB system RAM** for the low-VRAM mode
- ~13 GB free disk for the app + model weights (DiT ~5.9 GB, language model ~2.6 GB INT8, decoder ~0.7 GB, plus runtime)
- The official ACE Music app installed — it provides `acemusic.exe` in `%USERPROFILE%\.local\bin`

## Install

1. **Install the official ACE Music app** (one click):
   [ACE-Music-Windows-x64-setup.exe](https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/latest/download/ACE-Music-Windows-x64-setup.exe)
   — or paste this one line into PowerShell:

   ```powershell
   irm https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/latest/download/install.ps1 | iex
   ```

   Its first launch picks the configuration for your GPU and downloads the
   models. Official project page:
   [ACE-Music/ACE-Music-V1-Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash)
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

- The launcher reads your GPU memory with `nvidia-smi` and routes to the
  standard profile (≥ 8 GB VRAM) or the 4 GB hybrid profile (< 8 GB) at
  runtime — the same shortcut works on every card.
- They first run `acemusic.exe service stop`, so a stale service can never
  block a fresh start.
- After starting, they read the URL the service *actually* reports from
  `%USERPROFILE%\.config\acemusic\service.json` — never a guessed port —
  and open the browser there.
- The 4 GB mode runs on port 23766 with `--staged` and keeps its song library
  separate in `%USERPROFILE%\Music\ACE Music (4GB RAM mode)`.

## Prompt guide

`ACE-Music-Prompt-Guide.md` (repo root) teaches any AI chat — ChatGPT, Claude,
Gemini, or a local LLM — how to turn an idea into a ready-to-paste ACE Music
prompt. Download it, drop the file into your chat, describe the song you want,
and copy the caption + lyrics it gives you straight into the app.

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

- Model & app: ACE Music V1 Flash —
  <https://github.com/ACE-Music/ACE-Music-V1-Flash> ·
  <https://acemusic.ai/acemusic-v1-flash/>