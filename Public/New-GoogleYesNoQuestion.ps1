# Create a named Noul yes/no question for the provider's Decisions API.
function New-GoogleYesNoQuestion {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string] $Name,
        [Parameter(Mandatory)][ValidateNotNullOrEmpty()][string] $Question,
        [Parameter()][AllowNull()][object] $TrueCriteria,
        [Parameter()][AllowNull()][object] $FalseCriteria
    )
    $criteria = $null
    if ($null -ne $TrueCriteria -or $null -ne $FalseCriteria) {
        if ([string]::IsNullOrWhiteSpace([string]$TrueCriteria) -or [string]::IsNullOrWhiteSpace([string]$FalseCriteria)) {
            throw [System.ArgumentException]::new('Specify both TrueCriteria and FalseCriteria, or neither.')
        }
        $criteria = [ordered]@{ true_description=$TrueCriteria; false_description=$FalseCriteria }
    }
    return New-GoogleDecisionQuestion -Name $Name -Type Noul -Instructions $Question -Criteria $criteria
}
