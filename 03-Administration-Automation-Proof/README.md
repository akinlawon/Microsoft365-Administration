# Administration Automation Proof

[Project overview](../README.md)

## Objective

Use Microsoft Graph PowerShell for repeatable Microsoft 365 administration and licence management.

## Work completed

- Installed/loaded the Microsoft Graph PowerShell module.
- Connected to Microsoft Graph with an administrator account.
- Created project users through PowerShell.
- Assigned licences through PowerShell and reviewed command output.

## Step-by-step evidence

### Connect to Microsoft Graph PowerShell

I loaded the Microsoft Graph PowerShell module and connected with the administrator account to perform repeatable tenant administration from the command line.

![Connect to Microsoft Graph PowerShell](screenshots/01-Graph-PowerShell-Connect-Redacted.png)

The redacted terminal output shows the Graph connection context without exposing tenant identifiers.

### Assign licences with PowerShell

I used PowerShell to assign licences to the project users and reviewed the returned user/licence output to confirm the commands completed.

![Assign licences with PowerShell](screenshots/03-PowerShell-Licence-Assignment-Redacted.png)

The redacted output shows the licence-assignment results; object IDs were removed before publishing.

### Create users with PowerShell

I created a password profile with forced password change at next sign-in, then used `New-MgUser` to create Bob Smith and Alice Jones with their display names, given names, surnames, user principal names, mail nicknames, enabled accounts, and password profile. After creating both users, I ran `Get-MgUser` and selected display name and user principal name to confirm the new accounts appeared in the tenant.

![Create users with PowerShell](screenshots/02-Create-Users-with-PowerShell.png)

The PowerShell output shows both users were created and then listed with the existing tenant users. Only the password value, object IDs, and personal account identifier are blacked out.

### Connect to Microsoft Graph with least-privilege scopes

I connected to Microsoft Graph using delegated access and requested only the scopes needed for identity, groups, licensing, roles, audit logs, policies, and authentication-method review. I then ran `Get-MgContext` to confirm the connected admin account and granted scopes.

![Connect to Microsoft Graph](screenshots/04-Connect-Microsoft-Graph-Least-Privilege.png)

The terminal confirms successful delegated connection. The client ID is blacked out before publishing.

### Check licence SKU usage

I ran `Get-MgSubscribedSku` to confirm the exact licence SKU names and available seats before assigning or removing licences.

![Licence SKU usage](screenshots/05-Licence-SKU-Usage.png)

The tenant shows `SPE_E3` with 17 consumed, 25 enabled, and 8 available. `FLOW_FREE` shows 1 consumed and 9999 available.

### Check five pilot users and licence status

I queried five pilot users from the CSV sample and checked display name, department, job title, account-enabled state, and assigned licence count.

![Five pilot users licence status](screenshots/06-Five-Pilot-Users-Licence-Status.png)

All five accounts are enabled and each has one assigned licence.

### Unassign Microsoft 365 E3 licence

I removed the `SPE_E3` licence from Henry Kim with `Set-MgUserLicense`, then verified the result. Licence detail returned no assigned licence, Henry's licence count became 0, and tenant E3 consumption dropped from 17 to 16 with 9 available.

![Unassign E3 licence](screenshots/07-Unassign-E3-Licence.png)

The user object ID is blacked out before publishing.

### Assign Microsoft 365 E3 licence back

I set Henry Kim's usage location to Canada (`CA`) and assigned `SPE_E3` back with `Set-MgUserLicense`. Licence detail then showed `SPE_E3`, confirming the assignment worked.

![Assign E3 licence](screenshots/08-Assign-E3-Licence.png)

Usage location matters because Microsoft 365 licences cannot be assigned correctly without it. The user object ID is blacked out before publishing.

## Outcome

Redacted terminal screenshots show the Graph connection and licence-assignment output.


[Back to project overview](../README.md)
