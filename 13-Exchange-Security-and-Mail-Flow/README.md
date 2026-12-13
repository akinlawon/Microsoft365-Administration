# Exchange Security and Mail Flow

[Project overview](../README.md)

## Objective

Protect AkinCloud email from data loss through automatic forwarding, quarantine
spam and phishing messages, reduce mail from high-risk/sanctioned regions, trace
message delivery, and understand email spoofing and authentication.

## Work completed

- Reviewed the custom Mail forward alert policy and built-in forwarding alerts.
- Used message trace to confirm one delivered message and one failed message.
- Configured anti-spam actions to quarantine spam, phishing, and high-confidence
  phishing.
- Reviewed spam-filter properties including sensitive words, SPF hard fail,
  language filtering, and country filtering.
- Used MxToolbox email-header analysis to check SPF, DKIM, DMARC, relay delay,
  and possible spoofing indicators.

## Step-by-step evidence

### Monitor mail forwarding to prevent data loss

Automatic external forwarding is a data-loss risk. A compromised or malicious
user can create an inbox rule that silently forwards company email to a personal
or attacker-controlled mailbox. I reviewed alert policies for mail forwarding,
including the custom **Mail forward** policy, creation of forwarding/redirect
rules, and suspicious email forwarding activity.

![Mail forward alert policy](screenshots/01-Mail-Forward-Alert-Policy.png)

The custom Mail forward alert is Medium severity, and Microsoft also provides a
High-severity suspicious forwarding alert. As an admin, I would combine alerting
with an outbound anti-spam/mail-flow control that blocks automatic external
forwarding unless there is an approved business reason.

### Trace delivered and failed messages

I opened Exchange admin center > Mail flow > Message trace and searched test
messages. Message trace helps me answer user questions such as “Did my email
arrive?” and investigate delivery failures.

![Message trace delivered and failed](screenshots/02-Message-Trace-Delivered-and-Failed.png)

The results show one message **Delivered** and one **Failed**. Personal email
addresses are blacked out before publishing. From here, I would open the failed
message details to check the failure reason, recipient address, connector, and
whether a mail-flow or anti-spam policy blocked it.

### Quarantine spam and phishing

I created an inbound anti-spam policy and set message actions so dangerous mail
is held for review instead of reaching the inbox:

- Spam: quarantine message
- High-confidence spam: move to Junk Email
- Phishing: quarantine message
- High-confidence phishing: quarantine message with admin-only access

![Anti-spam quarantine actions](screenshots/03-Anti-Spam-Quarantine-Actions.png)

Quarantine protects users while still allowing an admin to review and release a
false positive. High-confidence phishing uses admin-only access because users
should not release those messages themselves.

### Filter by spam properties, language, and country

I reviewed advanced spam-filter properties. Sensitive words and SPF hard fail
were turned on. Language filtering was enabled for Arabic, and country filtering
was enabled for Iran.

![Anti-spam language and country filter](screenshots/04-Anti-Spam-Language-and-Country-Filter.png)

Country and language filtering can reduce unwanted mail from regions where the
organization does not do business, including sanctioned countries such as Iran
and Syria. I would use this carefully, document the business reason, and monitor
quarantine for false positives so legitimate customer or partner mail is not
blocked.

### Check SPF, DKIM, and DMARC with MxToolbox

I analyzed an email header with MxToolbox to check delivery and authentication.
The result showed SPF alignment passed, but SPF authentication, DKIM alignment,
DKIM authentication, and DMARC did not pass because no DMARC record was found.
Relay delay was 7 seconds.

![MxToolbox SPF DKIM DMARC check](screenshots/05-MxToolbox-SPF-DKIM-DMARC-Check.png)

This is how I identify possible spoofing and weak email authentication. Before
using a custom domain in production, I would publish correct SPF, enable DKIM
signing in Microsoft 365, add the DKIM CNAME records, publish a DMARC record,
monitor DMARC reports, and then move DMARC enforcement from monitoring to
quarantine/reject.

## My understanding of email spoofing

Email spoofing is when an attacker sends email pretending to be another person
or legitimate company. The goal is usually phishing, fraud, credential theft, or
business email compromise.

Two sender addresses matter:

- **RFC 5321 MAIL FROM** is the envelope sender used during SMTP delivery. This
  is the address receiving servers check for SPF.
- **RFC 5322 From** is the header sender shown to the user in Outlook or Gmail.

An attacker can try to make the visible RFC 5322 From address look legitimate
while the envelope sender or sending server is not authorized for that domain.
Modern email providers fight this with:

- **SPF:** checks whether the sending server is authorized for the envelope
  domain.
- **DKIM:** checks a cryptographic signature added by the sending domain.
- **DMARC:** checks whether SPF or DKIM aligns with the visible From domain and
  tells receivers what to do when authentication fails: monitor, quarantine, or
  reject.

That is why SPF alone is not enough. A message can pass one check but still fail
alignment with the domain the user sees. DKIM plus DMARC alignment is what helps
modern providers block or quarantine spoofed mail.

### Hunt forwarding inbox rules with PowerShell

I connected to Exchange Online PowerShell and searched every mailbox for inbox rules that forward, forward as attachment, or redirect mail.

![Forwarding inbox rules hunt](screenshots/06-Forwarding-Inbox-Rules-Hunt.png)

No forwarding inbox rules were returned, which is the expected clean result.

### Check automatic external forwarding controls

I checked the default remote domain and outbound spam filter policy.

![Auto-forwarding controls check](screenshots/07-Auto-Forwarding-Controls-Check.png)

Remote-domain auto-forwarding is disabled (`False`), but outbound spam policy `AutoForwardingMode` is still `Automatic`, so it should be changed to `Off` for a stricter baseline.

### Block automatic external forwarding

I changed the default outbound spam filter policy `AutoForwardingMode` from `Automatic` to `Off` and verified the new value.

![Auto-forwarding mode off](screenshots/08-Auto-Forwarding-Mode-Off.png)

Automatic external forwarding is now blocked at the outbound policy level, reducing data-loss risk from compromised accounts.

### Summarize message trace with PowerShell

I used `Get-MessageTraceV2` for the last seven days and grouped results by status without publishing message subjects or personal addresses.

![Message trace V2 summary](screenshots/09-Message-Trace-V2-Summary.png)

The trace summary shows 28 delivered, 2 failed, and 5 filtered as spam.

## Outcome

AkinCloud email security now includes forwarding alert review, message-trace
investigation, anti-spam quarantine actions, language/country filtering review,
and MxToolbox header analysis. The MxToolbox result also shows the next
production step clearly: fix SPF/DKIM authentication and publish DMARC for the
custom domain before relying on it for business email.

[Back to project overview](../README.md)
