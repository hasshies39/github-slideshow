# Windows-only local server
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

bundle exec jekyll serve @args
