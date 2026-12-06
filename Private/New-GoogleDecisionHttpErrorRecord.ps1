# Produce concise HTTP errors without exposing request headers or credentials.
function New-GoogleDecisionHttpErrorRecord {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][System.Management.Automation.ErrorRecord] $ErrorRecord,
        [Parameter(Mandatory)][string] $Provider
    )
    $response=$ErrorRecord.Exception.Response
    $status=$null; $detail=$null
    if ($null -ne $response) {
        try { $status=[int]$response.StatusCode } catch { }
        try {
            if ($response.PSObject.Methods.Name -contains 'GetResponseStream') {
                $reader=[System.IO.StreamReader]::new($response.GetResponseStream())
                try { $detail=$reader.ReadToEnd() } finally { $reader.Dispose() }
            } elseif ($response.Content -is [System.Net.Http.HttpContent]) { $detail=$response.Content.ReadAsStringAsync().GetAwaiter().GetResult() }
        } catch { }
    }
    if ([string]::IsNullOrWhiteSpace($detail)) { $detail=if ($null -ne $status) { "The API returned HTTP $status." } else { 'Check network connectivity and try again.' } }
    $message=if ($null -ne $status) { "$Provider request failed (HTTP $status): $detail" } else { "$Provider request failed: $detail" }
    $exception=[System.Net.Http.HttpRequestException]::new($message,$ErrorRecord.Exception)
    return [System.Management.Automation.ErrorRecord]::new($exception,'DecisionRequestFailed',[System.Management.Automation.ErrorCategory]::InvalidOperation,$null)
}
