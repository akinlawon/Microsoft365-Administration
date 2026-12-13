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

The PowerShell output shows both users were created and then listed with the existing tenant users. Only the password value, object IDs, and student-number username are blacked out.

## Outcome

Redacted terminal screenshots show the Graph connection and licence-assignment output.


[Back to project overview](../README.md)
