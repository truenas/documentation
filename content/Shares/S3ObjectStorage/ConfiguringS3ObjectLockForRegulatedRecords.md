---
title: "Configuring S3 Object Lock for Regulated Records"
description: "Provides a checklist of the system and bucket settings that TrueNAS Object Storage requires to keep regulated records unaltered with S3 object lock."
weight: 30
tags:
- s3
- object storage
- object lock
- shares
doctype: tutorial
---

Some regulations require organizations to keep records unaltered for a set period.
*Object lock* is an S3 protocol feature that prevents an object version from being overwritten or deleted until its retention period ends.
This article lists the system and bucket settings that a regulated records configuration requires.
Every item is required.

For the general procedure to add an object-locked bucket for a backup application, see [Setting Up an Immutable Backup Target]({{< ref "ConfiguringS3ObjectStorage#setting-up-an-immutable-backup-target" >}}).

## What Object Lock Controls

TrueNAS enforces object lock on every S3 request, including requests from the bucket owner.
The S3 protocol has no superuser.
The bucket owner is the most privileged S3 user, and administrators who use S3 are ordinary S3 users.

TrueNAS does not delete an object version when its retention period ends.
The version becomes deletable, and a user with permission must delete it.
TrueNAS does not implement S3 lifecycle rules, so no rule removes versions automatically.

{{< hint type=important >}}
Object lock controls requests that arrive through the S3 protocol.
Middleware, root, and ZFS administration, and other file protocols, act outside these controls.
Restrict access to them as described in [Restricting Administration](#restricting-administration).
{{< /hint >}}

## Required Settings

The system requires these settings:

* Use a TrueNAS Enterprise system with S3 versioning and S3 audit licenses.
* Use a mirror, RAIDZ, or dRAID pool with a scrub task and alerts sent off the system.
* Keep checksums on, and do not disable synchronous writes on the datasets.
* Synchronize the system clock with three or more Network Time Security (NTS) servers.
* Forward audit records over Transport Layer Security (TLS), or export them on a schedule.
* Use TLS on every network address of the S3 service.
* Set the S3 service log level to **Notice** or a more verbose level.
* Restrict the administrator roles, and require two-factor authentication (2FA) for each administrator.
* Keep a second copy of the data on a separately administered system with a replication task.

The bucket requires these settings:

* Enable object lock when you create the bucket.
* Use compliance mode, either as a default rule or as set by the application.
* Audit all actions, and refuse requests instead of dropping records when the audit log is full.
* Use an owner account that is not used day to day, and keep it available to release legal holds.
* Give only the application account read and write access.
* Use one access key for each application, and clear **Manage Buckets** on every access key, including the access key of the owner.
* Do not share the bucket dataset.

## Preparing the System

Complete these tasks before you add the bucket.

### Confirming the License

Use a TrueNAS Enterprise system with licenses that include S3 versioning and S3 audit.
Object lock requires versioning, and the audit settings require the audit license.
On a system without these licenses, the **Object Lock** and **Auditing** sections show a **Premium** tag.
See [Licensed S3 Features]({{< ref "/Shares/S3ObjectStorage/_index.md#licensed-s3-features" >}}).

### Configuring Storage

Create the pool with a mirror, RAIDZ, or dRAID data layout.
See [Creating Pools]({{< ref "/Storage/Pools/CreatingPools.md" >}}).

Keep the scrub task for the pool.
TrueNAS creates a scrub task for each pool that checks every Sunday at 12:00 AM.
The task starts a scrub when at least 35 days (**Threshold Days**) have passed since the last scrub.
See [Scheduling Scrub Tasks]({{< ref "/Storage/Pools/ManagePools.md#scheduling-scrub-tasks" >}}).

{{< trueimage src="/images/SCALE/Shares/StorageHealthScrub.png" alt="Storage Health Card with Scheduled Scrub" id="Storage Health Card with Scheduled Scrub" >}}

{{< trueimage src="/images/SCALE/Shares/ScrubConfigure.png" alt="Configure Scheduled Scrub Screen" id="Configure Scheduled Scrub Screen" >}}

Add an alert service so TrueNAS sends alerts off the system.
See [Alert Settings Screens]({{< ref "/TopToolbar/Alerts/AlertSettingsScreen.md" >}}).

On the datasets that hold buckets, do not turn checksums off, and do not set **Sync** to **Disabled**.
Use **Standard** or **Always**.
See [Datasets Screens]({{< ref "/Datasets/DatasetsScreens.md" >}}).

{{< trueimage src="/images/SCALE/Shares/DatasetSyncChecksum.png" alt="Edit Dataset Screen with Sync and Checksum" id="Edit Dataset Screen with Sync and Checksum" >}}

### Synchronizing the System Clock

Retention periods depend on the system clock.
A clock that moves forward ends unexpired retention early, and a clock that moves back extends it.
The S3 service also checks that the clock is synchronized when it starts.
Network Time Security (NTS) authenticates the time servers that adjust the clock.

1. Go to **System > Advanced Settings**, and then find the **NTP Servers** card.

2. Click **Add**, enter the server in **Address**, select **NTS**, and then click **Save**.
   Repeat for each server.
   Add three or more NTS servers.

   Each NTS server must support NTS key establishment on TCP port 4460.
   The TLS certificate of the server must be trusted and must match the **Address**.

   {{< trueimage src="/images/SCALE/Shares/NTPAddNTS.png" alt="Add NTP Server Screen with NTS" id="Add NTP Server Screen with NTS" >}}

3. On the **System Security** card, click **Settings**, select **Require NTS**, and then click **Save**.
   The system adjusts the clock only with NTS servers.
   If no NTS server is reachable, the system does not adjust the clock.

   **Require NTS** needs at least one configured NTS server.
   While it is selected, the system does not save a server without NTS and does not delete the last NTS server.

   {{< trueimage src="/images/SCALE/Shares/SystemSecurityRequireNTS.png" alt="System Security Screen with Require NTS" id="System Security Screen with Require NTS" >}}

See [Adding NTP Servers]({{< ref "/SystemSettings/Advanced/AdvancedSettings.md#adding-ntp-servers" >}}).

### Forwarding Audit Records

Forward the audit records to a system outside the TrueNAS system.
The system keeps audit records for 7 days by default and then removes them, so forward the records before they expire.

{{< trueimage src="/images/SCALE/Shares/AuditRetention.png" alt="Audit Card with Retention" id="Audit Card with Retention" >}}

Add a syslog server that uses TLS and includes the audit logs.
The **TLS Certificate** list shows the default **truenas_default** certificate and any certificate you import.
See [Managing Certificates]({{< ref "/Credentials/Certificates/ManagingCertificates.md" >}}).

The screen accepts up to two syslog servers.

1. Go to **System > Advanced Settings**, find the **Syslog** card, and then click **Configure**.

2. Add a syslog server, and enter the address of the remote syslog server in **Host**.

3. Select **TLS** in **Transport**, and then select the certificate in **TLS Certificate**.

4. Select **Include Audit Logs**.

5. Click **Save**.

{{< trueimage src="/images/SCALE/Shares/SyslogTLSAudit.png" alt="Syslog Screen with TLS and Include Audit Logs" id="Syslog Screen with TLS and Include Audit Logs" >}}

See [Managing System Logging]({{< ref "/SystemSettings/Advanced/ManageSysLogs.md" >}}).

As an alternative to forwarding, export the audit records on a schedule.
See [Using Audit Logs]({{< ref "/SystemSettings/Audit/Auditing.md" >}}).

### Configuring the S3 Service

The S3 service listens on every IP address on port 9000 without TLS until you add listen addresses.
Add a listen address with TLS for each IP address the service uses.

1. Go to **Shares**, click the <span class="material-icons">more_vert</span> icon on the **Object Storage (S3) Buckets** card, and then select **Config Service**.

2. Click **Add** next to **Listen Addresses**, select the IP address in **Address**, and enter the **Port**.
   Select **TLS**.
   Repeat for each IP address.

   {{< trueimage src="/images/SCALE/Shares/S3ListensTLS.png" alt="S3 Service Screen with a TLS Listen Address" id="S3 Service Screen with a TLS Listen Address" >}}

3. Select the certificate in **Certificate**.

4. Select **Notice**, **Info**, or **Debug** in **Log Level**.
   **Notice** is the default.

5. Click **Save**.

See [S3 Service Screen]({{< ref "/SystemSettings/Services/S3ServiceScreen.md" >}}).

### Restricting Administration

Administrators who work below the S3 protocol act outside object lock.
Restrict these accounts and keep a second copy of the data:

* Limit the number of accounts with the full administrator role.
  Deleting a bucket dataset requires the full administrator role, because the **Sharing Administrator** role does not include dataset delete rights.
* Require 2FA for each administrator account.
* Keep a second copy of the data on a separately administered system, as described in [Keeping a Second Copy](#keeping-a-second-copy).

See [Using Administrator Logins]({{< ref "/Credentials/AdminRoles.md" >}}), [Managing Privileges]({{< ref "/Credentials/Privileges/ManagePrivileges.md" >}}), and [Managing Global 2FA]({{< ref "/SystemSettings/Advanced/ManageGlobal2FA.md" >}}).

### Keeping a Second Copy

Replicate each bucket dataset to a TrueNAS system that a different group administers.
Use a replication task, because TrueNAS does not implement S3 bucket replication.

The second copy keeps the objects, versions, delete markers, retention dates, legal holds, immutable flags, and the object lock marker of the bucket.
The copy is read-only and does not serve S3 requests until you promote it.

TrueNAS does not replicate these items:

* Access keys and global grants. Create them again on the second system.
* The audit records and the S3 service log. Forward or export them as described in [Forwarding Audit Records](#forwarding-audit-records).

See [Remote Replication]({{< ref "/DataProtection/Replication/RemoteReplication.md" >}}).
To promote the second copy after a loss of the primary system, see [Recovering a Bucket]({{< ref "ConfiguringS3ObjectStorage#recovering-a-bucket" >}}).

## Configuring the Bucket

Object lock cannot be turned off after you enable it, and versioning cannot return to **Off**.
Review the settings before you save the bucket.

### Creating the Bucket

1. Go to **Shares**, and then click **Add** on the **Object Storage (S3) Buckets** card.

2. Enter a **Name**, and then select the **Parent Dataset**.

3. Select an account that is not used day to day in **Owner**.
   Click **Add New** to create a dedicated account.

   The owner has full access to the bucket regardless of the grants.
   Give the application access with a grant instead.
   Only the owner can release a legal hold, so keep the owner account available to the people who manage legal holds.

4. Select **Enable Object Lock**.
   **Versioning** changes to **Enabled** and **Default Retention Mode** shows.

   {{< trueimage src="/images/SCALE/Shares/BucketObjectLock.png" alt="Add S3 Bucket Screen with Object Lock" id="Add S3 Bucket Screen with Object Lock" >}}

5. Select the **Default Retention Mode**:

   * To have TrueNAS apply compliance retention to every new object, select **Compliance**, and then enter the number of days in **Default Retention Days**.
   * If the application sets compliance retention on each object, keep **No default rule**. Backup applications such as Veeam Backup & Replication set retention on each object they write.

   A change to the default rule affects only objects written afterward.
   Do not use governance mode for regulated records, because the bucket owner can bypass it.

   {{< trueimage src="/images/SCALE/Shares/BucketCompliance.png" alt="Add S3 Bucket Screen with Compliance Retention" id="Add S3 Bucket Screen with Compliance Retention" >}}

6. Click **Advanced Options**, configure the audit and grant settings in the next two sections, and then click **Save**.

{{< hint type=warning >}}
Objects locked in compliance mode cannot be deleted, and their retention cannot be shortened, by any S3 user, including the bucket owner, until the retention period ends.
{{< /hint >}}

### Configuring Audit

Audit all actions on the bucket, and refuse requests when the audit log is full.

1. In **Advanced Options**, select **Audit all actions** in **Audit**.

2. Select **Answer the client with a retryable 503** in **Audit Overflow**.
   When the audit log cannot accept another record, the S3 service refuses the request with a temporary error, so the client tries again.

   **Drop the record** completes the request without recording it.
   Do not select it.

   {{< trueimage src="/images/SCALE/Shares/BucketAudit.png" alt="Bucket Auditing Settings" id="Bucket Auditing Settings" >}}

Bucket creation and bucket list requests are audited only by the service default.
On the **S3** service screen, select **Audit all actions** in **Default Audit** and **Answer the client with a retryable 503** in **Default Audit Overflow**.
Then select **Use service default** for **Audit** and **Audit Overflow** on the bucket if you want the bucket to follow the service settings.

{{< trueimage src="/images/SCALE/Shares/S3ServiceAuditSet.png" alt="S3 Service Auditing Settings" id="S3 Service Auditing Settings" >}}

See [Auditing Settings]({{< ref "/SystemSettings/Services/S3ServiceScreen.md#auditing-settings" >}}) and [Auditing Settings for Buckets]({{< ref "S3BucketsScreens#advanced-options" >}}).

### Granting Access

Give the application account read and write access, and do not give write access to any other account.

1. In **Advanced Options**, click **Add** next to **Grants**.

2. Select **User** in **Principal**, and then select the application account in **User**.

3. Select **Read / Write** in **Access**.

   {{< trueimage src="/images/SCALE/Shares/BucketGrants.png" alt="Bucket Grants Settings" id="Bucket Grants Settings" >}}

Do not add a grant that gives write access to another user, a group, or **Everyone**.
**Write Only** and **Read / Write** both give write access.
An account with **Write Only** cannot set retention or a legal hold, so an object it writes has no lock unless the bucket has a default rule.
**Write Only** also cannot read objects.
A **Read / Write** account can place a legal hold but cannot release it.
Also check **Global Grants** on the **S3** service screen, because a global grant applies to every bucket.

### Creating the Access Key

Create one access key for each application.
**Manage Buckets** lets a client create and delete buckets and change the object lock configuration of a bucket.
A client with this option can also change the default retention rule to a weaker mode.
Clear it on every access key, including the access key of the owner.

1. Go to **Credentials > S3 Access Keys**, and then click **Add**.

2. Enter a **Name**, and then select the application account in **User**.

3. Clear **Manage Buckets**.

4. Select **Non-expiring**, or enter a date in **Expires On**, and then click **Save**.
   **Save** stays unavailable until you do one of these.

   {{< trueimage src="/images/SCALE/Shares/AccessKeyNoManage.png" alt="Add S3 Access Key Screen with Manage Buckets Cleared" id="Add S3 Access Key Screen with Manage Buckets Cleared" >}}

See [Creating an S3 Access Key]({{< ref "ConfiguringS3ObjectStorage#creating-an-s3-access-key" >}}).

### Keeping Shares Off the Bucket Dataset

Do not create Server Message Block (SMB), Network File System (NFS), or WebShare shares on the bucket dataset.
A bucket with object lock cannot be shared over SMB, NFS, or WebShare.
TrueNAS also refuses writable shares on a bucket dataset, recursive permission changes over it, tasks that write into it, and any attempt to turn off object lock or versioning.

{{< trademark-notice s3="true" >}}
