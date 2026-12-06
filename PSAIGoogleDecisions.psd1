@{
    RootModule        = 'PSAIGoogleDecisions.psm1'
    ModuleVersion     = '0.1.0'
    GUID              = 'd5b846c0-6197-4c4e-a36e-79800289e46b'
    Author            = 'David Finke'
    Copyright         = '(c) 2026 David Finke'
    Description       = 'A PowerShell client for the Google Decisions API.'
    PowerShellVersion = '5.1'
    CompatiblePSEditions = @('Desktop', 'Core')
    FunctionsToExport = @('Invoke-GoogleDecision', 'New-GoogleDecisionQuestion', 'New-GoogleYesNoQuestion')
    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()
    PrivateData       = @{
        PSData = @{
            Tags          = @('Google', 'Decisions', 'API', 'PowerShell')
            ProjectUri    = 'https://github.com/dfinke/PSAIGoogleDecisions'
            LicenseUri    = 'https://github.com/dfinke/PSAIGoogleDecisions/blob/main/LICENSE'
            ReleaseNotes  = 'Initial release with named question helpers and an API client for Noul, Choice, and Score decisions.'
        }
    }
}
