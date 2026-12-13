# Content Collaboration and Sharing Controls

[Project overview](../README.md)

## Objective

Provide secure department content spaces, protect sensitive HR documents, control versions, and restrict OneDrive sharing.

## Work completed

- Reviewed SharePoint active sites for department collaboration.
- Configured unique permissions on the HR confidential library.
- Configured unique permissions on the IT document library.
- Enabled HR library versioning/content-approval settings.
- Created/reviewed a document-library site and its members.
- Restricted OneDrive external sharing to people in the organization.

## Step-by-step evidence

### Review department SharePoint sites

After creating department groups, I opened SharePoint admin center active sites to confirm the IT, HR, and Marketing collaboration sites existed.

![Review department SharePoint sites](screenshots/01-SharePoint-Active-Sites.png)

The active-sites list shows department and other tenant sites.

### Restrict the HR confidential library

I created/reviewed the HR confidential document library, broke broad access, and granted HR members Edit with HR owners retaining Full Control. Other departments were not granted access.

![Restrict the HR confidential library](screenshots/02-HR-Confidential-Library-Permissions.png)

The unique-permissions page shows HR-only access to the confidential library.

### Configure IT library permissions

I reviewed the IT document library permissions and applied unique department access so IT members can edit while unrelated departments do not receive access.

![Configure IT library permissions](screenshots/03-IT-Library-Permissions.png)

The IT library permissions page shows the department access model.

### Enable HR versioning and approval controls

In HR library versioning settings, I enabled major versions, set the version limit, required content approval, and restricted draft visibility to approvers and the author.

![Enable HR versioning and approval controls](screenshots/04-HR-Library-Versioning.png)

The versioning settings page shows the HR document-control configuration.

### Verify SharePoint site inventory

I reviewed the SharePoint active-sites inventory again to confirm the document-library/site structure available to project users.

![Verify SharePoint site inventory](screenshots/05-SharePoint-Sites-Baseline.png)

The active-sites page shows the tenant site baseline.

### Add users to the document-library site

I opened the document-library site membership and added both project users so they could access and collaborate on site content.

![Add users to the document-library site](screenshots/06-Document-Library-Site-Members.png)

The site-members page shows both project users assigned.

### Restrict OneDrive external sharing

In SharePoint admin center sharing policies, I moved OneDrive sharing toward organization-only access to reduce accidental external disclosure.

![Restrict OneDrive external sharing](screenshots/07-OneDrive-Sharing-Restricted.png)

The sharing-policy screen shows the restricted OneDrive setting.

### Confirm organization-only OneDrive sharing

I verified the OneDrive sharing policy allows sharing only with people in the organization.

![Confirm organization-only OneDrive sharing](screenshots/08-OneDrive-Organization-Only.png)

The policy screen shows the organization-only sharing restriction.

## Outcome

SharePoint screenshots show active sites, unique HR/IT permissions, versioning settings, site membership, and organization-only sharing.


[Back to project overview](../README.md)
