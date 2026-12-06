# Validate question maps before any network request is made.
function Assert-GoogleDecisionQuestions {
    [CmdletBinding()]
    param([Parameter(Mandatory)][ValidateNotNull()][System.Collections.IDictionary] $Questions)
    if ($Questions.Count -lt 1 -or $Questions.Count -gt 1000) {
        throw [System.ArgumentException]::new('Questions must contain between 1 and 1000 named questions.', 'Questions')
    }
    foreach ($name in $Questions.Keys) {
        $q = $Questions[$name]
        if ($q -isnot [System.Collections.IDictionary]) { throw [System.ArgumentException]::new("Question '$name' must be a dictionary.", 'Questions') }
        if (-not $q.Contains('type') -or $q.type -notin @('noul','choice','score')) { throw [System.ArgumentException]::new("Question '$name' type must be noul, choice, or score.", 'Questions') }
        if (-not $q.Contains('instructions') -or [string]::IsNullOrWhiteSpace([string]$q.instructions)) { throw [System.ArgumentException]::new("Question '$name' requires non-empty instructions.", 'Questions') }
        if ($q.type -eq 'noul' -and $null -ne $q.criteria -and ($q.criteria -isnot [System.Collections.IDictionary] -or -not $q.criteria.Contains('true_description') -or -not $q.criteria.Contains('false_description'))) { throw [System.ArgumentException]::new("Noul question '$name' criteria must include true_description and false_description.", 'Questions') }
        if ($q.type -eq 'choice' -and ($q.criteria -isnot [System.Collections.IDictionary] -or $q.criteria.Count -lt 2 -or $q.criteria.Count -gt 255)) { throw [System.ArgumentException]::new("Choice question '$name' requires 2 to 255 named criteria.", 'Questions') }
        if ($q.type -eq 'score' -and ($q.criteria -isnot [System.Array] -or $q.criteria.Count -lt 2 -or $q.criteria.Count -gt 255)) { throw [System.ArgumentException]::new("Score question '$name' requires 2 to 255 ordered criteria.", 'Questions') }
    }
}
