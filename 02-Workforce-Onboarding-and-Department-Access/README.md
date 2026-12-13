# Workforce Onboarding and Department Access

[Project overview](../README.md)

## Objective

Onboard the AkinCloud pilot workforce, assign Microsoft 365 E3 licences, complete user profiles, and organize users into department groups.

## Work completed

- Prepared and bulk-imported 10 pilot users from CSV.
- Assigned Microsoft 365 E3 licences to imported users.
- Configured profile picture, job title, department, office, contact, and organization information.
- Created IT, HR, and Marketing Microsoft 365 groups.
- Added users to department groups and reviewed HR membership.

## Step-by-step evidence

### Bulk-import pilot users

I prepared a CSV containing the 10 AkinCloud pilot users, opened Users > Active users > Add multiple users, and uploaded the CSV through the bulk-import wizard.

![Bulk-import pilot users](screenshots/01-Bulk-Import-Users.png)

The wizard shows the CSV-based user-import process used to create the pilot workforce.

### Assign Microsoft 365 E3 licences

During onboarding, I selected Microsoft 365 E3 for the imported users so they received Exchange, Teams, SharePoint, OneDrive, Defender for Office 365 Plan 1, and related services.

![Assign Microsoft 365 E3 licences](screenshots/02-Microsoft-365-E3-Licences.png)

The licence-selection screen shows Microsoft 365 E3 being assigned to the imported users.

### Complete a user profile

I opened a pilot user profile and added an illustrated profile picture, then checked the display name and basic identity details.

![Complete a user profile](screenshots/03-User-Profile.png)

The profile shows the user photo and identity information in the admin center.

### Add contact and job information

I completed the user contact information, job title, department, office, and related directory fields so the account represents a real department employee in the lab.

![Add contact and job information](screenshots/04-User-Contact-Information.png)

The contact/job-information page shows the completed directory attributes.

### Add organization-specific information

In Microsoft Entra ID, I reviewed and completed job information such as company, department, office location, and manager-related organization details.

![Add organization-specific information](screenshots/05-User-Organization-Information.png)

The Entra job-information page shows the organization-specific attributes applied to the user.

### Create department groups

I created Microsoft 365 groups for IT, HR, and Marketing. These groups provide department membership, shared mail/files, Teams collaboration, and SharePoint access control.

![Create department groups](screenshots/06-Department-Groups.png)

The groups list shows the three department groups in the tenant.

### Add HR group members

I opened the HR group in Entra ID and added the HR pilot users as direct members, keeping sensitive HR access limited to the HR department.

![Add HR group members](screenshots/07-HR-Group-Members.png)

The HR membership page shows the assigned HR users.

## Outcome

Admin-center and Entra screenshots show the import, licence selection, representative completed profile, department groups, and HR members.


[Back to project overview](../README.md)
