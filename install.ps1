# VS Code rice installer
# Run this from the folder it came in (double-click won't do it, right-click > Run with PowerShell,
# or open a terminal here and run: powershell -ExecutionPolicy Bypass -File install.ps1)

$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$userDir = "$env:APPDATA\Code\User"

if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Host "Can't find 'code' on PATH. Open VS Code once, run 'Shell Command: Install code command in PATH' from the command palette, then re-run this script."
    exit 1
}

Write-Host "Installing extensions..."
Get-Content "$here\extensions.txt" | ForEach-Object {
    $ext = ($_ -split '@')[0].Trim()
    if ($ext) {
        code --install-extension $ext
    }
}

Write-Host "Backing up your current settings (as .bak)..."
if (Test-Path "$userDir\settings.json") {
    Copy-Item "$userDir\settings.json" "$userDir\settings.json.bak" -Force
}
if (Test-Path "$userDir\keybindings.json") {
    Copy-Item "$userDir\keybindings.json" "$userDir\keybindings.json.bak" -Force
}

Write-Host "Copying settings..."
New-Item -ItemType Directory -Path $userDir -Force | Out-Null
Copy-Item "$here\settings.json" "$userDir\settings.json" -Force

if (Test-Path "$here\keybindings.json") {
    Copy-Item "$here\keybindings.json" "$userDir\keybindings.json" -Force
}

if ((Test-Path "$here\snippets") -and (Get-ChildItem "$here\snippets" -File -ErrorAction SilentlyContinue)) {
    New-Item -ItemType Directory -Path "$userDir\snippets" -Force | Out-Null
    Copy-Item "$here\snippets\*" "$userDir\snippets\" -Recurse -Force
}

Write-Host ""
Write-Host "Done. Restart VS Code."
Write-Host "You still need the JetBrainsMono Nerd Font installed manually, it's not bundled here. See README.md."
