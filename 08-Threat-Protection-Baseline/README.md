# Threat Protection Baseline

[Project overview](../README.md)

## Objective

Establish a Microsoft Defender email-security baseline and review tenant security posture.

## Work completed

- Reviewed Microsoft Secure Score.
- Enabled/reviewed Standard preset protection.
- Verified Safe Links is On.
- Verified Safe Attachments is On.
- Created/reviewed an anti-phishing policy.
- Reviewed default anti-malware settings.

## Step-by-step evidence

### Review Secure Score

I opened Microsoft Defender Secure Score to review AkinCloud security posture, current score, and improvement actions.

![Review Secure Score](screenshots/01-Secure-Score.png)

The Secure Score dashboard shows the tenant score and security recommendations.

### Enable Standard preset protection

In Defender preset security policies, I reviewed and confirmed Standard protection for the organization/domain so baseline email protections apply consistently.

![Enable Standard preset protection](screenshots/02-Standard-Protection-Review.png)

The review screen shows Standard protection ready/confirmed for the selected recipients.

### Verify Safe Links

I opened the Safe Links policy list and confirmed the Standard preset/built-in protection status is On for users.

![Verify Safe Links](screenshots/03-Safe-Links-On.png)

The Safe Links page shows protection enabled.

### Verify Safe Attachments

I opened Safe Attachments policies and confirmed the Standard preset is On, providing attachment detonation/protection for email.

![Verify Safe Attachments](screenshots/04-Safe-Attachments-On.png)

The Safe Attachments page shows protection enabled.

### Create anti-phishing protection

I created/reviewed the anti-phishing policy for the organization to protect users and executives from impersonation and phishing attempts.

![Create anti-phishing protection](screenshots/05-Anti-Phishing-Policy-On.png)

The anti-phishing policy list shows the policy On.

### Review anti-malware settings

I opened the default anti-malware policy and reviewed attachment filtering, notifications, and malware-protection settings.

![Review anti-malware settings](screenshots/06-Anti-Malware-Settings.png)

The anti-malware policy page shows the configured default settings.

### Verify Defender policies with PowerShell

I verified anti-phishing, Safe Links, and Safe Attachments policies through Exchange Online PowerShell.

![Defender policies PowerShell](screenshots/07-Defender-Policies-PowerShell.png)

Anti-phishing policies are enabled and honor DMARC. The Standard preset anti-phishing policy has targeted-user protection enabled. Safe Attachments policies are enabled with Block action. Safe Links built-in and Standard preset policies are present.

## Outcome

Defender screenshots show Secure Score, Standard protection review, Safe Links On, Safe Attachments On, anti-phishing On, and anti-malware settings.


[Back to project overview](../README.md)
