[CmdletBinding(SupportsShouldProcess=$true,ConfirmImpact='High')]
param([string] $NuGetApiKey=$env:NuGetApiKey,[ValidateNotNullOrEmpty()][string] $Repository='PSGallery')
if ([string]::IsNullOrWhiteSpace($NuGetApiKey)) { throw 'Set $env:NuGetApiKey or pass -NuGetApiKey before publishing.' }
$manifest=Test-ModuleManifest -Path (Join-Path $PSScriptRoot 'PSAIGoogleDecisions.psd1') -ErrorAction Stop
if ($manifest.Name -ne 'PSAIGoogleDecisions') { throw "Unexpected module manifest: $($manifest.Name)." }
if ($PSCmdlet.ShouldProcess("$($manifest.Name) $($manifest.Version) to $Repository",'Publish PowerShell module')) {
    Publish-Module -Path $PSScriptRoot -Repository $Repository -NuGetApiKey $NuGetApiKey -ErrorAction Stop
}
