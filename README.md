# Lahza AI

## Quick Install (Windows)

```powershell
irm https://raw.githubusercontent.com/ShirefReda/lahza-ai/main/install.ps1 | iex
```

That's it. Open a new terminal and type `cclai`.

---

> A single-file, self-updating Python launcher for Claude Code — rebranded with a blue theme and Lahza AI identity.

```
   ,/
  ,'/
 ,' /
,'  /_____,
.'____    ,'
     /  ,'
    / ,'
   /,'
  /'
 Lahza AI
```

---

## What is this?

**Lahza AI** is a drop-in replacement launcher for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) that:

- Ships as **a single Python file** (`prodic.py`) with the entire Claude Code engine embedded as a gzipped+base64 blob — no `npm install`, no separate packages
- Replaces all orange/terracotta Claude branding with a **blue color theme**
- Replaces the Claude mascot with the **Lahza AI ASCII logo**
- Provides an **interactive setup wizard** to configure your API key, base URL, and model
- Supports **named profiles** so you can switch between different API providers or models instantly
- Has a built-in **auto-update system** that checks GitHub for new versions on every run

---

## Requirements

- Python 3.8+
- Node.js 18+ (must be on your `PATH`)

No other dependencies. Everything else is embedded.

---

## Installation

```bash
# Download the launcher
curl -O https://raw.githubusercontent.com/ShirefReda/lahza-ai/main/prodic.py

# Or with wget
wget https://raw.githubusercontent.com/ShirefReda/lahza-ai/main/prodic.py
```

On Windows (PowerShell):
```powershell
Invoke-WebRequest -Uri https://raw.githubusercontent.com/ShirefReda/lahza-ai/main/prodic.py -OutFile prodic.py
```

---

## Usage

```
python prodic.py              # Interactive setup or load saved profile
python prodic.py --setup      # Force re-run the setup wizard
python prodic.py --profiles   # List all saved profiles
python prodic.py --delete     # Delete a saved profile (interactive)
python prodic.py --update     # Check for and install updates
python prodic.py --cc-help    # Show Claude Code's own help
python prodic.py [args...]    # Forward any args directly to Claude Code
```

### First run

On first run, the setup wizard launches automatically:

```
  ┌─────────────────────────────────────┐
  │         Lahza AI — Setup            │
  └─────────────────────────────────────┘

  Base URL  [https://api.anthropic.com]: 
  API Key: sk-...
  Fetching available models...
  Pick a model:
    1) claude-opus-4-5
    2) claude-sonnet-4-5
    3) claude-haiku-3-5
  > 2
  Save this profile? [Y/n]: y
  Profile name [default]: work
  ✓ Saved profile "work"
```

### Profiles

Profiles are stored in `.cc_profiles/` next to `prodic.py`. Each profile is a JSON file containing your base URL, API key, and model selection.

```bash
# List profiles
python prodic.py --profiles

# Delete a profile
python prodic.py --delete

# Switch profiles — just run normally and pick from the list
python prodic.py
```

---

## Auto-update

Every time you run `prodic.py`, it silently checks the `VERSION` file on GitHub. If a newer version is available, it prompts you:

```
  Update available: v1.0.0 -> v1.1.0
  Download and install update? [Y/n]:
```

If you confirm, it downloads the new `prodic.py`, backs up the current one as `prodic.py.bak`, replaces itself, and exits. Re-run to use the new version.

You can also trigger a manual update check:

```bash
python prodic.py --update
```

---

## How it works

### Embedded engine

`prodic.py` contains the full Claude Code JavaScript engine (~13 MB) compressed with gzip and encoded as base64 inside the `_JS_BLOB` constant. On first run it extracts the engine to a `.cc_cache/` directory next to the script. Subsequent runs use the cached file unless the blob changes (detected via MD5 hash).

```
prodic.py
├── _JS_BLOB  ← gzip+base64 of claude-code.mjs (~13 MB → ~5 MB)
├── extract_js()  ← decompresses to .cc_cache/claude-code.mjs
├── setup_wizard()  ← interactive API config
├── pick_or_setup()  ← profile selection
├── build_env()  ← constructs clean environment for Node
├── check_for_update()  ← GitHub version check
└── main()  ← orchestrates everything, spawns Node
```

### Profile storage

```
.cc_profiles/
├── default.json
├── work.json
└── personal.json
```

Each file:
```json
{
  "base_url": "https://api.anthropic.com",
  "api_key": "sk-ant-...",
  "model": "claude-sonnet-4-5"
}
```

### Branding changes applied to the engine

| What | From | To |
|------|------|----|
| Primary color | `rgb(215,119,87)` (terracotta) | `rgb(59,130,246)` (blue-500) |
| Secondary color | `rgb(255,153,51)` (orange) | `rgb(96,165,250)` (blue-400) |
| ANSI color | `ansi:redBright` | `ansi:blueBright` |
| Logo | Claude mascot (ASCII art) | Lahza AI ASCII art |

---

## Releasing a new version

1. Make your changes to `prodic.py`
2. Bump `VERSION = "x.y.z"` in `prodic.py`
3. Update the `VERSION` file: `echo x.y.z > VERSION`
4. Commit and push:

```bash
git add prodic.py VERSION
git commit -m "Release vx.y.z"
git push
```

Users will be prompted to update on their next run.

---

## Supported API providers

Any OpenAI-compatible API endpoint works. Just set the base URL during setup:

| Provider | Base URL |
|----------|----------|
| Anthropic (default) | `https://api.anthropic.com` |
| OpenRouter | `https://openrouter.ai/api/v1` |
| Together AI | `https://api.together.xyz/v1` |
| Local (Ollama) | `http://localhost:11434/v1` |
| Any custom proxy | `https://your-proxy.example.com/` |

---

## License

This project is provided as-is for personal use.
