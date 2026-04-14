# Lahza AI — Windows Installer
# Downloads prodic.py and registers `cclai` as a global command.
# Run with:
#   irm https://raw.githubusercontent.com/ShirefReda/lahza-ai/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$INSTALL_DIR = "$env:LOCALAPPDATA\lahza-ai"
$BIN_DIR     = "$env:LOCALAPPDATA\lahza-ai\bin"
$PY_URL      = "https://raw.githubusercontent.com/ShirefReda/lahza-ai/main/prodic.py"
$PY_FILE     = "$INSTALL_DIR\prodic.py"
$CMD_FILE    = "$BIN_DIR\cclai.cmd"

Write-Host ""
Write-Host "  Lahza AI Installer" -ForegroundColor Cyan
Write-Host "  ==================" -ForegroundColor Cyan
Write-Host ""

# ── 1. Check Python ──────────────────────────────────────────────────────────
Write-Host "  Checking Python..." -NoNewline
try {
    $pyver = & python --version 2>&1
    Write-Host " $pyver" -ForegroundColor Green
} catch {
    Write-Host " NOT FOUND" -ForegroundColor Red
    Write-Host ""
    Write-Host "  Python 3.8+ is required. Download from https://python.org" -ForegroundColor Yellow
    exit 1
}

# ── 2. Check Node.js ─────────────────────────────────────────────────────────
Write-Host "  Checking Node.js..." -NoNewline
try {
    $nodever = & node --version 2>&1
    Write-Host " $nodever" -ForegroundColor Green
} catch {
    Write-Host " NOT FOUND" -ForegroundColor Red
    Write-Host ""
    Write-Host "  Node.js 18+ is required. Download from https://nodejs.org" -ForegroundColor Yellow
    exit 1
}

# ── 3. Create install directory ───────────────────────────────────────────────
Write-Host "  Creating $INSTALL_DIR ..." -NoNewline
New-Item -ItemType Directory -Force -Path $INSTALL_DIR | Out-Null
New-Item -ItemType Directory -Force -Path $BIN_DIR     | Out-Null
Write-Host " OK" -ForegroundColor Green

# ── 4. Download prodic.py ─────────────────────────────────────────────────────
Write-Host "  Downloading prodic.py..." -NoNewline
Invoke-WebRequest -Uri $PY_URL -OutFile $PY_FILE -UseBasicParsing
Write-Host " OK" -ForegroundColor Green

# ── 5. Write cclai.cmd wrapper ────────────────────────────────────────────────
Write-Host "  Writing cclai.cmd..." -NoNewline
$cmdContent = "@echo off`r`npython `"$PY_FILE`" %*`r`n"
[System.IO.File]::WriteAllText($CMD_FILE, $cmdContent)
Write-Host " OK" -ForegroundColor Green

# ── 6. Add bin dir to user PATH (if not already there) ───────────────────────
$userPath = [System.Environment]::GetEnvironmentVariable("PATH", "User")
if ($userPath -notlike "*$BIN_DIR*") {
    Write-Host "  Adding $BIN_DIR to user PATH..." -NoNewline
    [System.Environment]::SetEnvironmentVariable("PATH", "$userPath;$BIN_DIR", "User")
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host "  PATH already contains $BIN_DIR" -ForegroundColor DarkGray
}

# ── Done ──────────────────────────────────────────────────────────────────────
Write-Host ""
Write-Host "  Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "  Open a NEW terminal and run:" -ForegroundColor Cyan
Write-Host "      cclai" -ForegroundColor White
Write-Host ""
Write-Host "  To update later:" -ForegroundColor Cyan
Write-Host "      cclai --update" -ForegroundColor White
Write-Host ""
