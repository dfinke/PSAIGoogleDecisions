# Convert helper-created question objects to a named wire-format map.
function ConvertTo-GoogleDecisionQuestionMap {
    [CmdletBinding()]
    param([Parameter(Mandatory)][ValidateNotNullOrEmpty()][object[]] $Question)
    $map = [ordered]@{}
    foreach ($item in $Question) {
        if ($null -eq $item -or $null -eq $item.PSObject.Properties['Name'] -or $null -eq $item.PSObject.Properties['Type'] -or $null -eq $item.PSObject.Properties['Instructions']) {
            throw [System.ArgumentException]::new('Each Question must include Name, Type, and Instructions properties.', 'Question')
        }
        $name = [string]$item.Name
        if ([string]::IsNullOrWhiteSpace($name)) { throw [System.ArgumentException]::new('Question names cannot be empty.', 'Question') }
        if ($map.Contains($name)) { throw [System.ArgumentException]::new("Question names must be unique. Duplicate name: '$name'.", 'Question') }
        $q = [ordered]@{ type=([string]$item.Type).ToLowerInvariant(); instructions=$item.Instructions }
        if ($null -ne $item.Criteria) { $q.criteria = $item.Criteria }
        $map[$name] = $q
    }
    return $map
}
