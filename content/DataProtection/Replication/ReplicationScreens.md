---
title: "Replication Task Screens"
description: "Provides information on the Replication screens, wizard, and settings used to add or edit replication tasks."
weight: 50
aliases:
  - /scaleuireference/dataprotection/replicationscreensscale/
  - /scaleclireference/task/clireplication/
tags:
 - replication
 - backup
 - replication
doctype: reference
---


The **Replication Task** card on the **Data Protection** screen lists replication tasks configured on the TrueNAS system.
The card shows a definition of replication tasks before adding a task when none exist on the system.

<div style="display: flex; gap: 20px; align-items: flex-start;">
    <div style="flex: 1;">
      <img src="/images/SCALE/DataProtection/ReplicationTaskWidgetNoTasks.png" alt="Replication Task Card without Tasks" style="width: 100%; max-width: 400px; height: auto;">
    </div>
    <div style="flex: 1;">
      <img src="/images/SCALE/DataProtection/ReplicationWidgetWithTasks.png" alt="Replication Task Card with Tasks" style="width: 100%; max-width: 400px; height: auto;">
    </div>
  </div>

Replication tasks work with periodic snapshot tasks to complete the replication.
After scheduling a replication task, the **Periodic Snapshot Task** card shows a new task for the newly added replication task.

The **Replication Tasks** card heading opens the **[Replications Tasks](#replication-tasks-screen)** screen.

**Add** on the **Replication Task** card opens the **[Replication Task Wizard](#replication-task-wizard)**.

The vertical ellipses <span class="material-icons">more_vert</span> to the right of each task opens a dropdown menu of options:

* **<span class="material-icons">edit</span> Edit** icon opens the **[Edit Replication Task](#edit-replication-task-screen)** screen.

* **[<span class="material-icons">play_arrow</span> Run Now](#run-now-option) Run job** opens a dialog.

* **[<span class="material-icons">restore</span> Restore](#restore-option) Restore** opens the **Restore Replication Task** window.

* **[<span class="material-icons">delete</span> Delete](#delete-option) Delete** opens a delete confirmation dialog.

**State** shows the status of the replication task. Status shows as **SUCCESS** for completed tasks, **FAILED** if the task fails to complete the sync, and **PENDING** for tasks that have not run yet.

The state oval opens the **Logs** dialog for that task. **Download Logs** saves a copy of the current task logs.

## Replication Tasks Screen

The **Replications Tasks** screen lists the replication tasks configured on the system.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTasksListScreen.png" alt="Replication Task List" id="Replication Task List" >}}

Column headings sorts the list in ascending or descending order.

**Columns** shows a list of options to customize the list view to add or remove information to the table.
Options are: **Select All**, **Name**, **Direction**, **Transport**, **SSH Connection**, **Source Dataset**, **Target Dataset**, **Recursive**, **Auto**, **Last Run**, **State**, **Enabled**, **Last Snapshot**, and **Reset to Defaults**.

Click anywhere on a task row to expand it and show details about that task and options to run, restore, edit, or delete that task.

### Replication Task Details

The details view of each replication task shows the **Transport**, **SSH Connection**, **Source Dataset**, **Target Dataset**, **Recursive**, and **Auto** settings.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskDetails.png" alt="Replication Task Details" id="Replication Task Details" >}}

**<span class="material-icons">play_arrow</span> Run Now** opens a [**Run Now**](#run-now-dialog) dialog.

**<span class="material-icons">restore</span> Restore** opens the [**Restore Replication Task**](#restore-window) window.

**<span class="material-icons">edit</span> Edit** opens the **[Edit Replication Task](#edit-replication-task-screen)** screen.

**<span class="material-icons">delete</span> Delete** opens a [delete confirmation](#delete-dialog) dialog.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskDetailsWithDownloadKeys.png" alt="Replication Task Details with Download Keys" id="Replication Task Details with Download Keys" >}}

**<span class="iconify" data-icon="mdi:download"></span> Download Keys** starts downloading the encryption key. Shows when a replication task involves a key-encrypted source or destination.

{{<include file="/static/includes/addcolumnorganizer.md">}}

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskDetailsWithDownloadKeys.png" alt="Replication Task Details with Download Keys" id="Replication Task Details with Download Keys" >}}

**<span class="iconify" data-icon="mdi:download"></span> Download Keys** shows when a replication task source is key-encrypted. Clicking it immediately downloads a JSON file with the encryption keys for the source dataset to the default download location for the browser. It only shows for PUSH replication tasks.

### Run Now Dialog

**<span class="material-icons">play_arrow</span> Run Now** opens the **Run Now** dialog.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskRunNowDialog.png" alt="Replication Task Run Now" id="Replication Task Run Now" >}}

**Continue** starts the replication task.

### Restore Window

The **Restore Replication Task** window shows settings to configure a restore task operation, where the system creates the new file and displays the task on both the card and list screen with the **PENDING** status.

{{< trueimage src="/images/SCALE/DataProtection/RestoreReplicationTaskWindow.png" alt="Restore Replication Task" id="Restore Replication Task" >}}

{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Name** | Specifies the name of the new file created by the restore operation. |
| **Destination** |  Sets the mount path where TrueNAS creates the new file resulting from the restore operation. |
| **Restore** | Starts the restore operation. |
{{< /truetable >}}

### Delete Dialog

The **Delete** confirmation dialog shows the task name with both source and destination information.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskDeleteDialog.png" alt="Replication Task Delete" id="Replication Task Delete" >}}

**Confirm** activates **Delete**.

**Delete** removes the task from the system.

## Add Replication Task Options

There are two ways to add a replication task: the wizard and the advanced creation screen.
These two methods share many of the settings described in the shared settings in the sections below.

The **Edit Replication Task** screen shows the same settings.
Shared settings are documented in these sections:
* **[Encryption](#encryption-options)**
* **[Also include snapshots with the name](#what-and-where-wizard-screen)**
* **[Schedule](#when-wizard-screen)**

**Add** opens the wizard.

## Replication Task Wizard

The wizard has two screens:

* **What and Where** - Shows settings that specify the task name, data source, and destinations, the type of replication (local or remote), transport options (SSH connection), schema or regular expression that names the snapshot created by the task, and, when selected, sets up encryption on the data transfer.
* **When** = Shows settings that specify when to run the task and how long to retain the replicated snapshots.

**Advanced Replication Creation** opens the **Add Replication Task** screen, which shows the same settings found in the wizard along with more advanced settings.
Clicking **Advanced Replication Creation** after populating the wizard screens shows a confirmation dialog that asks you to confirm you want to leave the screen.
Clicking **Yes** opens the **Add Replication Task** screen, but values entered in the wizard are not transfered to the **Add Replication Task** screen.

### What and Where Wizard Screen

The **What and Where** screen shows settings for both the source and destination information (path to the dataset), the source and destination transfer direction, encryption settings for the destination dataset, remote replication SSH connections, naming schema to apply to the snapshot taken through the replication task, and the name for the task.

The **[SSH Connection](#ssh-settings)** option show when the source or destination is set to **On a Different System**.
Encryption shows below the **Destination** setting options, and applies to destination dataset.
You can use an existing SSH connection created using the **Credentials > Backup Credentials > SSH Connection** screen or [create a new connection](#new-ssh-connection) through the replication task wizard or screens.
See[Configure SSH]({{< ref "AddSSHConnectionKeyPair" >}}) for more information on adding a **Backup Credential** SSH credentials.

Settings on the wizard screen change based on the **[Source Location](#source-and-destination-options)** and **[Destination Location](#destination-location-setting-options)** options selected. 
**On this System** (local replication) and **On a Different System** (remote replication) show settings that apply to or are needed to set up that type of replication.

{{< include file="/static/includes/FileExplorerFolderIcons.md" >}}

**[Also include snapshots with the name](#snapshot-naming-options)** options show different snapshot settings based on the naming option selected.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationWizardWhatAndWhere.png" alt="Replication Task Wizard What and When" id="Replication Task Wizard What and When" >}}

Setting **Source Location** to **On This System** and **Destination Location** to **On a Different System** and making naming schema choices changes the wizard screen to show all available settings.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskWizardWhatAndWhereAllSettings.png" alt="Replication Task Wizard What and When All Settings" id="Replication Task Wizard What and When All Settings" >}}

{{< expand "What and Where Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Load Previous Replication Task** | Populates the form with settings from an existing replication task, selected from the list of previous replication tasks. Selecting an existing snapshot populates the **Source Location**, **Destination Locations**, **Source**, **Destination**, and **Task Name** fields. **Task Name** requires alteration such as adding a number to it when creating a new task from existing task settings. |
| **Source Location** | Sets the storage location of the original replicated snapshots. Options:<ul><li>**On this System** (local replication) - Allows setting **On a Different System** to a local or remote destination.</li><li>**On a Different System** (remote replication) - When set to **On a Different System**, the **Destination Location** automatically changes to **On this System** and the **Destination** field displays the path to the snapshot location. For more information on these setting options, see [Source Location Setting Options](#source-location-setting-options).</li></ul> |
| **Source** | Sets the required path to the source dataset. Allows entering or using the <span class="material-icons">arrow_right</span> to the left of the **/mnt** folder and at each dataset to expand the dataset tree and browse to the dataset location with the snapshots to replicate. Clicking on the dataset or directory name, folder icon, or checkbox to select the dataset or directory. To enter multiple datasets, enter a comma (,) after each path in the **Source** field and then select another dataset or directory. Click the <span class="material-icons"><span class="material-icons">arrow_drop_down</span></span> at the **/mnt** folder to collapse the dataset tree. |
| **Destination Location** | Select the storage location for the replicated snapshots. Options are **On this System** or **On a Different System**, but if **Source** is set to **On a Different System**, the **Destination Location** automatically changes to **On this System**, and the **Destination** field displays. |
| **Destination** | (Required) Enter or use <span class="material-icons">arrow_right</span> to the left of the **/mnt** folder and at each dataset to expand the dataset tree and browse to the dataset location with the snapshots to replicate. Click on the dataset or directory name, folder icon, or checkbox to select the dataset or directory. To enter multiple datasets, enter a comma (,) after each path in the **Destination** field and then select another dataset or directory. Click the <span class="material-icons"><span class="material-icons">arrow_drop_down</span></span> at the **/mnt** folder to collapse the dataset tree. |
| **SSH Connection** | Shows a list of existing SSH connections saved on the system and the option to add a new SSH connection. Select an existing SSH connection to a remote system or select **Create New** to open the **New SSH Connection** window to configure a new SSH connection to a remote system. Shows the **Use Sudo for ZFS Commands** dialog to enable sudo for SSH sessions. |
| **Use Sudo For Zfs Commands** | Select if setting up remote replication tasks when logged in as an admin user. |
| **Recursive** | Sets the task to also replicate all snapshots contained within the selected source dataset snapshots. Leave clear to only replicate the selected dataset snapshots. |
| **Replicate Custom Snapshots** | Replicates snapshots that are not created by an automated snapshot task. Shows after setting **Source Location** to **On this System**. After selecting, it shows the **Also include snapshots with the name** setting options. This setting requires setting a naming schema for the custom snapshots through one of the two methods: **Naming Schema** or **Snapshot Name Regular Expression**. |
| **Also include snapshots with the name** | Sets the snapshot naming pattern to a naming schema or regular expression. Options:<ul><li>**Naming Schema** and **Snapshot Name Regular Expression**.</li></ul> |
| **Naming Schema** | Specifies the pattern of naming custom snapshots to replicate. Shows after selecting **Naming Schema** under **Also include snapshots with the name**. Enter the name and [strftime(3)](https://man7.org/linux/man-pages/man3/strftime.3.html) %Y, %m, %d, %H, and %M strings that match the snapshots to include in the replication. Naming schema must include **%Y**, **%m**, **%d**, **%H** and **%M**.  Separate entries by pressing <kbd>Enter</kbd>. The number of snapshots matching the patterns displayed on the screen. |
| **Snapshot Name Regular Expression** | Specifies the regular expression that the replicated snapshot(s) should match. Shows after selecting **Snapshot Name Regular Expression** under **Also include snapshots with the name**. This option replicates all snapshots with names matching the specified regular expression. Performance on systems with large numbers of snapshots is lower as this process reads snapshot metadata to determine snapshot creation order. Naming of regular expressions include name followed this pattern, <code>auto-[0-9-]+\|manual-[0-9]+</code>. |
| **SSH Transfer Security** | Applies data transfer security. Shows after selecting **Replicate Custom Snapshots**. Options: **Encryption (more secure, but slower)** and **No Encryption (less secure, but faster)**. The connection is authenticated with SSH. Encryption is recommended, but can be disabled for increased speed on secure networks. |
| **Encryption** | Applies encryption to the destination dataset. For more information on all options, see [Encryption](#encryption-options) below. |
| **Task Name** | Populates a task name the system adds from the source and destination options or from an existing task selected in **Load Previous Replication Task**. Entering a different name for this replication configuration overwrites the automatically populated task name. The system prompts you to change the name if a task uses an existing task name. Changing the name can be as simple as adding an iteration number, such as *2* or *3*, to the default name. |
{{< /truetable >}}
{{< /expand >}}

#### Encryption Options

The **Encryption** option shows additional settings on the **Add Replication Task** screen and the **What and Where** wizard screen below the **Destination** settings.

{{< trueimage src="/images/SCALE/DataProtection/AddReplicationTaskEncyptionHexOption.png" alt="Add Replication Task Wizard Hex Encryption" id="Add Replication Task Wizard Hex Encryption" >}}

{{< expand "Encryption Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Encryption** | Adds encryption to the destination dataset. Shows additional encryption settings **Encryption Key Format** and **Store Encryption key in Sending TrueNAS database** options. Selecting **Include Dataset Properties** when also applying encryption can result in a failed task with an error message stating the source dataset is already encrypted. |
| **Inherit Encryption** | Sets the target dataset to inherit encryption from its parent dataset. |
| **Encryption Key Format** | Sets the encryption type to **Hex** (base 16 numeral) or **Passphrase** (alphanumeric) style encryption key. Selecting **Hex** shows the **Generate Encryption Key** option. Selecting **Passphrase** shows the **Passphrase** option. |
| **Generate Encryption Key** | Sets the task to use the random key generated by TrueNAS. Shows after selecting **Hex** in **Encryption Key Format**. Selected by default. Disable to show the **Encryption Key** field. |
| **Encryption Key** | Specifies an encryption key to use. Shows after disabling **Generate Encryption Key**. Use to import a custom hex key. |
| **Passphrase** | Specifies an alphanumeric passphrase to use as an encryption key. Shows when **Encryption Key Format** is set to **Passphrase**. |
| **Store Encryption Key in Sending TrueNAS database** | Stores the encryption key in the TrueNAS database. Shows after selecting **Encryption**. Selected by default. Disabling this shows the **Encryption Key Location in Target System** field.|
| **Encryption Key Location in Target System** | Specifies a location for the encryption key that decrypts replicated data. Shows after disabling **Store Encryption key in Sending TrueNAS database**. |
{{< /truetable >}}
{{< /expand >}}

#### New SSH Connection

The **New SSH Connection** window opens after selecting **Create New** in the **SSH Connection** field.
It allows you to set up a new SSH connection for the remote system.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationTaskNewSSHConnection.png" alt="New SSH Connection" id="New SSH Connection" >}}

{{< expand "New SSH Connection Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Name** | Specifies a required unique name for the SSH connection. |
| **Setup Method** | Sets how to configure the connection. Options: <ul><li>**Manual** - Select to configure authentication on the remote system. This option can include copying SSH keys and modifying the root user account on that system.</li><li>**Semi-Automatic** - Select when configuring an SSH connection with a remote TrueNAS system. This method uses the URL and login credentials of the remote system to connect with and exchange SSH keys. This option only works when the other system is a TrueNAS system.</li></ul> |
| **TrueNAS URL** | Specifies the required hostname or IP address of the remote system. A valid URL scheme is required. For example, *https://10.235.12.20*. |
| **Admin Username** | Specifies the required username for logging into the remote system via the UI. |
| **Admin Password** | Specifies the required password for logging into the remote system. |
| **One-Time Password (if necessary)** | Specifies a one-time password if two-factor authentication is enabled. |
| **Username** | Specifies the required username for logging into the remote system via SSH. |
| **Private Key** | Sets the required keypair to use for this connection. Select a saved SSH keypair or **Generate New** to create a new keypair. |
| **Connect Timeout** | Sets the time (in seconds) before the system stops attempting to establish a connection with the remote system. |
{{< /truetable >}}
{{< /expand >}}

### When Wizard Screen

The **When** wizard screen sets the schedule for running the task and the retention period for keeping replicated snapshots.
**Replication Schedule** and **Destination Snapshot Lifetime** options change the setting displayed on the screen.

#### Replication Schedule Options

The **Replication Schedule** options set when to run the task based on the schedule defined in **Schedule** or to run it one time.

{{< trueimage src="/images/SCALE/DataProtection/ReplicationWizardWhen.png" alt="Add Replication Task When Run on Schedule" id="Add Replication Task When Run on Schedule" >}}

{{< expand "Replication Schedule Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Run On a Schedule** | Sets when the task runs. Shows the **Schedule** option where you select a preset time or **Custom** to use the advanced scheduler. |
| **Run Once** | Sets the task to run after clicking **Start Replication**. Shows the **Make Destination Dataset Read-only?** option. Removes the **Schedule** option. |
| **Schedule** | Sets the day and time to automatically run the task. Shows after selecting **Run On a Schedule**. Shows a list of schedule preset options. See [Schedule Preset Options](#replication-schedule-advanced-options) below for more info. |
| **Make Destination Dataset Read-only?** | Changes the destination dataset to be read-only. Shows after selecting **Run Once**. Disable this to continue using the default or existing dataset read permissions. |
{{< /truetable >}}
{{< /expand >}}

#### Snapshot Lifetimes

{{< hint type=note title="Snapshot Preservation" >}}
TrueNAS always preserves the latest snapshot so replication can resume later.
If you delete a dataset or zvol on the source, you must manually delete the replicated dataset or zvol and the most recent snapshot on the destination.
{{< /hint >}}

**Source Snapshot Lifetime** specifies how long TrueNAS retains a source snapshot before TrueNAS deleteds it. The default lifetime is two weeks.
**Unit** sets the time measure, such as hours, days, weeks, etc. The digit entered in the other time field sets the number of units.

**Destination Snapshot Lifetime** specifies how long TrueNAS retains a replicated snapshot in the dataset on the destination server.  

{{< expand "Destination Snapshot Lifetime Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Same as Source** | Uses the configured snapshot lifetime value from the source dataset periodic snapshot task. |
| **Never Delete** | Never deletes snapshots from the destination system. |
| **Custom** | Defines how long the snapshot remains on the destination system. Shows the number-of and measure-of-time fields to set the schedule. |
| Number-of | Enter a numeric value to work with the measure of time selection to set the custom lifetime of the snapshot. |
| Measure-of-time | Select the option for **Hours**, **Days**, **Weeks**, **Months**, or **Years** to work with the number-of field to set the custom lifetime of the snapshot. |
{{< /truetable >}}
{{< /expand >}}

## Add and Edit Replication Task Screens

**Advanced Replication Creation** opens the **Add Replication Task** screen.

The **Edit** icon button opens the **Edit Replication Task** screen. The **Add Replication Task** and **Edit Replication Task** screens show the same setting options.

The **Add Replication Task** screen shows the **Switch to Wizard** button at the bottom of the screen. 

**Switch to Wizard**, like **Advanced Replication Creation** shows the dialog asking you to confirm you want to leave the screen. After clicking **Yes** the wizard or **Add Replication Task** screen opens.
Settings entered on either screen do not carry over when switching from one screen to the other.

### General and Transport Options Settings

The settings in **General** and **Transport Options** specify the name of the task, the direction of the data transfer, the transport connection type, and method settings for each type.
The **Transport** setting changes options displayed in the **Transport Options** area (**SSH** is the default setting).
All three **Transport** field options share the two settings displayed for **Local**, and the **SSH Connection** field shows for both the **SSH** and **SSH+NETCAT** transport selections.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskGeneralTransportSSH.png" alt="Advanced Add Replication Task SSH Transport" id="Advanced Add Replication Task SSH Transport" >}}

{{< expand "General Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Name** | Specifies a required descriptive name for the replication. |
| **Direction** | Sets the direction for the replication. **Push** sends snapshots to a destination system. **Pull** connects to a remote system and retrieves snapshots matching the value specified in **Naming Schema**. |
| **Transport** | Sets the method of connecting to a remote system for exchanging data. Options:<ul><li>**SSH** - Default option that is supported by most systems, but does not achieve great performance. Transfers the snapshot via an SSH connection. It requires a previously created SSH connection on the system.</li><li>**SSH+NETCAT** - Uses SSH to establish a connection to the destination system, then uses [py-libzfs](https://github.com/truenas/py-libzfs) to send an unencrypted data stream for higher data transfer speeds. This can only be used in trusted networks and requires a port to be open on the NETCAT active side. This only works when replicating to a FreeNAS, TrueNAS, or other systems with py-libzfs installed.</li><li>**LOCAL** - Efficiently replicates snapshots to another dataset on the same system without using the network. Removes **Transport Options** SSH setting options from the screen.</li></ul> |
| **Use Sudo For Zfs Commands** | Controls whether the user used for SSH/SSH+NETCAT replication has passwordless `sudo` enabled to execute zfs commands on the remote host. If not selected, `zfs allow` must be used to grant non-user permissions to perform ZFS tasks. Mounting ZFS file systems by non-root is not possible due to Linux restrictions. Use if setting up remote replication tasks when logged in as an admin user. |
| **Number of retries for failed replications** | Specifies the number of times the replication is attempted before stopping and marking the task as failed. |
| **Logging Level** | Sets the level of message verbosity in the replication task log. Options are **Default**, **Debug**, **Info**, **Warning**, and **Error**. |
| **Enabled** | Enables the replication schedule. |
{{< /truetable >}}
{{< /expand >}}

#### Transport Options Settings - Local Transport Option

These settings display for all three **Transport** options.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskGeneralTransportLocal.png" alt="Advanced Add Replication Task Local Transport" id="Advanced Add Replication Task Local Transport" >}}

{{< expand "Local Transport Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Allow Blocks Larger than 128KB** | Allows replication to send large data blocks. The destination system must also support large blocks. Selected by default. If the system does not support large block transfers this is not selected by default. This setting cannot be changed after it is enabled and the replication task is created. See [zfs(8)](https://linux.die.net/man/8/zfs) for more information. |
| **Allow Compressed WRITE Records** | Allows using compressed write records to make the stream more efficient. The destination system must also support compressed write records. Selected by default. See [zfs(8)](https://linux.die.net/man/8/zfs). |
{{< /truetable >}}
{{< /expand >}}

#### Transport Options Settings - SSH Transport Option

When **Transport** is set to **SSH**, the settings listed below show in addition to the setting options the **Allow Blocks Larger than 128KB** and **Allow Compressed WRITE Records** options shown when **Transport** is set to **Local**.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskGeneralTransportSSH.png" alt="Advanced Add Replication Task SSH Transport" id="Advanced Add Replication Task SSH Transport" >}}

{{< expand "SSH Transport Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **SSH Connection** | Sets the task to use a connection created and saved in **Credentials > Backup Credentials > SSH Connections**. If a connection does not show on the dropdown list, exit the task creation screen. Open **Credentials > Backup Credentials** and [add an SSH connection]({{< ref "AddSSHConnectionKeyPair" >}}). |
| **Stream Compression** | Sets a compression algorithm to reduce the size of the data being replicated. Only appears when SSH is chosen as the **Transport** type. |
| **Limit (Examples: 500 KiB, 500M, 2 TB)**| Specifies the number of bytes per second to limit replication speed to this number of bytes per second. |
{{< /truetable >}}
{{< /expand >}}

#### Transport Options Settings - SSH+NETCAT Transport Option

When **Transport** is set to **SSH+NETCAT**, the settings listed below show in addition to the setting options the **Allow Blocks Larger than 128KB** and **Allow Compressed WRITE Records** options shown when **Transport** is set to **Local**.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskGeneralTransportSSH+NETCAT.png" alt="Advanced Add Replication Task SSH+NETCAT Transport" id="Advanced Add Replication Task SSH+NETCAT Transport" >}}

{{< expand "SSH+NETCAT Transport Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **SSH Connection** | Sets the task to use a connection created and saved in **Credentials > Backup Credentials > SSH Connections**. If a connection does not display on the dropdown list, exit the task creation screen. Open **Credentials > Backup Credentials** and [add an SSH connection]({{< ref "AddSSHConnectionKeyPair" >}}). |
| **Netcat Active Side** | Sets the option that opens ports for the system. Options are **Local** or **Remote**. Establishing a connection requires that one of the connection systems has open TCP ports. Consult your IT department to determine which systems are allowed to open ports. |
| **Netcat Active Side Listen Address** | Specifies the IP address on which the connection Active Side listens. Defaults to 0.0.0.0. |
| **Netcat Active Side Min Port** | Sets the lowest port number of the active side listen address that is open to connections. |
| **Netcat Active Side Max Port** | Sets the highest port number of the active side listen address that is open to connections. The first available port between the minimum and maximum is used. |
| **Netcat Active Side Connect Address** | Specifies the hostname or IP address used to connect to the active side system. When the active side is **Local**, this defaults to the **SSH_CLIENT** environment variable. When the active side is **Remote**, this defaults to the SSH connection host name.|
{{< /truetable >}}
{{< /expand >}}

### Advanced Source Options

**Source** settings specify the location of files you push or pull in the replication task, and the properties applied to the replicated data.
Selections made in **Recursive** and **Replicate Specific Snapshots** change the **Source** setting options, and each option shows additional setting options.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddRepTaskSourceAndDestination.png" alt="Advanced Add Replication Task Source and Destination" id="Advanced Add Replication Task Source and Destination" >}}

{{< expand "Advanced Source Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Source** | Specifies the required path to the dataset(s) to replicate. Allows entering or using the <span class="material-icons">arrow_right</span> to the left of the **/mnt** folder and at each dataset to expand the dataset tree and browse to the dataset location with the snapshots to replicate. Clicking on the dataset, directory name, folder icon, or checkbox to select the dataset or directory. Allows specifying multiple sources by entering a comma (,) after each path in the **Source** field and then select another dataset or directory. Clicking the <span class="material-icons"><span class="material-icons">arrow_drop_down</span></span> at the **/mnt** folder collapses the dataset tree. |
| **Recursive** | Sets the task to replicate all child dataset snapshots. When selected, **Exclude Child Datasets** shows. |
| **Exclude Child Datasets** | Specifies the specific child dataset snapshots to exclude from the replication. Separate each entry by pressing <kbd>Enter</kbd>. Shows after selecting **Recursive**. |
| **Include Dataset Properties** | Includes ZFS dataset properties with the replicated snapshots. Shows additional settings: **Properties Override** and **Properties Exclude**. For more information on ZFS dataset properties, see [ZFS manpages](https://linux.die.net/man/8/zfs). <br>Note: Do not enable when the source dataset is encrypted and you enable the **Encryption** option for the replication task. This causes the task to fail with an error stating the source is already encrypted. <br>Note: When enabled, and when migrating from a FreeBSD-based to a Debian-based TrueNAS, verify the **ACL Type** and **Encryption** settings on a migrated dataset before configuring a replication task. When a migrated dataset is used as the replication source, this option can silently overwrite the destination dataset properties with incorrect settings. For datasets associated with SMB shares, confirm the **ACL Type** is set to **SMB/NFSv4** and not **Inherit** — an incorrect setting can cause SMB share users to lose folder access. Also, verify **Encryption** settings are correct for your environment before running replication. |
| **Full Filesystem Replication** | Completely replicates the selected dataset. The target dataset gets all the properties of the source dataset, child datasets, clones, and snapshots that match the specified naming schema. Hides the **Recursive** and **Include Dataset Properties** options, and shows **Properties Override** and **Properties Exclude**. Set **Snapshot Name Regular Expression** to **\.*** to replicate all snapshots. |
| **Properties Override** | Specifies the properties to replace existing dataset properties within the replicated files. |
| **Properties Exclude** | Specifies any existing dataset properties to remove from the replicated files. |
{{< /truetable >}}
{{< /expand >}}

### Advanced Destination Options

The settings in **Destination** specify the location of files you push or pull in the replication task, and the properties applied to the replicated data.
Selections made in **Encryption** and **Snapshot Retention Policy** change the destination setting options, and each show additional setting options.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskDestinationOptions.png" alt="Advanced Add Replication Task Destination Options" id="Advanced Add Replication Task Destination Options" >}}

{{< expand "Advanced Destination Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Destination** | Specifies the required path to the dataset where to send the replicated snapshot. Allows entering or using the <span class="material-icons">arrow_right</span> to the left of the **/mnt** folder and at each dataset to expand the dataset tree and browse to the dataset location. Clicking on the dataset, directory name, folder icon, or checkbox to select the dataset or directory. Selecting a location defines the full path to that location as the destination. Appending a name to the path creates a new zvol at that location. For example, selecting *pol1/dataset1* stores snapshots in *dataset 1*, but adding */zvol1* after *dataset*1 creates *zvol1* for snapshot storage. Clicking the <span class="material-icons"><span class="material-icons">arrow_drop_down</span></span> at the **/mnt** folder collapses the dataset tree. |
| **Destination Dataset Read-Only Policy** | Select the policy from the dropdown list. Options:<ul><li>**Set** - Select to change all destination datasets to read only after a successful replication.</li><li>**Require** - Select to stop replication unless all existing destination datasets are read only.</li><li>**Ignore** - Select to disable checking read only during replication.</li></ul> |
| **Encryption** | Applies encryption to the destination dataset when replicating data. For more information on all options, see [Encryption](#encryptio-options). |
| **Replication from scratch** | Destroys all snapshots on the destination dataset and sends a complete initial copy of the source snapshots when none of the destination snapshots match the source snapshots. WARNING! Enabling this option can cause data loss or excessive data transfer if the replication is misconfigured. |
| **Snapshot Retention Policy** | Sets the policy to apply when replicated snapshots are deleted from the destination system. Options are:<ul><li>**Same as Source** - When selecting **Same as Source** use the **Snapshot Lifetime** from the source periodic snapshot task.</li><li>**Custom** - When selecting **Custom** define a **Snapshot Lifetime** for the destination system. Also shows the **Snapshot Lifetime** and **Unit** options.</li><li>**None** - When selecting **None** never delete snapshots from the destination system.</li></ul> |
| **Snapshot Lifetime** | Specifies a numeric value that determines how long the snapshot remains on the destination system. Works with the measure of time field. |
| **Unit** | Sets the measure of time along with the **Snapshot Lifetime** value that determines how long the snapshot remains on the destination system. Options are **Hour(s)**, **Day(s)**, **Week(s)**, **Month(s)**, and **Year(s)**. |
{{< /truetable >}}
{{< /expand >}}

### Various Snapshot Options

The snapshot settings below change options displayed based on selections made.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskSnapshotOptions.png" alt="Add Replication Task Snapshot" id="Add Replication Task Snapshot" >}}

{{< expand "Snapshot Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Periodic Snapshot Tasks** | Sets the snapshot schedule for this replication task. Select from previously configured periodic snapshot tasks. This replication task must have the same **Recursive** and **Exclude Child Dataset** values as the selected periodic snapshot task. Selecting a periodic snapshot schedule removes the **Schedule** field. |
| **Replicate Specific Snapshots** | Sets the task to only replicate snapshots that match a defined creation time. Selecting this option shows the **By snapshot creation time** field. Select the preset schedule or **Custom** to use the advanced scheduler. |
| **Begin** | Sets the start of the hourly schedule range. Shows after selecting **Hourly** in **By snapshot creation time**. Select a time range for the specific periodic snapshots to replicate, in 15-minute increments. Periodic Snapshots created before this selected time are not included in the replication. |
| **End** | Sets the end of the hourly schedule range. Shows after selecting **Hourly** in **By snapshot creation time**. Select a time range for the specific periodic snapshots to replicate, in 15-minute increments. Periodic Snapshots created after this selected time are not included in the replication. |
| **Also include snapshots with the name** | Changes the naming schema setting to an option shown below it. See [Snapshot Naming](#snapshot-naming-options) in the wizard section for details on this option and the radio buttons. |
| **Matching naming schema** | Defines the naming schema to match. Shows the **Also Include Naming Schema** setting. |
| **Matching regular expression** | Defines the regular expression to match. Shows the **Matching regular expression** setting. |
| **Also Include Naming Schema** | Specifies the pattern of naming custom snapshots to include in the replication with the periodic snapshot schedule. Entered in [strftime(3)](https://man7.org/linux/man-pages/man3/strftime.3.html) strings that match the snapshots included in the replication. When a periodic snapshot is not linked to the replication, enter the naming schema for manually created snapshots. Has the same %Y, %m, %d, %H, and %M string requirements as the **Naming Schema** in a **Add Periodic Snapshot Task**. Pressing <kbd>Enter</kbd> separates multiple entries. Shows after selecting **Matching naming schema**. |
| **Matching regular expression** | Replicates all snapshots that match the specified regular expression. This process reads snapshot metadata to determine the snapshot creation order. This slows regular performance on the systems with a large number of snapshots. Shows after selecting **Matching regular expression**. |
| **Save Pending Snapshots** | Prevents source system snapshots that have failed replication from being automatically removed by the **Snapshot Retention Policy**. |
{{< /truetable >}}
{{< /expand >}}

### Replication Schedule Advanced Options

These schedule setting options are common to both the **Replication Task Wizard** and **Add Replication Task** screens.

{{< trueimage src="/images/SCALE/DataProtection/AdvancedAddReplicationTaskScheduleOptions.png" alt="Advanced Add Replication Task Schedule" id="Advanced Add Replication Task Schedule" >}}

{{< expand "Advanced Schedule Settings" "v" >}}
{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Run Automatically** | Starts this replication task immediately after the linked periodic snapshot task completes.  |
| **Schedule** | Defines when the task automatically runs when not selecting **Run Automatically**. Shows the **Frequency** and **Only Replicate Snapshots Matching Schedule** options. See **Schedule Presets** below for more info. |
| **Frequency** | Sets how often the task runs. Select a preset schedule or choose **Custom** to use the advanced scheduler and show the **Begin** and **End** options. Shows after selecting **Schedule**. |
| **Begin** | Sets the start of the hourly schedule range. Shows after selecting **Hourly** in **Frequency**. |
| **End** | Sets the end of the hourly schedule range. An in-progress task can continue to run past the defined time. Shows after selecting **Hourly** in **Frequency**. |
| **Only Replicate Snapshots Matching Schedule** | Sets the task to use the **Schedule** in place of the **Replicate Specific Snapshots** time frame. The **Schedule** values are read over the **Replicate Specific Snapshots** time frame. Shows after selecting **Schedule**. |
{{< /truetable >}}

{{< include file="/static/includes/SchedulePresetOptions.md" >}}

{{< expand "Advanced Scheduler" "v" >}}
{{< include file="/static/includes/AdvancedScheduler.md" >}}
{{< /expand >}}
{{< /expand >}}
