# Intune Device Management

[Project overview](../README.md)

## Objective

Review Microsoft Intune app management and endpoint-security options for
AkinCloud devices, including Windows and Android app deployment, app protection,
app categories, security baselines, disk encryption, and antivirus profiles.

## Work completed

- Reviewed Windows app deployment types in Intune.
- Reviewed Android app deployment categories.
- Checked app protection policies and confirmed none were configured yet.
- Reviewed built-in app categories for organizing Company Portal apps.
- Reviewed available endpoint-security baselines.
- Reviewed Windows disk-encryption profile options, including BitLocker.
- Reviewed Windows antivirus profile options and endpoint health summary.

## Step-by-step evidence

### Review Windows app deployment options

I opened Microsoft Intune admin center > Apps > All Apps > Create and selected
Windows as the platform. I reviewed the available app types: Microsoft Store app,
Microsoft Edge, Microsoft 365 Apps, Windows web link, web link, line-of-business
app, and Windows app (Win32).

![Windows app deployment options](screenshots/01-Windows-App-Deployment-Options.png)

This shows the deployment choices I would use depending on the application. For
standard company software, I would prefer Microsoft Store or Microsoft 365 Apps;
for custom internal software, I would package it as Win32 or line-of-business.

### Review Android app deployment options

I changed the platform to Android and reviewed the available categories: Store
app, line-of-business app, web link, referenced app, and built-in app.

![Android app deployment options](screenshots/02-Android-App-Deployment-Options.png)

This confirms Intune can manage app deployment across platforms, not only
Windows devices.

### Check app protection policies

I opened Apps > Protection and selected Create to review app protection policy
options for iOS/iPadOS, Android, Windows, and Windows Information Protection.

![App protection policies](screenshots/03-App-Protection-Policies.png)

The page shows no app protection policies yet. This is an important next step
because app protection policies control company data inside apps, such as
requiring a PIN, encrypting app data, and restricting copy/paste to personal apps.

### Review app categories

I opened Apps > App categories and reviewed the built-in categories, including
Business, Collaboration & Social, Computer management, Data management,
Development & Design, Productivity, and Photos & Media.

![App categories](screenshots/04-App-Categories.png)

Categories help employees find approved apps in Company Portal and keep app
deployment organized by purpose.

### Review endpoint-security baselines

I opened Endpoint security > Security baselines and reviewed Microsoft-recommended
baselines for Windows, Microsoft Edge, Microsoft 365 Apps, Defender for Endpoint,
Windows 365, and other platforms.

![Endpoint security baselines](screenshots/05-Endpoint-Security-Baselines.png)

Security baselines give me a tested starting point instead of configuring every
security setting manually. I would assign a baseline to a pilot device group
first, review conflicts and user impact, then expand it to all devices.

### Review disk-encryption profile options

I opened Endpoint security > Disk encryption > Create Policy, selected Windows,
and reviewed the available profiles: BitLocker and Personal Data Encryption.

![Disk encryption profile options](screenshots/06-Disk-Encryption-Profile-Options.png)

No disk-encryption policy exists yet. For AkinCloud Windows devices, BitLocker
is the profile I would create and assign so company data remains protected if a
laptop is lost or stolen.

### Review antivirus profile options

I opened Endpoint security > Antivirus and checked the summary. The dashboard
shows no unhealthy endpoints and no devices with active malware. I then opened
Create Policy for Windows and reviewed Defender update controls, Microsoft
Defender Antivirus exclusions, Microsoft Defender Antivirus, and Windows
Security Experience profiles.

![Antivirus profile options](screenshots/07-Antivirus-Profile-Options.png)

No antivirus policy exists yet. The next step is to create a Microsoft Defender
Antivirus profile, assign it to a pilot group, and confirm enrolled devices
report healthy.

### Verify Intune state with Microsoft Graph

I connected to Microsoft Graph with Intune read scopes and checked managed devices, compliance policies, and device configuration profiles.

![Intune Graph verification](screenshots/08-Intune-Graph-Verification-Empty.png)

No managed devices, compliance policies, or configuration profiles were returned yet. The next step is Windows VM enrollment with compliance and endpoint-security profiles. The client ID is blacked out before publishing.

### Configure automatic MDM enrollment

I set MDM user scope to All and Windows Information Protection user scope to None so Windows devices can automatically enroll in Intune when a work account is added.

![MDM automatic enrollment scope](screenshots/09-MDM-Automatic-Enrollment-Scope.png)

MDM discovery, terms, and compliance URLs are present.

### Create Windows compliance policy

I created `AkinCloud Windows Compliance` for Windows 10 and later and assigned it to all users. The policy requires BitLocker, Secure Boot, code integrity, firewall, antivirus, antispyware, real-time protection, and password controls.

![Windows compliance policy created](screenshots/10-Windows-Compliance-Policy-Created.png)

The policy exists with zero devices reporting yet, pending VM enrollment.

### Enroll Windows VM and review compliance

I enrolled the Windows VM through Company Portal as Evelyn Taylor. Intune evaluated the device against the AkinCloud compliance policy.

![Company Portal noncompliant VM](screenshots/11-Company-Portal-Noncompliant-VM.png)

The device is enrolled but noncompliant: password complexity, firewall, device encryption, and Secure Boot need remediation before it can access company resources.

### Confirm device in Intune admin center

I confirmed the VM appears in Intune Windows devices, managed by Intune, corporate ownership, primary user Evelyn Taylor, with a recent check-in.

![Intune Windows device enrolled](screenshots/12-Intune-Windows-Device-Enrolled.png)

Compliance is currently Noncompliant until password, firewall, encryption, and Secure Boot are remediated.

## Outcome

I reviewed the main Intune areas needed to manage AkinCloud devices: app
deployment, app protection, app categories, security baselines, disk encryption,
and antivirus. The screenshots also show the current gaps clearly: no app
protection, disk-encryption, or antivirus policies have been created yet, and no
enrolled-device compliance result is shown.

The next Intune work is to enroll a Windows 11 test device, create compliance
and configuration policies, deploy a test app, create BitLocker and Defender
Antivirus profiles, assign them to a pilot group, and capture the device
compliance result.

[Back to project overview](../README.md)
