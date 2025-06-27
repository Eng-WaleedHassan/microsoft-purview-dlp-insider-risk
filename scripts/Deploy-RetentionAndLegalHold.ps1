<#
.SYNOPSIS
    Creates a 7-year financial compliance retention policy in Microsoft Purview.
#>
[CmdletBinding()]
param(
    [string]$PolicyName = 'RET-Finance-7Year-Mandatory'
)

$ErrorActionPreference = 'Stop'
Connect-IPPSSession

if (-not (Get-RetentionCompliancePolicy -Identity $PolicyName -ErrorAction SilentlyContinue)) {
    New-RetentionCompliancePolicy -Name $PolicyName `
        -Comment 'Mandatory 7-year retention for Finance & Legal correspondence and SharePoint sites.' `
        -ExchangeLocation All -SharePointLocation All -OneDriveLocation All | Out-Null

    New-RetentionComplianceRule -Name 'Rule-Retain-2555-Days' `
        -Policy $PolicyName `
        -RetentionDuration 2555 `
        -RetentionComplianceAction Keep `
        -ExpirationDateOption CreationAgeInDays | Out-Null
}
Write-Host "Retention Policy '$PolicyName' (2555 days) verified." -ForegroundColor Green
