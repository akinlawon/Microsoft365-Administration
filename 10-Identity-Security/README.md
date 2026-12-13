# Identity Security

[Project overview](../README.md)

## Objective

Protect AkinCloud user identities with multifactor authentication, Conditional
Access, least-privilege role review, and sign-in monitoring.

## Work completed

- Reviewed per-user multifactor authentication settings in Microsoft Entra ID.
- Reviewed the Conditional Access policy requiring multifactor authentication
  for all users in report-only mode.
- Checked a user's assigned role and group memberships in the Microsoft 365
  admin center.
- Reviewed interactive sign-in logs for successful, interrupted, and failed
  sign-ins.

## Step-by-step evidence

### Review per-user MFA settings

I opened Microsoft Entra admin center > Multifactor authentication and reviewed
the per-user MFA status for AkinCloud users. I selected a pilot user and opened
User MFA settings to review options such as requiring contact methods again,
deleting app passwords, and restoring MFA on remembered devices.

![Per-user MFA settings](screenshots/01-Per-User-MFA-Settings.png)

The screenshot shows the per-user MFA list and user MFA settings panel. Most
pilot users still show per-user MFA as disabled, which is why Conditional Access
is the better way to enforce MFA consistently across the tenant.

### Review Conditional Access MFA policy in report-only mode

I opened Conditional Access > Policies and reviewed the policy named “Require
multifactor authentication for all users.” The policy applies to all users and
all resources, excludes two users and one role, and requires multifactor
authentication for access.

![Conditional Access MFA report-only](screenshots/02-Conditional-Access-MFA-Report-Only.png)

The policy state is **Report-only**, so it is evaluated but not enforced yet.
That is the safe way to test impact before turning it on and risking locking
users or administrators out of the tenant.

### Review user role and group memberships

I opened a user account in the Microsoft 365 admin center and reviewed the
account details, groups, roles, manager field, and available admin actions such
as reset password, block sign-in, delete user, and sign out of all sessions.

![User role and groups](screenshots/03-User-Role-and-Groups.png)

The screenshot shows the user is in multiple groups and has the User Administrator
role. As an admin, I need to review roles like this carefully and remove
administrative access when it is not required for the user's job.

### Review sign-in logs

I opened Evelyn Taylor's sign-in logs in Microsoft Entra ID and reviewed the last
24 hours of interactive sign-ins. I checked the application, status, sign-in
error code, and location for Outlook Web, Microsoft 365 Security, and Teams Web
sign-ins.

![Sign-in logs](screenshots/04-Sign-In-Logs.png)

The logs show successful sign-ins, interrupted sign-ins, and failures. This helps
me troubleshoot user access problems and spot unusual sign-in behaviour. Request
IDs and IP addresses are blacked out before publishing.

### Audit directory role assignments with PowerShell

I used Microsoft Graph PowerShell to list directory role assignments and identify privileged accounts.

![Directory role assignments audit](screenshots/05-Directory-Role-Assignments-Audit.png)

The audit shows two Global Administrators, a User Administrator assignment to review, Exchange Administrator, and Helpdesk Administrator assignments. A personal account identifier is blacked out before publishing. Least-privilege review should confirm every privileged assignment is still required.

### Check Conditional Access policy state with PowerShell

I listed Conditional Access policies through Microsoft Graph PowerShell.

![Conditional Access policy state](screenshots/06-Conditional-Access-Policy-State.png)

The MFA policy state is `enabledForReportingButNotEnforced`, confirming it is still in report-only mode and not yet enforcing MFA.

### Check registered MFA methods

I checked Evelyn Taylor's registered authentication methods through Microsoft Graph PowerShell.

![Evelyn MFA methods](screenshots/07-Evelyn-MFA-Methods.png)

Evelyn has password and Microsoft Authenticator methods registered, so she is ready for Conditional Access MFA enforcement testing.

### Review recent sign-in logs with PowerShell

I pulled the last 10 Entra sign-in logs through Microsoft Graph PowerShell, excluding IP addresses from the published output.

![Sign-in logs PowerShell](screenshots/08-Sign-In-Logs-PowerShell.png)

The logs show successful admin and Evelyn Taylor sign-ins, plus failed credential attempts with error `50126` and a keep-me-signed-in interrupt with error `50140`.

## Outcome

AkinCloud identity security now includes MFA review, a Conditional Access MFA
policy evaluated in report-only mode, user role/group review, and sign-in log
monitoring. The next safe step is to review report-only impact, confirm emergency
admin access, register users for MFA, and only then enforce the policy.

[Back to project overview](../README.md)
