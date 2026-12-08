---
title: "Configuring TrueNAS Object Storage"
description: "Provides instructions to configure TrueNAS Object Storage, including the S3 service, access keys, buckets, immutable backups, legal hold, and recovery."
weight: 10
aliases:
 - /shares/configurings3/
tags:
- s3
- object storage
- shares
doctype: tutorial
---

TrueNAS Object Storage lets S3 clients, such as backup applications, store and retrieve data in buckets on the TrueNAS system.
Setting up S3 object storage involves these tasks:

1. [Configure the S3 service](#configuring-the-s3-service).
2. [Create an S3 access key](#creating-an-s3-access-key) for each client.
3. [Add an S3 bucket](#adding-an-s3-bucket) and start the S3 service.
4. [Connect the S3 client](#connecting-an-s3-client) to the bucket.

To let a client create its own buckets, see [Allowing Clients to Create Buckets](#allowing-clients-to-create-buckets).
To use a bucket as an immutable backup target, see [Setting Up an Immutable Backup Target](#setting-up-an-immutable-backup-target).
To keep specific objects from deletion, see [Legal Hold](#legal-hold).
To bring back a deleted bucket, see [Recovering a Bucket](#recovering-a-bucket).

## Before You Begin

Before you configure S3 object storage:

* Create or select a parent dataset for each bucket, for example *tank/s3*.
  TrueNAS creates a new child dataset under it for the bucket.
  Each bucket can use a different parent dataset in any pool.
* Decide which user account owns each bucket and which account each client uses.
  You can create a dedicated account while you add the access key or bucket.
  The root account cannot own a bucket or an access key.
* Use versioning or object lock to confirm the system license includes these features.
  The **Add S3 Bucket** screen shows a **Premium** tag on settings the license does not include.
  See [Licensed S3 Features]({{< ref "/Shares/S3ObjectStorage/_index.md#licensed-s3-features" >}}).
* Encrypt client connections by importing or creating a certificate on the **Credentials > Certificates** screen, or plan to use the TrueNAS web UI certificate.

## Configuring the S3 Service

The default S3 service settings listen on every IP address on port 9000 without encryption.
Review the settings before you add buckets, and change them if clients must connect to specific IP addresses or use encrypted connections.

{{< trueimage src="/images/SCALE/Shares/S3ConfigServicePart1.png" alt="S3 Service Screen" id="S3 Service Screen" >}}

1. Go to **Shares**, click the <span class="material-icons">more_vert</span> icon on the **Object Storage (S3) Buckets** card, and then select **Config Service**.
   The **S3** service configuration screen opens.

2. (Optional) Add listen addresses to limit where the S3 service accepts connections.

   a. Click **Add** next to **Listen Addresses**.

   b. Select an IP address from the **Address** dropdown list.

   c. Enter the **Port**, or keep the default *9000*.

   d. Select **TLS** to encrypt connections to this address.

   Repeat for each IP address and port the service needs.

3. (Optional) If any listen address uses TLS, select a certificate from the **Certificate** dropdown list, or keep **Use UI certificate**.

4. (Optional) Enter a **Region** if clients require a specific region name, for example *us-east-1*.
   Leave empty to accept any region a client uses.

5. Click **Save**.

For more information on these settings, see [S3 Service Screen]({{< ref "S3ServiceScreen" >}}).

## Creating an S3 Access Key

Create an access key for each S3 client.
The client uses the access key ID and secret access key to sign requests, and the S3 service runs those requests as the user account that owns the key.

{{< trueimage src="/images/SCALE/Credentials/AddS3AccessKeyWizard.png" alt="Add S3 Access Key Screen" id="Add S3 Access Key Screen" >}}

1. Go to **Credentials > S3 Access Keys**, and then click **Add**.
   The **Add S3 Access Key** screen opens.

2. Enter a **Name** for the access key.

3. Select the account from the **User** dropdown list.

   To create a dedicated account, click **Add New**.
   The **Add User** screen opens with **SMB Access** cleared and **Disable Password** selected, because the account does not need to sign in.
   Enter a **Username**, and then click **Save**.

   {{< trueimage src="/images/SCALE/Credentials/S3AddUserWizard.png" alt="Add User Screen for an S3 Account" id="Add User Screen for an S3 Account" >}}

4. Set the expiration for the access key.
   Select **Non-expiring**, or select a date in **Expires On**.

   An expired access key stops working, which causes backups or other scheduled client jobs to fail.
   If you set an expiration date, plan to create a new key and update the client before that date.

5. Click **Save**.
   The **S3 Access Key** dialog opens and shows the **Access Key ID** and **Secret Access Key**.

   {{< trueimage src="/images/SCALE/Credentials/S3AccessKeyDialog.png" alt="S3 Access Key Dialog" id="S3 Access Key Dialog" >}}

6. Copy the **Access Key ID** and **Secret Access Key** and store them in a secure location, and then click **Close**.

   {{< hint type=important >}}
   The dialog is the only place the web UI shows the secret access key.
   If you lose the secret, click <span class="material-icons">more_vert</span> on the access key row and select **Rotate Secret** to create a new one.
   {{< /hint >}}

## Adding an S3 Bucket

Add a bucket for the client to store objects in.
TrueNAS creates a new dataset for the bucket under the parent dataset you select.
To serve an existing dataset instead, see [Serving an Existing Dataset Read-Only](#serving-an-existing-dataset-read-only).

{{< trueimage src="/images/SCALE/Shares/S3AddBucket.png" alt="Add S3 Bucket Screen" id="Add S3 Bucket Screen" >}}

1. Go to **Shares**, and then click **Add** on the **Object Storage (S3) Buckets** card.
   The **Add S3 Bucket** screen opens.

2. Enter a **Name** for the bucket.
   Use 3 to 63 lowercase letters, numbers, periods, and hyphens, starting and ending with a letter or number.

3. Browse to and select the **Parent Dataset**.
   The hint below the field shows the path of the new bucket dataset.

4. Select the bucket owner from the **Owner** dropdown list.
   Select the account that owns the access key the client uses, or click **Add New** to create an account.
   The owner has full access to the bucket.

5. (Optional) Click **Advanced Options** to change the versioning, snapshot, access, and auditing settings.
   See [Object Storage Buckets Screens]({{< ref "S3BucketsScreens#advanced-options" >}}) for more information.

6. Click **Save**.

   If the S3 service is not running, the **Start S3 Service** dialog opens.

   {{< trueimage src="/images/SCALE/Shares/S3StartServiceDialog.png" alt="Start S3 Service Dialog" id="Start S3 Service Dialog" >}}

7. Select **Enable this service to start automatically**, and then click **Start**.
   The **Object Storage (S3) Buckets** card shows the S3 service as **Running** and lists the new bucket.

{{< trueimage src="/images/SCALE/Shares/SharesScreenWithRunningS3.png" alt="Shares Screen with the S3 Service Running" id="Shares Screen with the S3 Service Running" >}}

### Serving an Existing Dataset Read-Only

A bucket can serve an existing dataset instead of a new one, for example a dataset that Server Message Block (SMB) or Network File System (NFS) already shares.
S3 clients can only read the objects, and SMB or NFS can keep sharing the dataset read-write.

1. Go to **Shares**, and then click **Add** on the **Object Storage (S3) Buckets** card.

2. Select **Existing Dataset (Read-only)** in **Storage**.
   **Dataset** replaces **Parent Dataset**.

3. Enter a **Name**, browse to and select the **Dataset**, and then select the **Owner**.

4. Click **Save**.

TrueNAS lists the whole contents of the dataset as objects.
Versioning, object lock, and snapshot versions are not available for this type of bucket.
TrueNAS cannot recover the bucket after you delete it, so add the bucket again.

### Giving Other Users Access to a Bucket

The bucket owner has full access to the bucket.
To give other accounts access, add grants to the bucket.
Grants apply to the whole bucket and only control access through the S3 protocol.

1. Click <span class="material-icons">more_vert</span> on the bucket row, and then select **Edit**.

2. Click **Advanced Options**.

3. Click **Add** next to **Grants**.

4. Select the **Principal**, and then select the **User** or **Group** account.
   Select **Everyone** to give access to every client with a valid access key.

5. Select the **Access** level.

6. Click **Save**.

With the default **S3** permissions model, the grants control access and filesystem permissions do not apply.

## Allowing Clients to Create Buckets

By default, the S3 service refuses requests from clients to create buckets, and you add each bucket from the **Shares** screen.
Some clients create their own buckets, such as backup applications that create a bucket for each backup repository.
To allow a client to create and delete buckets, configure three settings:

* A managed root dataset on the S3 service, where TrueNAS creates the dataset for each client-created bucket
* Membership in the built-in *truenas_sharing_administrators* group, which gives the **Sharing Administrator** role, for the account that owns the access key
* **Manage Buckets** on the access key the client uses

1. Go to **Shares**, click the <span class="material-icons">more_vert</span> icon on the **Object Storage (S3) Buckets** card, and then select **Config Service**.

2. Browse to and select the dataset for client-created buckets in **Managed Root Dataset**, for example *tank/s3*, and then click **Save**.
   The dataset must already exist.
   To create it, select the parent dataset in the file browser, click **Create Dataset**, enter a name, and then click **Create**.

3. Give the account that owns the access key the **Sharing Administrator** role.

   a. Go to **Credentials > Users**, select the account, and then click **Edit**.

   b. Select *truenas_sharing_administrators* in **Auxiliary Groups**, and then click **Save**.

   Members of this built-in group have the **Sharing Administrator** role, which grants access to every share type.

4. Go to **Credentials > S3 Access Keys**, click <span class="material-icons">more_vert</span> on the access key row, and then select **Edit**.

5. Select **Manage Buckets**, and then click **Save**.
   TrueNAS shows an error if the account does not have the **Sharing Administrator** role or the full administrator role.

When the client creates a bucket, TrueNAS creates a dataset for it under the managed root dataset, named after the bucket.
If a dataset with that name already exists, TrueNAS adds a number to the dataset name, for example *tank/s3/backups_1*.
The new bucket shows on the **Object Storage (S3) Buckets** card.
When the client deletes a bucket, TrueNAS keeps the bucket dataset and its objects.
To remove the data, delete the bucket dataset on the **Datasets** screen.

**Manage Buckets** only applies to the access key you select.
Other access keys that belong to the same account cannot create or delete buckets unless you also select **Manage Buckets** for them.

## Setting Up an Immutable Backup Target

Object lock prevents clients from overwriting or deleting objects until a retention period ends.
Backup applications such as Veeam Backup & Replication use object lock to protect backups from ransomware and accidental deletion.
A bucket with object lock is the immutable backup target for the application.

Object lock requires a system license that includes S3 versioning.
Confirm the license before you plan the backup repository.

{{< hint type=warning >}}
Object lock is permanent.
After you save the bucket, you cannot disable object lock or versioning on the bucket.
Objects locked in compliance mode cannot be deleted by any S3 user, including the bucket owner, until the retention period ends.
No S3 user can shorten the retention period.
TrueNAS also sets the file system immutable flag on every object version under retention or a legal hold.
This protects the versions from accidental changes through file protocols and administrative tools.
No file protocol can change, rename, or delete these versions.
TrueNAS removes the flag when the retention period ends or the hold is released.
Deleting the bucket dataset requires dataset delete rights, which the **Sharing Administrator** role does not include, so it requires the full administrator role.
{{< /hint >}}

1. Check the license.

   Go to **Shares**, click **Add** on the **Object Storage (S3) Buckets** card, and look at the **Object Lock** section.
   A **Premium** tag means the system license does not include object lock.
   See [Licensed S3 Features]({{< ref "/Shares/S3ObjectStorage/_index.md#licensed-s3-features" >}}).
   Close the screen without saving.

2. Configure the S3 service.

   Add a listen address with **TLS** selected so the backup traffic is encrypted, and select the certificate.
   See [Configuring the S3 Service](#configuring-the-s3-service).

3. Create a user and an access key for the application.

   Create a separate user and access key for each application.
   This lets you rotate or disable the key of one application and leave the others unchanged, and limits the bucket access of the application to its own account.
   Select **Non-expiring** for the access key, because an expired key stops the application from writing backups.
   See [Creating an S3 Access Key](#creating-an-s3-access-key).

4. Add the object-locked bucket.

   {{< trueimage src="/images/SCALE/Shares/S3ObjectLockDialog.png" alt="Object Lock Settings" id="Object Lock Settings" >}}

   a. Go to **Shares**, and then click **Add** on the **Object Storage (S3) Buckets** card.

   b. Enter the **Name**, select the **Parent Dataset**, and select the user account of the application as the **Owner**.

   c. Select **Enable Object Lock**.
      **Versioning** changes to **Enabled** and **Default Retention Mode** shows.

   d. Select the **Default Retention Mode** that matches how the client manages retention.

      Most backup applications, including Veeam Backup & Replication, set the retention on each object they write and require a bucket without a default retention rule.
      Selecting **Enable Object Lock** leaves **Default Retention Mode** on **No default rule**, so keep that selection for these applications.

      To have TrueNAS apply retention to every new object, select **Governance** or **Compliance**, and then enter the number of days in **Default Retention Days**.

   e. Click **Save**.

   After you save the bucket, the **Edit S3 Bucket** screen shows **Enable Object Lock** as selected and inactive, and **Versioning** stays **Enabled**.
   Object lock is not available with the **Multiprotocol** permissions model.

5. Add the bucket to the backup application as an S3-compatible repository with immutability turned on.

   The steps depend on the application.
   For Veeam Backup & Replication:

   a. Open the Veeam Backup & Replication console, go to **Backup Infrastructure > Backup Repositories**, click **Object Storage**, and then select **S3 Compatible**.

   b. On the **Account** screen, enter the TrueNAS IP address and listen port in **Service Point**, and enter a **Region**.
      Add the **Access Key ID** and **Secret Access Key** of the access key.

   c. On the **Bucket** screen, select the TrueNAS bucket, add a folder, select **Make recent backups immutable for x days**, and enter the number of days.

   d. Finish the wizard.

   See [Connecting an S3 Client](#connecting-an-s3-client) for the values to enter in other applications.
   See [Veeam Immutability](https://www.truenas.com/docs/solutions/integrations/veeam-immutability/) for the complete Veeam procedure, including the mount server settings.

## Legal Hold

A *legal hold* prevents an object version from being deleted until the hold is removed.
Use a legal hold to keep specific objects while an investigation or legal matter is open.
A legal hold does not expire.

A legal hold is independent of retention.
Retention protects an object until its retention period ends, and a legal hold protects it until someone removes the hold.
An object can have a retention period, a legal hold, both, or neither.
Removing a legal hold does not change the retention period, and the end of the retention period does not remove a legal hold.

A legal hold requires object lock on the bucket.
The S3 service refuses a legal hold request on a bucket without object lock.
A legal hold works with **No default rule** and with a default retention rule, and with or without a retention date on the object.
The TrueNAS UI does not show or change legal holds.
S3 clients place and remove them with S3 requests.

While a legal hold is in place, no one can delete the object version.
The governance bypass does not apply to a legal hold.

### Who Can Place and Remove a Legal Hold

* The bucket owner and any user with a read and write grant on the bucket can place or remove a legal hold.
  Placing or removing a hold requires the **PutObjectLegalHold** permission.
* A client can also set a legal hold when it uploads an object, using the object lock headers.
  This requires both the *PutObject* and *PutObjectLegalHold* permissions.

TrueNAS records legal hold requests in the audit log for buckets with auditing enabled.

## S3 Access Roles

Two layers control who can do what with a bucket.
The first layer is S3 access to the bucket, which applies to requests that arrive through the S3 protocol.
The second layer is the TrueNAS administrator roles, which apply to the TrueNAS web interface and API.

### S3 Access to a Bucket

The bucket owner and the grants on the bucket control S3 access.
Each request also needs a valid access key.

{{< truetable >}}
| Access | Description |
|--------|-------------|
| Bucket owner | Can do everything on the bucket, including bypass governance mode retention. |
| **Read / Write** grant | Can read and write objects, delete object versions that are not locked, set or extend retention, and place or release a legal hold. |
| **Write Only** grant | Can write objects. Cannot read objects, set retention, or place a legal hold. |
| **Read Only** grant | Can read objects. |
| Access key with **Manage Buckets** | Can create and delete buckets and change the default retention rule of a bucket. |
{{< /truetable >}}

No one can delete or shorten the retention of an object version locked in compliance mode, including the bucket owner.
See [Who Can Place and Remove a Legal Hold](#who-can-place-and-remove-a-legal-hold).

### TrueNAS Administrator Roles

{{< truetable >}}
| Role | Description |
|------|-------------|
| **Sharing Administrator** | Can change all sharing settings. Cannot delete a dataset. |
| Full administrator | Can do everything, including delete the dataset of a bucket. |
{{< /truetable >}}

The object immutability contract covers access through the S3 protocol only.
Administrative actions taken outside the S3 protocol might violate the contract.
Limit the accounts with the full administrator role.
To configure a system for compliance, contact [TrueNAS Support](https://www.truenas.com/support/).
See [Managing Privileges]({{< ref "/Credentials/Privileges/ManagePrivileges.md" >}}).

## Connecting an S3 Client

Configure the S3 client with the connection information for the bucket.
Client applications use different names for these settings.

{{< truetable >}}
| Client Setting | Value |
|----------------|-------|
| Endpoint or service point | The TrueNAS IP address or hostname and the listen port, for example *http://192.168.1.10:9000*. Use *https://* for a listen address with **TLS** selected. |
| Access key ID | The **Access Key ID** from the S3 access key. |
| Secret access key | The **Secret Access Key** from the S3 access key. |
| Region | The **Region** from the S3 service configuration. If the region is empty, enter any region the client accepts, such as *us-east-1*. |
| Bucket | The bucket **Name**. |
| Addressing style | Path-style addressing always works. Virtual-hosted addressing works when the client connects using the TrueNAS host name. |
{{< /truetable >}}

If the listen address uses a self-signed certificate, the client might show a certificate warning or require you to trust the certificate.

## Managing S3 Buckets

Manage buckets from the **Object Storage (S3) Buckets** card on the **Shares** screen, or from the **S3 Buckets** screen.

### Editing a Bucket

Click <span class="material-icons">more_vert</span> on the bucket row, and then select **Edit** to open the **Edit S3 Bucket** screen.
You cannot change the bucket dataset after you create the bucket.

Versioning and object lock only change in one direction:

* After versioning is **Enabled** or **Suspended**, you cannot set it to **Off**.
  Set it to **Suspended** to stop creating new versions and keep the existing versions.
  **Force Disable Versioning** turns versioning off and permanently destroys the version history.
* After you enable object lock, you cannot disable it.

### Sharing Bucket Contents over SMB or NFS

You can create an SMB or NFS share that gives read-only access to bucket objects.
A bucket with object lock cannot be shared over SMB, NFS, or WebShare.
Set the bucket **Permissions Model** to **Multiprotocol** so the S3 service enforces the filesystem ACL.
**Multiprotocol** can make permissions management more complex and can reduce S3 performance.

When you add the share:

* Set the share path to the <file>s3data</file> directory of the bucket dataset, or a directory under it, for example <file>/mnt/tank/s3/mybucket/s3data</file>.
  TrueNAS does not allow a share of the bucket dataset itself.
* Make the share read-only.
  Select **Export Read Only** for an SMB share or **Read Only** for an NFS share.
  TrueNAS does not allow a share that writes to an S3 bucket.

Only the S3 service can write to a bucket dataset.
TrueNAS also refuses other features that write to a bucket dataset, such as cloud sync or rsync tasks that pull data into it.

### Deleting a Bucket

Click <span class="material-icons">more_vert</span> on the bucket row, and then select **Delete**.
In the confirmation dialog, select **Confirm**, and then click **Delete**.

Deleting a bucket stops the S3 service from serving it, but does not delete the bucket dataset or its objects.
The bucket configuration stays on the dataset, so you can recover the bucket later.
See [Recovering a Bucket](#recovering-a-bucket).
To remove the data, delete the bucket dataset on the **Datasets** screen.

If you add a bucket with the same name and parent dataset as a deleted bucket, the **Name** field shows an error that a deleted bucket is on the dataset.
The screen also shows a **Recover** button, and you cannot save the new bucket.
Click **Recover** to bring back the old bucket and its objects, or choose a different name to create a new, empty bucket.

If you delete a bucket dataset while the bucket exists, TrueNAS removes the bucket.

### Recovering a Bucket

Recovering a deleted bucket adds it back to the S3 service with the settings and grants it had before, based on the contents of its ZFS dataset.
The recovered bucket serves the objects that remain on that dataset.
The list shows only mounted datasets that contain S3 data and are not currently serving S3 shares.
TrueNAS cannot recover a bucket that served an existing dataset.

Recovery also supports disaster recovery.
For example, the system might be a ZFS replication target, and you want to recover the replicated dataset as a bucket on this system to return to production.
TrueNAS recovers the objects and the basic S3 configuration.
You might need to change the bucket grants, because user mappings can differ on this system.
You must also add S3 access keys, because replication does not copy them.

{{< trueimage src="/images/SCALE/Shares/S3RecoverBucket.png" alt="Recover S3 Buckets Screen" id="Recover S3 Buckets Screen" >}}

The account that recovers a bucket needs the **Sharing Administrator** role or the full administrator role.

1. Go to **Shares**, click the **Object Storage (S3) Buckets** card header to open the **S3 Buckets** screen, and then click **Recover**.
   The **Recover S3 Bucket** screen lists each recoverable bucket and its dataset, with the **Name** and **Owner** filled in.

   You can also start from the **Add S3 Bucket** screen.
   When the **Parent Dataset** and **Name** match a deleted bucket, the screen shows a warning and a **Recover** button.

2. Select each bucket to recover.

3. (Optional) Change the **Name** if another bucket has since taken the original name.
   Change the **Owner** if the original owner no longer exists on the system or now belongs to someone else.

4. Click **Recover**.
   The bucket shows on the **S3 Buckets** screen.

{{< hint type=important >}}
A recovered bucket comes back exactly as it was configured, grants included.
Stored object ACLs take effect again, and the users and groups they name might have been reused since you deleted the bucket.
Review the grants and object ownership of the bucket after you recover it.
{{< /hint >}}

{{< trademark-notice s3="true" >}}
