# Windows-only setup for github-slideshow
# Requires: Ruby + Bundler, Node.js (for reveal.js)

$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

Write-Host "==> Checking Ruby..."
if (-not (Get-Command ruby -ErrorAction SilentlyContinue)) {
  Write-Error "Ruby が見つかりません。https://rubyinstaller.org/ から Ruby+Devkit をインストールしてください。"
}

Write-Host "==> Checking Bundler..."
if (-not (Get-Command bundle -ErrorAction SilentlyContinue)) {
  Write-Host "==> Installing Bundler..."
  gem install bundler
}

if (Test-Path "Gemfile") {
  Write-Host "==> Installing gem dependencies..."
  bundle install --no-cache --quiet --without production
}

if (Test-Path "package-lock.json") {
  Write-Host "==> Installing npm dependencies..."
  if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
    Write-Error "npm が見つかりません。https://nodejs.org/ から Node.js をインストールしてください。"
  }
  npm ci
}

Write-Host "==> App is now ready to go! (Windows)"
