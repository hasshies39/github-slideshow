# Windows-only staging publish
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

$account = "training-staging"
$repo = if ($args.Count -ge 1 -and $args[0]) { $args[0] } else { "caption-this" }

Write-Host ""
Write-Host "# Building site..."
Write-Host "--------------------------------------------------"
$env:DISABLE_WHITELIST = "1"
bundle exec jekyll build --baseurl "/$account/$repo"

Write-Host ""
Write-Host "# Creating a temp Git repo..."
Write-Host "--------------------------------------------------"
Set-Location "_site"
git init
git remote add staging "https://ghe.io/$account/$repo.git"
git add .
git commit -m "Staging latest changes"

Write-Host ""
Write-Host "# Publishing..."
Write-Host "--------------------------------------------------"
git push staging master:gh-pages --force
git remote rm staging

Write-Host ""
Write-Host "# Success!"
Start-Process "https://pages.ghe.io/$account/$repo/"
