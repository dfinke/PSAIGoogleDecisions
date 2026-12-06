# Create a provider-neutral named question for a Decisions API request.
function New-GoogleDecisionQuestion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string] $Name,
        [Parameter(Mandatory)][ValidateSet('Noul','Choice','Score')][string] $Type,
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string] $Instructions,
        [Parameter()][AllowNull()][object] $Criteria
    )
    if ($Type -eq 'Choice' -and ($Criteria -isnot [System.Collections.IDictionary] -or $Criteria.Count -lt 2 -or $Criteria.Count -gt 255)) {
        throw [System.ArgumentException]::new("Choice question '$Name' requires 2 to 255 named options in Criteria.", 'Criteria')
    }
    if ($Type -eq 'Score' -and ($Criteria -isnot [System.Array] -or $Criteria.Count -lt 2 -or $Criteria.Count -gt 255)) {
        throw [System.ArgumentException]::new("Score question '$Name' requires 2 to 255 ordered levels in Criteria.", 'Criteria')
    }
    return [pscustomobject][ordered]@{ Name=$Name; Type=$Type; Instructions=$Instructions; Criteria=$Criteria }
}
