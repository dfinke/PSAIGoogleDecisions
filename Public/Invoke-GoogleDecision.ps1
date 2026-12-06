# Submit named questions to Gemini Decision 1 and return its parsed response.
function Invoke-GoogleDecision {
    [CmdletBinding(DefaultParameterSetName='QuestionObjects')]
    param(
        [Parameter(Mandatory,Position=0)][Alias('Input','State')][ValidateNotNull()][object] $InputObject,
        [Parameter(Mandatory,ParameterSetName='QuestionObjects')][ValidateNotNullOrEmpty()][object[]] $Question,
        [Parameter(Mandatory,ParameterSetName='QuestionMap')][ValidateNotNull()][System.Collections.IDictionary] $Questions,
        [Parameter()][ValidateNotNullOrEmpty()][string] $Model='gemini-decision-1',
        [Parameter()][ValidateNotNullOrEmpty()][uri] $Endpoint='https://generativelanguage.googleapis.com/v1beta/decisions',
        [Parameter()][ValidateRange(1,600)][int] $TimeoutSec=30
    )
    if ([string]::IsNullOrWhiteSpace($env:GEMINI_API_KEY)) { throw [System.InvalidOperationException]::new('GEMINI_API_KEY is not set. Set it before calling this command.') }
    if ($PSCmdlet.ParameterSetName -eq 'QuestionObjects') { $Questions=ConvertTo-GoogleDecisionQuestionMap -Question $Question }
    Assert-GoogleDecisionQuestions -Questions $Questions
    $payload=[ordered]@{ model=$Model; input=$InputObject; questions=$Questions }
    $body=ConvertTo-Json -InputObject $payload -Depth 100 -Compress
    $headers=@{ 'x-goog-api-key'=$env:GEMINI_API_KEY }
    try {
        return Invoke-RestMethod -Uri $Endpoint -Method Post -Headers $headers -ContentType 'application/json' -Body $body -TimeoutSec $TimeoutSec -ErrorAction Stop
    } catch {
        throw (New-GoogleDecisionHttpErrorRecord -ErrorRecord $_ -Provider 'Gemini Decisions')
    }
}



