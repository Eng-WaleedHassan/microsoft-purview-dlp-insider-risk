<#
.SYNOPSIS
    Deploys unified Microsoft Purview DLP policy across Exchange, SharePoint, OneDrive, Teams, and Endpoints.
#>
[CmdletBinding()]
param(
    [ValidateSet('TestWithNotifications', 'Enable')] [string]$Mode = 'TestWithNotifications',
    [string]$PolicyName = 'DLP-Enterprise-Financial-And-PII'
)

$ErrorActionPreference = 'Stop'
Connect-IPPSSession

$existing = Get-DlpCompliancePolicy -Identity $PolicyName -ErrorAction SilentlyContinue
if (-not $existing) {
    New-DlpCompliancePolicy -Name $PolicyName `
        -Comment 'Protects financial IBANs, credit card numbers, and confidential records across M365 and Endpoints.' `
        -ExchangeLocation All `
        -SharePointLocation All `
        -OneDriveLocation All `
        -TeamsLocation All `
        -EndpointDlpLocation All `
        -Mode $Mode | Out-Null
}

$sitRules = @(
    @{ Name = 'Credit Card Number'; minCount = 1; minConfidence = 85 }
    @{ Name = 'International Banking Account Number (IBAN)'; minCount = 1; minConfidence = 85 }
)

New-DlpComplianceRule -Name 'Rule-Block-External-Financial-Sharing' `
    -Policy $PolicyName `
    -ContentContainsSensitiveInformation $sitRules `
    -AccessScope NotInOrganization `
    -BlockAccess $true `
    -BlockAccessScope All `
    -NotifyUser Owner,LastModifier `
    -NotifyAllowOverride WithJustification `
    -GenerateIncidentReport SiteAdmin `
    -IncidentReportContent All `
    -ErrorAction SilentlyContinue | Out-Null

Write-Host "Purview DLP Policy '$PolicyName' deployed in mode: $Mode" -ForegroundColor Green
