<#
.SYNOPSIS
Runs the AkinCloud compromise/termination offboarding playbook.
.DESCRIPTION
Revokes sessions, blocks sign-in, resets password, converts mailbox to shared,
grants team-lead access, enables internal auto-reply, and removes E3 licence.
Requires manager approval before mailbox conversion.
.EXAMPLE
./Invoke-UserOffboarding.ps1 -UserPrincipalName daniel.ivanov@akincloud.onmicrosoft.com -TeamLeadUpn evelyn.taylor@akincloud.onmicrosoft.com -ManagerApproved -WhatIf
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
param(
    [Parameter(Mandatory)][string]$UserPrincipalName,
    [Parameter(Mandatory)][string]$TeamLeadUpn,
    [switch]$ManagerApproved,
    [string]$AutoReplyMessage = 'This mailbox is now monitored by the team. Please contact the team lead for assistance.'
)

if (-not $ManagerApproved) { throw 'Manager approval is required before mailbox conversion.' }

Connect-MgGraph -Scopes 'User.ReadWrite.All','Directory.ReadWrite.All','Organization.Read.All' -NoWelcome
Connect-ExchangeOnline -ShowBanner:$false

$user = Get-MgUser -Filter "userPrincipalName eq '$UserPrincipalName'"
if (-not $user) { throw "User not found: $UserPrincipalName" }

if ($PSCmdlet.ShouldProcess($UserPrincipalName, 'Revoke sessions, block sign-in, reset password, convert mailbox, remove licence')) {
    Revoke-MgUserSignInSession -UserId $user.Id
    Update-MgUser -UserId $user.Id -AccountEnabled:$false

    $newPassword = [guid]::NewGuid().ToString('N') + '!Aa1'
    Update-MgUser -UserId $user.Id -PasswordProfile @{ Password = $newPassword; ForceChangePasswordNextSignIn = $true }

    Set-Mailbox -Identity $UserPrincipalName -Type Shared
    Add-MailboxPermission -Identity $UserPrincipalName -User $TeamLeadUpn -AccessRights FullAccess -AutoMapping $true
    Set-MailboxAutoReplyConfiguration -Identity $UserPrincipalName -AutoReplyState Enabled -InternalMessage $AutoReplyMessage

    $e3 = Get-MgSubscribedSku | Where-Object SkuPartNumber -eq 'SPE_E3'
    if ($e3) { Set-MgUserLicense -UserId $user.Id -AddLicenses @() -RemoveLicenses @($e3.SkuId) }

    Write-Host "Offboarding complete for $UserPrincipalName. Shared mailbox access granted to $TeamLeadUpn."
}
