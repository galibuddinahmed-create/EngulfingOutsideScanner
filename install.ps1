# Installs EngulfingOutsideScanner into every MT5 terminal on this PC and compiles it.
#
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
#
# For each MT5 data folder under %APPDATA%\MetaQuotes\Terminal it copies the .mq5 into
# MQL5\Indicators, compiles it with that terminal's MetaEditor64.exe and prints the result.
# MT4 terminals are skipped (no MQL5 folder). The freshly compiled .ex5 is copied back
# into .\compiled so the repo always holds the latest build.

$ErrorActionPreference = "Stop"
throw "This repo is archived. EngulfingOutsideScanner moved to the mt5-indicators repo; install it with that repo's deploy.ps1. Running this would put the old 2.70 back."
$name     = "EngulfingOutsideScanner"
$source   = Join-Path $PSScriptRoot "$name.mq5"
$compiled = Join-Path $PSScriptRoot "compiled"
$root     = Join-Path $env:APPDATA "MetaQuotes\Terminal"

if (-not (Test-Path $source)) { throw "Source not found: $source" }
New-Item -ItemType Directory -Force $compiled | Out-Null

$ok = 0; $failed = 0
foreach ($dir in Get-ChildItem $root -Directory) {
    $indicators = Join-Path $dir.FullName "MQL5\Indicators"
    $originFile = Join-Path $dir.FullName "origin.txt"
    if (-not (Test-Path $indicators) -or -not (Test-Path $originFile)) { continue }

    $install = (Get-Content $originFile -Raw -Encoding Unicode).Trim()
    $editor  = Join-Path $install "MetaEditor64.exe"
    if (-not (Test-Path $editor)) { continue }

    $target = Join-Path $indicators "$name.mq5"
    $log    = Join-Path $indicators "$name.log"
    Copy-Item $source $target -Force
    Start-Process -FilePath $editor -ArgumentList "/compile:`"$target`"", "/log" -Wait | Out-Null

    $result = (Get-Content $log -Encoding Unicode | Select-String "^Result").Line
    "{0,-40} {1}" -f (Split-Path $install -Leaf), $result

    if ($result -match "^Result: 0 errors") {
        $ok++
        Copy-Item (Join-Path $indicators "$name.ex5") $compiled -Force
    } else {
        $failed++
        Get-Content $log -Encoding Unicode | Select-String "error" | ForEach-Object { "    " + $_.Line }
    }
}

""
"Installed in $ok terminal(s), failed in $failed."
if ($ok -gt 0) { "Refresh the Navigator in MT5 (right-click Indicators > Refresh) and re-attach the indicator." }
