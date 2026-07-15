$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host ''
    Write-Host 'BeatBot vyzaduje Node.js. Stahnete LTS verzi z https://nodejs.org/' -ForegroundColor Yellow
    Write-Host 'Po instalaci zavrete a znovu otevrite terminal a spustte tento soubor.'
    Write-Host ''
    Read-Host 'Stisknete Enter pro ukonceni'
    exit 1
}

if (-not (Test-Path 'node_modules')) {
    Write-Host 'Instaluji zavislosti BeatBot...' -ForegroundColor Cyan
    npm install
}

Write-Host 'Spoustim BeatBot na http://localhost:5173' -ForegroundColor Green
npm run dev -- --open
