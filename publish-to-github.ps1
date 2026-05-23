# ── Custom Bass Build → GitHub Pages Publisher ──────────────────────────────
# Run this from PowerShell inside the Bass Building folder, or just
# right-click the file and choose "Run with PowerShell"
# ─────────────────────────────────────────────────────────────────────────────

$ErrorActionPreference = "Stop"

Set-Location "C:\Users\pensk\OneDrive\Documents\Claude\Projects\Bass Building"

Write-Host ""
Write-Host "🎸 Publishing Custom J+MM Bass Build to GitHub Pages..." -ForegroundColor Cyan
Write-Host ""

# 1. Init git if not already a repo
if (-not (Test-Path ".git")) {
    Write-Host "→ Initializing git repo..." -ForegroundColor Yellow
    git init
    git branch -M main
}

# 2. Stage and commit everything
Write-Host "→ Staging files..." -ForegroundColor Yellow
git add .

$status = git status --porcelain
if ($status) {
    git commit -m "Custom J+MM Bass Build site"
    Write-Host "→ Committed." -ForegroundColor Green
} else {
    Write-Host "→ Nothing new to commit." -ForegroundColor Gray
}

# 3. Create public GitHub repo and push
Write-Host "→ Creating GitHub repo and pushing..." -ForegroundColor Yellow
gh repo create bass-build `
    --public `
    --description "Custom J+MM Bass Build - Warmoth body and neck, Aguilar OBP-2, Seymour Duncan pickups" `
    --source=. `
    --remote=origin `
    --push

# 4. Get username and enable GitHub Pages
Write-Host "→ Enabling GitHub Pages..." -ForegroundColor Yellow
$username = gh api user --jq ".login"

gh api "repos/$username/bass-build/pages" `
    --method POST `
    -f "source[branch]=main" `
    -f "source[path]=/"

# 5. Done!
Write-Host ""
Write-Host "✅ All done!" -ForegroundColor Green
Write-Host ""
Write-Host "   Your site will be live at:" -ForegroundColor White
Write-Host "   https://$username.github.io/bass-build" -ForegroundColor Cyan
Write-Host ""
Write-Host "   GitHub Pages usually takes 1-2 minutes to go live." -ForegroundColor Gray
Write-Host "   Repo: https://github.com/$username/bass-build" -ForegroundColor Gray
Write-Host ""
