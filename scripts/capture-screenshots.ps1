# Captures the tool screenshots shown on the homepage into assets/images/screens/.
# Uses headless Edge (already on Windows), so there's nothing to install.
# Usage: powershell -ExecutionPolicy Bypass -File scripts/capture-screenshots.ps1 [-Only subspaid,tax-estimator]

param([string[]]$Only)

$base = "https://rndnick.github.io/nick-williams-portfolio/tools"
$shots = [ordered]@{
  "subnet-calculator"         = "$base/subnet-calculator/"
  "password-policy-generator" = "$base/password-policy-generator/"
  "asset-tracker"             = "$base/asset-tracker/"
  "it-helpdesk"               = "https://rndnick.github.io/it-helpdesk/"
  "trailer-checklist"         = "https://safecouple.app/"
  "tachograph-calculator"     = "$base/tachograph-calculator/"
  "wtd-calculator"            = "$base/wtd-calculator/"
  "tradesman-crm"             = "https://rndnick.github.io/trade-crm/"
  "job-quote-calculator"      = "$base/job-quote-calculator/"
  "tax-estimator"             = "$base/tax-estimator/"
  "subspaid"                  = "https://subspaid.com/"
  "stageflow"                 = "https://rndnick.github.io/stageflow/#/p/ex_warehouse/overview"
  "cis-invoice"               = "$base/cis-invoice/?example"
  "starter-leaver"            = "$base/starter-leaver/?example"
  "email-dns-checker"         = "$base/email-dns-checker/?example"
}

$edge = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
$out = Join-Path (Split-Path -Parent $PSScriptRoot) "assets\images\screens"
New-Item -ItemType Directory -Force $out | Out-Null

foreach ($name in $shots.Keys) {
  if ($Only -and $Only -notcontains $name) { continue }
  $profile = Join-Path $env:TEMP "shot-profile-$name"
  $file = Join-Path $out "$name.png"
  & $edge --headless=new --disable-gpu --hide-scrollbars --window-size=1100,720 `
    --virtual-time-budget=10000 --user-data-dir="$profile" `
    --screenshot="$file" $shots[$name] 2>$null | Out-Null
  Remove-Item -Recurse -Force $profile -ErrorAction SilentlyContinue
  Write-Host "$name -> $file"
}
