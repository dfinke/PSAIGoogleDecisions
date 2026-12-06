# Set GEMINI_API_KEY before running this live example.
Import-Module (Join-Path $PSScriptRoot '..\PSAIGoogleDecisions.psd1')

$inputText = 'The package arrived with a broken screen. I cannot sign in.'
$questions = @(
    New-GoogleYesNoQuestion -Name damaged -Question 'Does the customer report a damaged item?'
    New-GoogleDecisionQuestion -Name route -Type Choice `
        -Instructions 'Which team should handle this request?' `
        -Criteria @{
        billing   = 'Charges or refunds'
        technical = 'Product bugs'
        account   = 'Sign-in and access'
    }
    New-GoogleDecisionQuestion -Name urgency -Type Score `
        -Instructions 'How urgent is this request?' `
        -Criteria @('Can wait', 'Needs attention soon', 'Urgent')
)

$result = Invoke-GoogleDecision -Input $inputText -Question $questions

Write-Output 'Input evaluated against all three decisions:'
Write-Output ('  ' + $inputText)

$damage = $result.answers.damaged
$route = $result.answers.route
$urgency = $result.answers.urgency

Write-Output ''
Write-Output ("Damaged item: {0:P1} chance of yes (confidence {1:P1})" -f $damage.noul, $damage.confidence)
Write-Output ("Suggested team: {0} (confidence {1:P1})" -f $route.choice, $route.confidence)
Write-Output 'Team probabilities:'
$route.probabilities | Format-List

Write-Output ("Urgency score: {0:N2} on a 0–2 scale (confidence {1:P1})" -f $urgency.score, $urgency.confidence)
Write-Output 'Rubric: 0 = Can wait; 1 = Needs attention soon; 2 = Urgent'
