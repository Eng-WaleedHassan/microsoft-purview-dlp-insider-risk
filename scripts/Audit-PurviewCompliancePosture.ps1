<#
.SYNOPSIS
    Exports Microsoft Purview Sensitivity Labels, DLP Policies, and Retention Policies for audit sign-off.
#>
[CmdletBinding()]
param([string]$OutDir = '.\reports')

$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
Connect-IPPSSession

Get-Label | Select-Object DisplayName, Name, Priority, Disabled, ContentType |
    Export-Csv "$OutDir\purview-sensitivity-labels.csv" -NoTypeInformation -Encoding UTF8

Get-DlpCompliancePolicy | Select-Object Name, Enabled, Mode, DistributionStatus, WhenChanged |
    Export-Csv "$OutDir\purview-dlp-policies.csv" -NoTypeInformation -Encoding UTF8

Get-RetentionCompliancePolicy | Select-Object Name, Enabled, Mode, DistributionStatus |
    Export-Csv "$OutDir\purview-retention-policies.csv" -NoTypeInformation -Encoding UTF8

Write-Host "Purview compliance audit exported to $OutDir" -ForegroundColor Cyan
