# AkinCloud — Microsoft 365 Administration

This portfolio documents Microsoft 365 administration for **AkinCloud**, a fictional
Toronto-based IT services company implemented in a Microsoft 365 E3 trial tenant.
I configured tenant identity and release controls, onboarded a 10-user pilot across
IT, HR, and Marketing, automated administration with PowerShell, validated Microsoft
365 Apps and mail flow, secured collaboration and email, and implemented governance,
monitoring, and reporting.

## Highlights

- **Compromise and offboarding playbook:** revoked sessions, reset password, blocked sign-in, converted mailbox to shared, released the E3 licence, deleted and restored the user.
- **Live DLP validation:** Canada Financial Data policy detected credit-card content sent externally and notified the user.
- **Email authentication investigation:** used MxToolbox header analysis to explain RFC 5321 vs RFC 5322 sender spoofing and SPF/DKIM/DMARC alignment.
- **Automated monthly reporting:** Power Automate sends Microsoft 365 usage-report links to department leads every month.
- **Reusable PowerShell automation:** Graph and Exchange scripts for pilot-user creation, offboarding, tenant security audit, and Exchange security baseline checks.

## Project summary

I bulk-imported pilot users and assigned Microsoft 365 E3 licences, created department
groups, configured SharePoint and OneDrive controls, enabled Teams/Viva collaboration,
applied Defender Standard protection with Safe Links and Safe Attachments, created
Message Encryption and DLP controls, generated usage reports, scheduled monthly report
notifications with Power Automate, and monitored Service Health.

The linked sprint pages explain the actions I took step by step and show the screenshot
evidence for each configuration or validation. This is a simulated lab: screenshots
prove the documented configuration state, not production readiness.

## Project categories

| Category | What it does | Lab work |
|---|---|---|
| [Tenant identity and release controls](01-Tenant-Identity-and-Release-Controls/README.md) | Brands the tenant and controls update rollout. | Configured logo/link, help-desk contact, and targeted-release users. |
| [Workforce onboarding and department access](02-Workforce-Onboarding-and-Department-Access/README.md) | Provisions users and department access. | Bulk-imported 10 users, assigned E3 licences, completed profiles, created IT/HR/Marketing groups. |
| [Administration automation proof](03-Administration-Automation-Proof/README.md) | Automates repeatable admin tasks. | Connected to Microsoft Graph with least-privilege scopes, checked SKU usage, verified five pilot users, unassigned and reassigned E3 licence with PowerShell. |
| [Apps and mail readiness](04-Apps-and-Mail-Readiness/README.md) | Deploys client apps and proves mail flow. | Installed Microsoft 365 Apps on a VM, sent Outlook mail, confirmed delivery. |
| [Mail collaboration and encryption](05-Mail-Collaboration-and-Encryption/README.md) | Provides shared mail routes and protects internal email. | Created shared mailbox/distribution list and validated Message Encryption. |
| [Team and social collaboration](06-Team-and-Social-Collaboration/README.md) | Enables controlled collaboration. | Validated team creation and internal-only Viva Engage communities/policy. |
| [Content collaboration and sharing controls](07-Content-Collaboration-and-Sharing-Controls/README.md) | Secures department files and sharing. | Configured SharePoint permissions/versioning and restricted OneDrive sharing. |
| [Threat protection baseline](08-Threat-Protection-Baseline/README.md) | Protects email and reviews security posture. | Reviewed Secure Score; enabled Standard protection, Safe Links, Safe Attachments, anti-phishing/anti-malware. |
| [Governance, monitoring, and reporting](09-Governance-Monitoring-and-Reporting/README.md) | Governs data and monitors the tenant. | Created retention/alert/DLP controls, generated reports, scheduled monthly notifications, monitored Service Health. |
| [Identity security](10-Identity-Security/README.md) | Protects user sign-ins and admin access. | Reviewed MFA and Conditional Access, audited directory roles, checked Evelyn Authenticator methods, and reviewed recent sign-in logs with Graph PowerShell. |
| [User lifecycle and offboarding](11-User-Lifecycle-and-Offboarding/README.md) | Handles compromised or terminated users safely. | Revoked sessions, reset password, blocked sign-in, converted mailbox to shared, deleted and restored the user. |
| [Intune device management](12-Intune-Device-Management/README.md) | Manages apps and endpoint security. | Configured automatic MDM enrollment, created a Windows compliance policy, enrolled a Windows VM through Company Portal, and reviewed its Noncompliant remediation state. |
| [Exchange security and mail flow](13-Exchange-Security-and-Mail-Flow/README.md) | Protects email from forwarding, spam, phishing, and spoofing. | Hunted forwarding inbox rules, blocked automatic external forwarding with AutoForwardingMode Off, summarized Get-MessageTraceV2 results, reviewed anti-spam quarantine and SPF/DKIM/DMARC analysis. |
| [Purview compliance validation](14-Purview-Compliance-Validation/README.md) | Validates DLP, retention, insider-risk limits, and audit. | Tested Canada Financial Data DLP and credit-card notifications, verified DLP/retention policies and unified audit ingestion with Purview PowerShell. |

## PowerShell automation

Reusable Microsoft Graph and Exchange Online scripts are in [`scripts/`](scripts/README.md), including pilot-user creation, user offboarding, tenant security audit export, and Exchange security baseline checks. Scripts support `-WhatIf` where changes are made.

## Lab environment

| Item | Configuration |
|---|---|
| Company | AkinCloud |
| Tenant | `akincloud.onmicrosoft.com` |
| Subscription | Microsoft 365 E3 trial |
| Pilot users | 10 pilot users across IT, HR, and Marketing |
| Administration | Microsoft 365 admin center, Entra ID, Exchange, Teams, SharePoint, Defender, Purview, Power Automate, Graph PowerShell |

## Skills demonstrated

- Tenant branding, help-desk configuration, and targeted release
- Bulk user onboarding, profile administration, groups, and licence assignment
- Microsoft Graph PowerShell administration
- Microsoft 365 Apps deployment and Outlook mail-flow validation
- Exchange shared mailboxes, distribution lists, message trace, and Message Encryption
- Teams creation control and Viva Engage governance
- SharePoint permissions, versioning, and OneDrive sharing controls
- Defender Secure Score, preset protection, Safe Links, Safe Attachments, anti-phishing, and anti-malware
- Purview retention, audit, alerts, DLP, usage reporting, Power Automate, and Service Health monitoring

## Conclusion

This project shows how I would build and manage Microsoft 365 for a growing
organization. I started with the foundation every organization needs: user
accounts, licences, completed profiles, department groups, group owners, and
members. From there, I configured the tools employees use every day, including
Outlook, Teams, Viva Engage, SharePoint, and OneDrive, while controlling who can
access department information.

I then moved beyond basic setup into the responsibilities that keep a tenant
secure and manageable: PowerShell automation, Microsoft 365 Apps deployment,
mail-flow validation, Message Encryption, Defender email protection, retention,
DLP, alerts, usage reporting, monthly report automation, and Service Health
monitoring.

The result is a working Microsoft 365 lab that reflects the day-to-day work of a
Microsoft 365 administrator: onboarding users, assigning licences, managing
groups and teams, protecting company data, supporting collaboration, checking
security, and reporting on the health and use of the tenant. It also shows my
approach to administration — configure carefully, give users only the access they
need, test the result, and document the evidence.
