# Builds friends\Ironworks.zip: a Prism instance that updates itself from the pack on every launch.
$ErrorActionPreference = "Stop"
$p = Split-Path $PSScriptRoot -Parent
$url = "https://raw.githubusercontent.com/Cr45h0v3rR1D3-DEF/ironworks-pack/main/pack.toml"
$stage = "$p\friends\stage"
if (Test-Path $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
New-Item -ItemType Directory -Force "$stage\minecraft" | Out-Null
Copy-Item "$p\friends\download\packwiz-installer-bootstrap.jar" "$stage\minecraft\"

$cfg = @"
[General]
ConfigVersion=1.2
InstanceType=OneSix
name=Ironworks
iconKey=default
OverrideCommands=true
PreLaunchCommand="`$INST_JAVA" -jar packwiz-installer-bootstrap.jar $url
WrapperCommand=
PostExitCommand=
"@
[IO.File]::WriteAllText("$stage\instance.cfg", $cfg.Replace("`r`n", "`n"))

$pack = @'
{
    "components": [
        { "uid": "net.minecraft", "version": "1.21.1", "important": true },
        { "uid": "net.fabricmc.intermediary", "version": "1.21.1", "dependencyOnly": true },
        { "uid": "net.fabricmc.fabric-loader", "version": "0.20.1" }
    ],
    "formatVersion": 1
}
'@
[IO.File]::WriteAllText("$stage\mmc-pack.json", $pack)

$zip = "$p\friends\Ironworks.zip"
if (Test-Path $zip) { Remove-Item -LiteralPath $zip }
# Python's zipfile writes forward-slash paths; PowerShell 5.1's Compress-Archive writes backslashes,
# which Prism on macOS/Linux reads as part of the file name.
$py = "import os,sys,zipfile`nz=zipfile.ZipFile(sys.argv[2],'w',zipfile.ZIP_DEFLATED)`nfor d,_,fs in os.walk(sys.argv[1]):`n  for f in fs:`n    a=os.path.join(d,f); z.write(a, os.path.relpath(a,sys.argv[1]).replace(os.sep,'/'))`nz.close()"
& "C:\Users\dadef\AppData\Local\Programs\Python\Python313\python.exe" -I -c $py $stage $zip
if ($LASTEXITCODE -ne 0) { throw "zip failed" }
Write-Host "Built $zip"
