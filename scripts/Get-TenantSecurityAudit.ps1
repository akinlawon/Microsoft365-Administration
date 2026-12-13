<#
.SYNOPSIS
Exports MFA registration, admin role assignments, and licence usage to CSV.
.EXAMPLE
./Get-TenantSecurityAudit.ps1 -OutputFolder ./audit-output
#>
[CmdletBinding()]
param([string]$OutputFolder = "$PSScriptRoot/audit-output")

New-Item -ItemType Directory -Path $OutputFolder -Force | Out-Null
Connect-MgGraph -Scopes 'User.Read.All','Directory.Read.All','Reports.Read.All','Organization.Read.All','RoleManagement.Read.Directory' -NoWelcome

Get-MgReportAuthenticationMethodUserRegistrationDetail -All |
    Select-Object UserPrincipalName, UserDisplayName, IsMfaRegistered, IsMfaCapable, IsSsprRegistered, MethodsRegistered |
    Export-Csv "$OutputFolder/mfa-registration.csv" -NoTypeInformation

Get-MgDirectoryRole -All | ForEach-Object {
    $role = $_
    Get-MgDirectoryRoleMember -DirectoryRoleId $role.Id -All | ForEach-Object {
        [pscustomobject]@{ Role = $role.DisplayName; MemberId = $_.Id; MemberType = $_.AdditionalProperties.'@odata.type' }
    }
} | Export-Csv "$OutputFolder/admin-role-assignments.csv" -NoTypeInformation

Get-MgSubscribedSku | Select-Object SkuPartNumber, SkuId,
    @{Name='EnabledUnits';Expression={$_.PrepaidUnits.Enabled}},
    @{Name='ConsumedUnits';Expression={$_.ConsumedUnits}},
    @{Name='AvailableUnits';Expression={$_.PrepaidUnits.Enabled - $_.ConsumedUnits}} |
    Export-Csv "$OutputFolder/licence-usage.csv" -NoTypeInformation

Write-Host "Audit exports written to $OutputFolder"
