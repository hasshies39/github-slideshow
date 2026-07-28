# Windows-only CI build
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

bundle exec jekyll build --baseurl "."
htmlproofer _site/index.html --empty-alt-ignore
