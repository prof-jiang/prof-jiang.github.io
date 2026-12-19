param([switch]$PublishCopy)
# Build outside Dropbox so Quarto can rename and remove its temporary files.
$ErrorActionPreference = 'Stop'
$stage = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ("jiang-" + [guid]::NewGuid()))
Push-Location $stage
try {
    Copy-Item -Path "$PSScriptRoot/_quarto.yml","$PSScriptRoot/index.qmd","$PSScriptRoot/assets","$PSScriptRoot/articles" -Destination . -Recurse
    quarto render
    if ($LASTEXITCODE) { throw 'Quarto render failed' }
    $out = Join-Path $PSScriptRoot '_site'
    New-Item -ItemType Directory -Force "$out/articles" | Out-Null
    Copy-Item _site/index.html $out -Force
    Copy-Item _site/articles/*.html "$out/articles" -Force
    if ($PublishCopy) {
        Copy-Item _site/index.html "$PSScriptRoot/index.html" -Force
        Copy-Item _site/articles/*.html "$PSScriptRoot/articles" -Force
    }
} finally {
    Pop-Location
    Remove-Item -LiteralPath $stage.FullName -Recurse -Force
}

