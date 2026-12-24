# Sends the current Ironworks build to everyone who plays the pack.
# Usage:  .\publish.ps1 "what changed"            (uses ironworks\build\libs)
#         .\publish.ps1 "what changed" -Jar C:\path\to\ironworks-1.0.0.jar
# build_pack.py stamps the new pack version into the published jar; friends' games see the newer
# version at startup, download it themselves and finish on the next restart.
param(
    [Parameter(Mandatory = $true)][string]$Note,
    [string]$Jar = "C:\Users\dadef\MCreatorWorkspaces\ironworks\build\libs\ironworks-1.0.0.jar"
)
$ErrorActionPreference = "Stop"
$pack = $PSScriptRoot
$python = "C:\Users\dadef\AppData\Local\Programs\Python\Python313\python.exe"

if (-not (Test-Path $Jar)) { throw "No jar at $Jar - build Ironworks first." }

# Bump the last number of the pack version: 1.0.4 -> 1.0.5
$current = $null
if (Test-Path "$pack\pack.toml") {
    $current = (Select-String -Path "$pack\pack.toml" -Pattern '^version = "(.+)"').Matches.Groups[1].Value
}
if (-not $current) { $current = "1.0.0"; $next = "1.0.0" }
else { $p = $current.Split("."); $p[-1] = [string]([int]$p[-1] + 1); $next = $p -join "." }

& $python -I "$pack\tools\build_pack.py" $Jar $next
if ($LASTEXITCODE -ne 0) { throw "build_pack failed" }

Add-Content "$pack\CHANGELOG.md" "`n## $next ($(Get-Date -Format yyyy-MM-dd))`n- $Note"

git -C $pack add -A
git -C $pack commit -q -m "Pack $next`: $Note"
$remote = git -C $pack remote
if ($remote) {
    git -C $pack push -q
    Write-Host "Published pack $next. Friends get it the next time they start Minecraft, then restart (GitHub can take ~5 min to show it)."
} else {
    Write-Host "Pack $next saved locally (no online copy set up yet)."
}
