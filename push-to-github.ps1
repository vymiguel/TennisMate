# TennisMate — push to GitHub
# Run this from PowerShell inside the TennisMate folder.
# Usage: .\push-to-github.ps1

$ErrorActionPreference = "Stop"

# 1. Check git is installed
try {
    git --version | Out-Null
} catch {
    Write-Host "ERROR: Git is not installed." -ForegroundColor Red
    Write-Host "Install it from https://git-scm.com/download/win and re-run this script." -ForegroundColor Yellow
    exit 1
}

# 2. Set git identity if not already set globally
$existingName  = git config --global user.name  2>$null
$existingEmail = git config --global user.email 2>$null

if (-not $existingName) {
    Write-Host "Setting git user.name = Miguel Yepes"
    git config --global user.name "Miguel Yepes"
}
if (-not $existingEmail) {
    Write-Host "Setting git user.email = miguelyepes0@gmail.com"
    git config --global user.email "miguelyepes0@gmail.com"
}

# 3. Init repo if not already a git repo
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repo..." -ForegroundColor Cyan
    git init
    git branch -M main
} else {
    Write-Host "Git repo already exists, skipping init." -ForegroundColor DarkGray
}

# 4. Add remote (or update if it exists)
$existingRemote = git remote get-url origin 2>$null
if (-not $existingRemote) {
    Write-Host "Adding remote: vymiguel/TennisMate" -ForegroundColor Cyan
    git remote add origin https://github.com/vymiguel/TennisMate.git
} elseif ($existingRemote -ne "https://github.com/vymiguel/TennisMate.git") {
    Write-Host "Updating remote URL..." -ForegroundColor Cyan
    git remote set-url origin https://github.com/vymiguel/TennisMate.git
} else {
    Write-Host "Remote already set correctly." -ForegroundColor DarkGray
}

# 5. Stage and commit
Write-Host "Staging files..." -ForegroundColor Cyan
git add .

# Only commit if there are staged changes
$status = git status --porcelain
if ($status) {
    Write-Host "Committing..." -ForegroundColor Cyan
    git commit -m "Initial commit: TennisMate coaching PWA"
} else {
    Write-Host "Nothing to commit." -ForegroundColor DarkGray
}

# 6. Push
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
Write-Host "If prompted, sign in with your GitHub account in the popup window." -ForegroundColor Yellow
git push -u origin main

Write-Host ""
Write-Host "Done! View at: https://github.com/vymiguel/TennisMate" -ForegroundColor Green
