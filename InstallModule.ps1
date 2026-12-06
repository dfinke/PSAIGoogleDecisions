[CmdletBinding()]
param([string] $FullPath)
$moduleName='PSAIGoogleDecisions'
$sourcePath=(Resolve-Path -LiteralPath $PSScriptRoot).Path
if ([string]::IsNullOrWhiteSpace($FullPath)) {
    $root=($env:PSModulePath -split [System.IO.Path]::PathSeparator | Where-Object { $_ -and $_ -notlike "$PSHOME*" } | Select-Object -First 1)
    if (-not $root) { throw 'No module folder found in PSModulePath. Pass -FullPath explicitly.' }
    $FullPath=Join-Path $root $moduleName
}
$target=[System.IO.Path]::GetFullPath($FullPath)
New-Item -ItemType Directory -Path $target -Force | Out-Null
foreach ($name in @('PSAIGoogleDecisions.psd1','PSAIGoogleDecisions.psm1')) { Copy-Item -LiteralPath (Join-Path $sourcePath $name) -Destination (Join-Path $target $name) -Force }
foreach ($name in @('Public','Private')) { Copy-Item -LiteralPath (Join-Path $sourcePath $name) -Destination $target -Recurse -Force }
"Installed $moduleName to $target."
