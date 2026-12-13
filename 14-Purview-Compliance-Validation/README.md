# Purview Compliance Validation

[Project overview](../README.md)

## Objective

Validate Microsoft Purview controls for AkinCloud: data loss prevention,
sensitive financial data detection, user notifications, Insider Risk Management
licensing limits, retention labels, label publishing policies, and audit search.

## Work completed

- Reviewed the Canada Financial Data DLP policy and confirmed it is On.
- Tested DLP with credit-card content and received policy notifications.
- Checked Insider Risk Management and confirmed it requires trial/E5 licensing.
- Reviewed Internal Documents and Public Documents retention labels.
- Reviewed enabled retention label publishing policies.
- Ran Purview audit searches for file and compliance activity.

## Step-by-step evidence

### Review Canada Financial Data DLP policy

I opened Microsoft Purview > Data Loss Prevention > Policies and selected
**Canada Financial Data**. The policy detects Canadian financial information,
including bank account numbers and credit cards. It applies to Exchange email,
SharePoint sites, and OneDrive accounts, with low-volume and high-volume rules.
The policy mode is **On**.

![Canada Financial Data DLP policy](screenshots/01-Canada-Financial-Data-DLP-Policy.png)

This protects AkinCloud from users accidentally or intentionally sending
financial data outside the organization. I also noted the pay-as-you-go billing
warning for some DLP features, so licensing must be checked before enabling
advanced options.

### Test DLP notification with credit-card content

I tested DLP by sending/sharing content containing credit-card details. Outlook
returned notifications titled **Notification: CREDIT CARD DETAILS**. The opened
notification explains the message conflicts with organization policy because it
was sent to people outside the organization and contains sensitive information:
Credit Card Number.

![DLP credit-card notification](screenshots/02-DLP-Credit-Card-Notification.png)

This proves DLP detection and user notification are working. In production, I
would use only fake test data for validation, review DLP alerts, tune false
positives, and train users to use approved secure sharing instead of emailing
card details.

### Check Insider Risk Management licensing limitation

I opened Insider Risk Management to review insider-threat detection for data
leaks, theft, policy violations, and risky user activity. The portal presented a
trial page instead of full policy management.

![Insider Risk Management licensing](screenshots/03-Insider-Risk-Management-Licensing.png)

This confirms Insider Risk Management is not fully available with the current
Microsoft 365 E3 trial licensing. It requires the appropriate E5/compliance
licensing or trial. On E3, I would rely on DLP, audit logs, alerts, sign-in logs,
MFA, Conditional Access, and least-privilege access as compensating controls.

### Review retention labels

I opened Data Lifecycle Management > Retention labels and reviewed **Internal
Documents** and **Public Documents**. The Public Documents label retains labeled
items for 1 year from creation, then relabels them.

![Retention labels](screenshots/04-Retention-Labels.png)

Retention labels let me apply different lifecycle rules to specific documents
instead of treating every file the same. Public, internal, confidential, HR, and
financial records can each have different retention periods and actions.

### Review retention label policies

I opened Data Lifecycle Management > Policies > Label policies. **Public
Information** and **Internal Information Policy** are enabled publish policies.
The Internal Information Policy publishes the Internal Documents label to
Exchange mailboxes, SharePoint classic and communication sites, OneDrive
accounts, and Microsoft 365 Group mailboxes and sites.

![Retention label policies](screenshots/05-Retention-Label-Policies.png)

Publishing labels makes them available where users work. The policy status is
Enabled (Success), and preservation lock is off, so the policy can still be
changed during the lab phase.

### Run audit searches

I opened Purview Audit > Search and ran searches for SharePoint/file activity,
including document-library version-policy bulk update, file sync uploaded full,
file sync uploaded partial, file accessed, and compliance setting changed.

![Audit search](screenshots/06-Audit-Search.png)

The screenshot shows searches queued/in progress with 0 results at capture time.
That means audit search was submitted, but successful activity results still need
to be captured after the jobs finish. As an admin, I would wait for completion,
export results, and use them to investigate who accessed, changed, shared, or
deleted company data.

### Verify unified audit ingestion with PowerShell

I checked unified audit ingestion and searched SharePoint file operations for the last seven days.

![Unified audit PowerShell](screenshots/07-Unified-Audit-PowerShell.png)

`UnifiedAuditLogIngestionEnabled` is `True`. The SharePoint file-operation search returned no grouped results in that window, so a completed audit-result screenshot still needs a matching activity event.

### Verify DLP and retention policies with PowerShell

I connected to Microsoft Purview PowerShell and listed DLP and retention compliance policies.

![DLP and retention policies PowerShell](screenshots/08-DLP-Retention-Policies-PowerShell.png)

Canada Financial Data and Canada PHIPA DLP policies are enabled. Internal Information, Public Information, email/document retention, and 5-Year Retention policies are enabled.

## Outcome

Purview validation shows DLP is detecting Canadian financial/credit-card data
and notifying users, retention labels and publishing policies are enabled, and
audit searches can be submitted. Insider Risk Management remains a licensing
limitation on E3, and audit search results still need a completed-results
screenshot.

[Back to project overview](../README.md)
