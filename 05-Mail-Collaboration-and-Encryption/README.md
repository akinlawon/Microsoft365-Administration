# Mail Collaboration and Encryption

[Project overview](../README.md)

## Objective

Provide shared department mail routes and protect internal email with Microsoft 365 Message Encryption.

## Work completed

- Created a shared mailbox and delegated access to both project users.
- Created a distribution list and added both project users.
- Sent test mail to the shared mailbox/distribution route.
- Reviewed message-trace delivery/expansion results.
- Created an Exchange transport rule for internal senders.
- Applied Message Encryption with the Encrypt template.
- Validated an encrypted internal email was delivered.

## Step-by-step evidence

### Create and delegate a shared mailbox

In Exchange admin center, I created the shared mailbox and granted both project users delegated access so either user can work from the shared address.

![Create and delegate a shared mailbox](screenshots/01-Shared-Mailbox-Delegation.png)

The delegation page shows both users assigned to the shared mailbox.

### Create a distribution list

I created the distribution list in Exchange admin center and added both project users as members.

![Create a distribution list](screenshots/02-Distribution-List-Members.png)

The distribution-list membership page shows both recipients.

### Test shared and distribution mail routes

I sent mail to the shared mailbox and distribution list, then used message trace to verify delivery and distribution expansion.

![Test shared and distribution mail routes](screenshots/03-Shared-Distribution-Delivery-Trace.png)

The trace shows the delivered/expanded results for the test message.

### Enable Message Encryption rule

In Exchange admin center mail-flow rules, I created the Email Encryption rule for senders inside the organization and applied Microsoft 365 Message Encryption using the Encrypt template.

![Enable Message Encryption rule](screenshots/04-Message-Encryption-Rule-Enabled.png)

The rules list shows the Email Encryption rule enabled.

### Validate encrypted internal email

I sent an internal test email and opened it in the recipient mailbox to confirm automatic encryption was applied.

![Validate encrypted internal email](screenshots/05-Encrypted-Email-Delivered.png)

The delivered message displays the “This message is encrypted” banner.

## Outcome

Exchange screenshots show delegation, distribution membership, delivery trace, enabled encryption rule, and encrypted-message banner.


[Back to project overview](../README.md)
