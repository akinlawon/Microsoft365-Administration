# Governance Monitoring and Reporting

[Project overview](../README.md)

## Objective

Govern retained data, monitor suspicious activity, report usage, automate monthly reporting, and track Microsoft 365 service health.

## Work completed

- Created a five-year retention policy.
- Verified unified audit ingestion is enabled.
- Attempted SharePoint audit searches and documented service errors.
- Created a deleted-file alert policy.
- Created DLP policies for sensitive health/financial information.
- Generated usage overview, email activity, and SharePoint site-usage reports.
- Built a Power Automate monthly report notification flow.
- Validated the monthly report email was received.
- Configured/reviewed Service Health email notifications and dashboard status.

## Step-by-step evidence

### Create five-year retention policy

In Microsoft Purview, I created the five-year retention policy for organizational content and reviewed its locations and retention action.

![Create five-year retention policy](screenshots/01-Five-Year-Retention-Policy.png)

The policy details show the five-year retention configuration; distribution/end action still needs confirmation.

### Verify audit logging and test audit search

I used PowerShell to verify unified audit ingestion is enabled, then attempted SharePoint activity searches. The search service returned BadRequest errors, which I documented instead of claiming results.

![Verify audit logging and test audit search](screenshots/02-Audit-Enabled-Search-Error.png)

The terminal shows audit ingestion True and the audit-search error evidence.

### Create deleted-file alert

I created a single-event alert policy for deleted-file activity and set administrator notification, after learning threshold alerts require E5/add-on licensing.

![Create deleted-file alert](screenshots/03-Deleted-File-Alert-On.png)

The alert-policy list shows the deleted-file alert On.

### Create DLP policies

In Microsoft Purview DLP, I created policies to detect sensitive health and financial information and notify the administrator when matching content is shared.

![Create DLP policies](screenshots/04-DLP-Policies-On.png)

The DLP policy list shows the health/financial policies On.

### Generate usage overview report

I opened Microsoft 365 admin center usage reports and reviewed active users across Microsoft 365 services.

![Generate usage overview report](screenshots/05-Usage-Overview.png)

The usage overview shows active-user activity for the reporting period.

### Generate email activity report

I opened the email activity report and reviewed sent, received, read, and meeting-related email activity.

![Generate email activity report](screenshots/06-Email-Activity-Report.png)

The report shows per-user email activity metrics.

### Generate SharePoint site-usage report

I opened SharePoint site usage and reviewed site activity, files, storage, and page-view trends.

![Generate SharePoint site-usage report](screenshots/07-SharePoint-Site-Usage.png)

The report shows SharePoint site-usage metrics.

### Schedule monthly report notifications

I built a Power Automate recurrence flow that emails IT administrators and department heads a monthly Microsoft 365 usage-report notification/link.

![Schedule monthly report notifications](screenshots/08-Monthly-Report-Flow.png)

The flow designer shows the monthly recurrence and email action.

### Validate monthly report email

I ran/tested the Power Automate flow and confirmed the monthly report email arrived in a department head mailbox.

![Validate monthly report email](screenshots/09-Monthly-Report-Email.png)

The delivered email proves the scheduled notification process works; it also shows the encryption banner.

### Configure Service Health notifications

I opened Service Health preferences and configured email notifications for the administrator and IT manager for core Microsoft 365 services.

![Configure Service Health notifications](screenshots/10-Service-Health-Notifications.png)

The preferences screen shows the notification recipients/services.

### Monitor Service Health dashboard

I reviewed the Service Health dashboard, checked advisories/degradations, and assessed whether listed issues affected the AkinCloud E3 tenant.

![Monitor Service Health dashboard](screenshots/11-Service-Health-Dashboard.png)

The dashboard shows current service status and advisories.

## Outcome

Purview, Defender, admin-center, Power Automate, Outlook, and Service Health screenshots evidence each control/report.


[Back to project overview](../README.md)
