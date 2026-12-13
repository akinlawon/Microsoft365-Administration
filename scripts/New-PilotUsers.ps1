<#
.SYNOPSIS
Creates AkinCloud pilot users from CSV and assigns Microsoft 365 E3.
.DESCRIPTION
Uses Microsoft Graph PowerShell. Existing users are skipped. Temporary password
is supplied securely and users must change it at next sign-in.
.EXAMPLE
./New-PilotUsers.ps1 -CsvPath ./pilot-users.csv -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$CsvPath = "$PSScriptRoot/pilot-users.csv",
    [string]$SkuPartNumber = 'SPE_E3',
    [securestring]$InitialPassword = (Read-Host 'Temporary password for new users' -AsSecureString)
)

Connect-MgGraph -Scopes 'User.ReadWrite.All','Directory.ReadWrite.All','Organization.Read.All' -NoWelcome
$sku = Get-MgSubscribedSku | Where-Object SkuPartNumber -eq $SkuPartNumber
if (-not $sku) { throw "SKU $SkuPartNumber not found in tenant." }
$plainPassword = [System.Net.NetworkCredential]::new('', $InitialPassword).Password

Import-Csv $CsvPath | ForEach-Object {
    $existing = Get-MgUser -Filter "userPrincipalName eq '$($_.UserPrincipalName)'" -ErrorAction SilentlyContinue
    if ($existing) { Write-Warning "Skipping existing user $($_.UserPrincipalName)"; return }

    if ($PSCmdlet.ShouldProcess($_.UserPrincipalName, 'Create user and assign licence')) {
        $user = New-MgUser -DisplayName $_.DisplayName -GivenName $_.GivenName -Surname $_.Surname `
            -UserPrincipalName $_.UserPrincipalName -MailNickname $_.MailNickname `
            -Department $_.Department -JobTitle $_.JobTitle -UsageLocation $_.UsageLocation `
            -AccountEnabled -PasswordProfile @{ Password = $plainPassword; ForceChangePasswordNextSignIn = $true }

        Set-MgUserLicense -UserId $user.Id -AddLicenses @(@{ SkuId = $sku.SkuId }) -RemoveLicenses @()

        if ($_.ManagerUserPrincipalName) {
            $manager = Get-MgUser -Filter "userPrincipalName eq '$($_.ManagerUserPrincipalName)'"
            if ($manager) {
                Set-MgUserManagerByRef -UserId $user.Id -BodyParameter @{ '@odata.id' = "https://graph.microsoft.com/v1.0/users/$($manager.Id)" }
            }
        }
        Write-Host "Created $($_.UserPrincipalName)"
    }
}
