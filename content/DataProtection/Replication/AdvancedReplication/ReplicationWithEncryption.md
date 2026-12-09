---
title: "Setting Up an Encrypted Replication Task"
description: "Provides instructions on adding a replication task to a remote system and using encryption."
weight: 10
aliases:
  - /scaletutorials/dataprotection/replication/advancedreplication/replicationwithencryptionscale/
  - /scaletutorials/dataprotection/replication/replicationwithencryptionscale/
tags:
- replication
- backup
- encryption
doctype: tutorial
---


## Using Encryption in Replication Tasks

TrueNAS replication allows users to create replicated snapshots of data stored in pools, datasets, or zvols as a way to back up stored data to a remote system.
The data in these storage sources can be encrypted or not.
Replication includes the option to apply encryption to data pushed to target datasets, whether that destination is on the local TrueNAS or a remote system.

Set up remote replication tasks while logged in as an admin user. This requires selecting **Use Sudo For ZFS Commands**.

{{< include file="/static/includes/ReplicationIntroSCALE.md" >}}

Remote replication with datasets also requires an SSH connection in TrueNAS. You can use an existing SSH connection if it has the same user credentials you want to use for the new replication task.

{{< hint type=important >}}
You can set up a replication task for a dataset encrypted with a passphrase or a hex encryption key. Unlock the dataset before running the task.
{{< /hint >}}

### Guidelines for Using Replication Encryption

The state of the destination dataset determines whether a task with the **Encryption** option enabled succeeds.

**Do:**
* Use a destination dataset that does not exist when you want the task to apply its own encryption key. To create a new dataset in the **Destination** browser, enter a slash (/) and a name for the dataset at the end of the path. For example, **/pool/dataset/*newdataset***.
* Enable **Inherit Encryption** when the destination is an existing child dataset of an encrypted parent. The source dataset can be unencrypted.
* Use the **Advanced Replication Creation** screen to disable the **Include Dataset Properties** option when the source dataset is already encrypted, and you enable **Encryption**.

**Do not:**
* Use a destination that is its own encryption root. The task fails with **Destination dataset already exists and is its own encryption root.**
* Use an existing unencrypted destination when **Encryption** is enabled. The task fails with **Encryption requested for destination dataset, but it already exists and is not encrypted.**
* Enable **Include Dataset Properties** with **Encryption** enabled when the source is already encrypted. The task fails with **Re-encrypting already encrypted source dataset while preserving its properties is not supported.**

After clicking **Save** in the **Replication Task Wizard**, TrueNAS checks whether the destination dataset already exists and has snapshots with names that do not match any snapshot on the source dataset. If it finds any, the **Destination Snapshots Are Not Related to Replicated Snapshots** dialog opens.

{{< trueimage src="/images/SCALE/DataProtection/DestinationSnapshotsNotRelatedDialog.png" alt="Destination Snapshots Not Related to Replicated Snapshots Dialog" id="Destination Snapshots Not Related to Replicated Snapshots Dialog" >}}

Select **Confirm**, then click **Continue**. The replication task destroys the snapshots in the destination dataset and replaces them with the full copy sent.
Click **Cancel** to close the dialog, but the task is still created and runs.

Refer to the tutorials for [local]({{< ref "LocalReplication" >}}) and [remote]({{< ref "RemoteReplication" >}}) replication for details on setting up tasks.

## Creating a Remote Replication Task for an Encrypted Dataset

To streamline creating simple replication tasks, use the **Replication Task Wizard** to create and copy ZFS snapshots to another system.
The wizard assists with creating a new SSH connection and automatically creates a periodic snapshot task for sources that have no existing snapshots.

If you have an existing replication task, you can select it from the **Load Previous Replication Task** dropdown list to load the configuration settings for that task into the wizard, and then make changes such as assigning it a different destination, selecting other options like encryption, schedule, or retention lifetime, etc.
Saving changes to the configuration creates a new replication task without altering the task you loaded into the wizard.
This saves some time when creating multiple replication tasks between the same two systems.

Go to **Datasets**, select the source dataset, locate the **Encryption** card, and unlock the dataset if locked. See [Encrypting Datasets]({{< ref "EncryptingDatasets" >}}) for more information on unlocking an encrypted dataset.

Configure the remote replication as described in the [Creating a Remote Replication Task]({{< ref "RemoteReplication" >}}).

### Downloading the Source Dataset Key

Click the <span class="iconify" data-icon="mdi:download"></span> **Download Keys** button, which shows as an option on an expanded replication task listed on the **Replication Tasks** screen when the source is key-encrypted.
This begins downloading the JSON file with the encryption key for the source dataset to the default download location for the browser.

This button only shows for push replication tasks.

### Replicating to an Unencrypted Destination Dataset

{{< hint type=important >}}
TrueNAS does not support preserving encrypted dataset properties when trying to re-encrypt an already encrypted source dataset.
{{< /hint >}}

To replicate an encrypted dataset to an unencrypted dataset on the remote destination system, follow the [instructions above](#creating-a-remote-replication-task-for-an-encrypted-dataset) to configure the task, then clear the dataset properties for the replication task:

1. Select the task on the **Replication Task** card. The **Edit Replication Task** screen opens.

2. Scroll down and select **Include Dataset Properties** to clear the checkbox.

   {{< trueimage src="/images/SCALE/DataProtection/EditReplicationTaskIncludeDatasetProperties.png" alt="Edit Replication Task Include Dataset Properties" id="Edit Replication Task Include Dataset Properties" >}}

3. Click **Save**.  

This replicates the unlocked encrypted source dataset to an unencrypted destination dataset.

### Using Additional Encryption Options

Selecting **Encryption** and disabling **Inherit Encryption** shows the **Encryption Key Format** settings.

Some encryption option changes can only occur on the **Advanced Replication Creation** screen.
For example, you cannot see or disable the **Include Dataset Properties** option in the replication wizard.

To change or apply encryption to the destination dataset, use these procedures based on your task configuration.

If setting up the **Encryption** option where the source dataset is unencrypted, after enabling encryption, the wizard shows **Inherit Encryption** disabled with the **Encryption Key Format** set to **Hex**, but it is not editable.
To change the encryption type, first enable **Inherit Encryption**, then immediately disable it. The **Encryption Key Format** becomes editable.
Set the encryption type and passphrase.

{{< trueimage src="/images/SCALE/DataProtection/LocalReplicationChangeEncryptionType.png" alt="Wizard Replication Task Encryption Options" id="Wizard Replication Task Encryption Options" >}}

If setting up the **Encryption** option from a source dataset to a destination with different encryption, such as passphrase, use the **Advanced Replication Creation** screen.
The wizard cannot do this because it does not include the **Include Dataset Properties** option, and this option must be disabled when the source is already encrypted.
Note: if you are replicating from a source and destination on the same system, first set **Transport** to **Local**.

{{< trueimage src="/images/SCALE/DataProtection/LocalReplicationChangeEncryptionType2.png" alt="Advanced Replication Creation Encryption Options" id="Advanced Replication Creation Encryption Options" >}}

1. Set the source location.
2. Select the destination location and include the **/*name*** at the end of the path, where *name* is the name you give the new dataset the task creates.
3. Disable **Include Dataset Properties**, then specify either the naming schema or regular expression to use. Select the naming option you want to use, then enter the proper syntax for the selected option.
4. Enable **Encryption**, then set the encryption type and passphrase.

Selecting **Hex** displays **Generate Encryption Key** preselected. Select the checkbox to clear it and display the **Encryption Key** field where you can import a custom hex key.

Selecting **Passphrase** displays the **Passphrase** field where you enter your alphanumeric passphrase.

Select **Store Encryption key in Sending TrueNAS database** to store the encryption key in the sending TrueNAS database or leave unselected to choose a location for the encryption key that decrypts replicated data.

Click **Save** to create the task.