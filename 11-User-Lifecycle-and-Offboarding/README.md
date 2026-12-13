# User Lifecycle and Offboarding

[Project overview](../README.md)

## Objective

Respond safely when suspicious activity is detected on a user account or when an
employee is terminated, while preserving business email and allowing the account
to be restored later if required.

## Work completed

- Revoked the user's active sign-in sessions.
- Reset the user's password.
- Blocked the user from signing in.
- With manager approval, converted the user's mailbox to a shared mailbox.
- Granted the team lead access to the shared mailbox.
- Enabled automatic replies for internal senders.
- Confirmed the Microsoft 365 E3 licence was unassigned during conversion.
- Deleted the user account.
- Restored the deleted user and confirmed the password was reset during restore.

## Incident and termination process

If suspicious activity is detected or a user is terminated, these are the steps
I will take:

1. **Revoke sessions** so existing signed-in sessions cannot continue.
2. **Reset the password** so the old password can no longer be used.
3. **Block sign-in** so no new sign-in can succeed.
4. **Get manager approval** before changing mailbox ownership/access.
5. **Convert the mailbox to a shared mailbox** so business email and calendar
   items remain available.
6. **Assign the team lead** to monitor and respond from the shared mailbox.
7. **Turn on automatic replies** so internal senders know the mailbox is being
   handled by the team.
8. **Remove/unassign the licence** to release it for another employee.
9. **Delete the user** after access and mailbox handling are complete.
10. **Restore the user later if needed**, then reassign a new licence and review
    groups, roles, MFA, and mailbox access before allowing sign-in again.

## Step-by-step evidence

### Revoke sign-in sessions

I opened Daniel Ivanov in Microsoft Entra ID and selected **Revoke sessions**.
This is the first containment step when an account may be compromised or the
user must be removed immediately.

![Revoke sign-in sessions](screenshots/01-Revoke-Sign-In-Sessions.png)

The notification confirms sign-in sessions were successfully revoked for Daniel
Ivanov. The object ID is blacked out before publishing.

### Reset the password

I reset Daniel's password from the Microsoft 365 admin center so the previous
password could no longer be used.

![Reset password](screenshots/02-Reset-Password.png)

The admin center confirms the password was successfully reset. The password
value remains hidden.

### Block sign-in

I blocked Daniel from signing in. Blocking prevents new sign-ins and signs the
user out of Microsoft services within 60 minutes, without deleting the account
or stopping mail delivery.

![Block sign-in](screenshots/03-Block-Sign-In.png)

The confirmation shows Daniel Ivanov is blocked from signing in.

### Convert the mailbox to a shared mailbox

With manager approval, I started converting Daniel's mailbox to a shared mailbox.
This preserves existing email and calendar items for the team instead of losing
business communication when the employee leaves.

![Convert to shared mailbox](screenshots/04-Convert-to-Shared-Mailbox.png)

The conversion screen explains that shared-mailbox members can access the mailbox
through Outlook without signing in as Daniel.

### Confirm conversion, team-lead access, and licence removal

I completed the conversion and granted Evelyn Taylor, the Marketing team lead,
access to the shared mailbox. I also enabled automatic replies for internal
senders and confirmed the Microsoft 365 E3 licence was unassigned.

![Mailbox converted and licence unassigned](screenshots/05-Mailbox-Converted-Licence-Unassigned.png)

The result confirms three things: licences were unassigned, the mailbox was
converted with access granted to Evelyn Taylor, and automatic replies were turned
on for internal senders.

### Delete the user

After sessions were revoked, password reset, sign-in blocked, and mailbox access
transferred, I deleted Daniel's user account.

![Delete user](screenshots/06-Delete-User.png)

The confirmation shows Daniel Ivanov was deleted and can be restored from the
deleted-users list for up to 30 days. The personal account identifier row is blacked
out before publishing.

### Restore the user

I restored Daniel from Deleted users to prove the account can be recovered if the
termination was reversed, the deletion was accidental, or access is needed again.

![Restore user](screenshots/07-Restore-User.png)

The confirmation shows Daniel Ivanov was restored and the password was reset.
The restored password and deleted-username identifier are blacked out. After
restore, I would reassign a new licence, review groups and roles, confirm MFA
registration, and only then unblock sign-in.

## Outcome

This process protects the tenant immediately, preserves business email through a
shared mailbox, gives the team lead continuity, releases the licence, and still
allows the user to be restored later. It is the process I would follow for a
compromised account, urgent termination, or planned employee offboarding.

[Back to project overview](../README.md)
