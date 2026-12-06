# PSAIGoogleDecisions

**PSAIGoogleDecisions is a PowerShell client for the Gemini Decisions API.** It sends named `noul` (yes/no), `choice`, and `score` questions and returns typed answers with probabilities.

## Installation

Run `./InstallModule.ps1`, or add this folder to `PSModulePath` and import `PSAIGoogleDecisions.psd1`.

## Quick start

```powershell
# Set GEMINI_API_KEY before running this live example.
Import-Module PSAIGoogleDecisions

$questions = @(
    New-GoogleYesNoQuestion -Name damaged -Question 'Does the customer report a damaged item?'
    New-GoogleDecisionQuestion -Name route -Type Choice `
        -Instructions 'Which team should handle this request?' `
        -Criteria @{ billing='Charges or refunds'; technical='Product bugs'; account='Sign-in and access' }
    New-GoogleDecisionQuestion -Name urgency -Type Score `
        -Instructions 'How urgent is this request?' `
        -Criteria @('Can wait','Needs attention soon','Urgent')
)
$result = Invoke-GoogleDecision -Input 'The package arrived with a broken screen. I cannot sign in.' -Question $questions
$result.answers.damaged.noul
$result.answers.route.choice
$result.answers.urgency.score
```

## Direct API-shaped questions

Pass a named map with `-Questions` when you already have wire-format question definitions. The helper functions create the same shape from `-Question` objects.

```powershell
$questions = @{
    route = @{
        type = 'choice'
        instructions = 'Which team should handle this request?'
        criteria = @{ billing='Charges and refunds'; technical='Product issues' }
    }
}
```

- `New-GoogleYesNoQuestion` creates a named `noul` question. Optional `-TrueCriteria` and `-FalseCriteria` are sent when both are supplied.
- `New-GoogleDecisionQuestion` creates `Noul`, `Choice`, or `Score` questions.
- `Invoke-GoogleDecision` sends one decision request containing all questions.
- `-TimeoutSec` defaults to 30 seconds and accepts 1 through 600.

## Provider setup

Set `GEMINI_API_KEY`. Requests use `POST https://generativelanguage.googleapis.com/v1beta/decisions`, model `gemini-decision-1`, and the `x-goog-api-key` header. Gemini Decisions currently uses the Gemini Developer API `v1beta` endpoint. Its `-Input` accepts the Gemini Decisions content format, including multimodal content blocks.

Each question object needs `type` and `instructions`. `choice` criteria use a map of labels to descriptions; `score` criteria use an ordered array of levels. Keep thresholds and resulting actions in your application code.

## Related modules

- [Jev](https://github.com/dfinke/Jev)
- [PSAIOpenAIDecisions](https://github.com/dfinke/PSAIOpenAIDecisions)
- [PSAIPerplexityDecisions](https://github.com/dfinke/PSAIPerplexityDecisions)
- [PSAIMicrosoftDecisions](https://github.com/dfinke/PSAIMicrosoftDecisions)
- [PSAIGoogleDecisions](https://github.com/dfinke/PSAIGoogleDecisions)

## License

MIT. See [LICENSE](LICENSE).
