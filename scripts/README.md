# PowerShell Automation

Reusable Microsoft Graph and Exchange Online automation for AkinCloud.

| Script | Purpose |
|---|---|
| `New-PilotUsers.ps1` | Creates pilot users from `pilot-users.csv`, assigns Microsoft 365 E3, and sets managers. |
| `Invoke-UserOffboarding.ps1` | Runs the compromise/termination playbook: revoke sessions, block sign-in, reset password, convert mailbox to shared, grant team-lead access, auto-reply, remove licence. |
| `Get-TenantSecurityAudit.ps1` | Exports MFA registration, admin role assignments, and licence usage to CSV. |
| `Set-ExchangeSecurityBaseline.ps1` | Blocks automatic external forwarding and reports anti-phishing, anti-spam, Safe Links, and Safe Attachments policies. |

## Requirements

```powershell
Install-Module Microsoft.Graph -Scope CurrentUser
Install-Module ExchangeOnlineManagement -Scope CurrentUser
```

## Safety

- Review scripts before running them.
- Use `-WhatIf` first where supported.
- Never commit passwords, tokens, tenant IDs, or temporary-password output files.
- Offboarding requires manager approval before mailbox conversion.
