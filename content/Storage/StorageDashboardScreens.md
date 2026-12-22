---
title: "Storage Dashboard Screens"
description: "Provides information on the Storage Dashboard cards and options for pools, devices, and disks listed on this screen."
weight: 50 
aliases:
  - /scaleuireference/storage/pools/
  - /scaleclireference/storage/
  - /scaleclireference/storage/clifilesystem-storage/
  - /scaleuireference/storage/storagedashboardscreen/
  - /scaleclireference/storage/cliresilver/
  - /scaleclireference/storage/cliscrub/
tags:
- pools
- storage
- scrub
- storage provisioning
doctype: reference
---


The **Storage Dashboard** screen allows users to configure and manage storage resources such as pools (VDEVs) and disks.
The dashboard cards organize functions related to storage resources.

## No Pools Screen

The **No Pools** screen displays before you add the first pool.

{{< trueimage src="/images/SCALE/Storage/StorageDashboardNoPools.png" alt="Storage Dashboard without Pools" id="Storage Dashboard without Pools" >}}

The **Create Pool** button in the center of the screen opens the **[Pool Creation Wizard]({{< ref "PoolCreationWizardScreen" >}})** screen.

## Storage Dashboard

After adding pools, the dashboard shows the [pool cards](#pool-cards), the **Upgrade** and **Disconnect** buttons, and a <span class="material-icons">more_vert</span> dropdown menu with more options: **Expand Pool** and **AutoTrim**.

{{< trueimage src="/images/SCALE/Storage/StorageDashboardWithPool.png" alt="Storage Dashboard with Pools" id="Storage Dashboard with Pools" >}}

The buttons at the top right of the **Storage Dashboard** screen provide access to pool and disk functions:

* {{< expand "Import Pool" "v" >}}

**Import Pool** opens the **Import Pool** screen.

{{< trueimage src="/images/SCALE/Storage/ImportPoolScreen.png" alt="Import Pool Screen" id="Import Pool Screen" >}}

**Pool** specifies the name of the pool to import. It shows a dropdown list of ZFS storage pools previously created and stored on disks connected to the TrueNAS system.
TrueNAS detects these as present on the system but not yet connected in TrueNAS.

**Import** starts connecting to the specified pool and bringing it into TrueNAS.
When the pool has SED disks, it shows a warning about the locked disks.

{{< include file="/static/includes/SEDEnterpriseAdmonition.md" >}}

{{< trueimage src="/images/SCALE/Storage/ImportPoolwithSEDDisks.png" alt="Import Pool with SED Disks" id="Import Pool with SED Disks" >}}

**Unlock** initiates the unlock process for the SED disks to make the data on them accessible after import, and it shows the **Global SED Password** and **Individual Disk Passwords (Optional)** fields, the **Add Disk Exceptions** option, and shows the **Unlock Disks** button at the bottom of the screen.

**Skip** on the **Import Pool** screen to the left of **Unlock** allows you to bypass unlocking SED disks and proceed with importing the pool.

{{< trueimage src="/images/SCALE/Storage/UnlockDiskOnImportPoolScreen.png" alt="Unlocking SED Disks" id="Unlocking SED Disks" >}}

**Skip** to the left of **Unlock Disks** allows you to exit out of the unlocking SEDs and proceed with the pool import.

**Unlock Disks** proceeds with unlocking the SED disks associated with the pool being imported.

{{< trueimage src="/images/SCALE/Storage/ImportPoolScreenAddDiskExceptions.png" alt="Add Disk Excemptions" id="Add Disk Exceptions" >}}

**Add Disk Exception** overrides the global SED password for the added disk(s). Clicking this button expands to show the **Disk Name** and **Password** fields.
The **x**  icon for an added exception is the **Remove disk exception** function.It removes the disk exception fields and activates the **Unlock Disks** button.

**Unlock Disks** unlocks the disks with the password entered in **Global SED Password**.

**Update global settings (applies to all disks/pools)** indicates the password is saved to the system configuration for future use with these disks. This option is selected by default.

For more information on SED disks, see [Managing Self-Encrypting Drives (SED)]({{< ref "/Storage/Disks/SED.md" >}}), the **Unlock SED Dialog** content in the [Disks Screen]({{< ref "DisksScreen.md" >}}), and **Self-Encrypting Drive** in the [Advanced Settings Screen]({{< ref "AdvancedSettingsScreen.md" >}}) articles.
{{< /expand >}}

* **Disks** opens the **[Disks]({{< ref "DisksScreen" >}})** screen.

* {{< expand "Tiering" "v" >}}
{{< enterprise >}}
{{< hint type=Important title="License Required" >}}
**Tiering** is a licensed feature. The **Support** card on the **General Settings** screen shows licensed features on the TrueNAS system and must include **ZFS Tiering** to enable this feature.
{{< /hint >}}

**Tiering** opens the **Tiering** screen.

{{< trueimage src="/images/SCALE/Storage/TieringScreen.png" alt="TieringScreen" id="TieringScreen" >}}

**Enable** activates tiering for shared datasets.

**Max Concurrent Jobs** sets a limit to the maximum number (from 1 to 10) of tier migration jobs that can run simultaneously. TrueNAS queues additional jobs and starts them as running jobs complete.

**Max Used Percentage** sets the dataset capacity (between 70% and 95%) at which migration jobs abort. This setting guards against filling the pool when the job copy-on-write activity expands allocated space.

**Save** enables the tiering feature, adds the **Storage Tier** column to the **Shares > SMB** and **Shares > NFS** screens, and adds **Change Storage Tier** to the list of menu options fore each SMB, NFS, or WebShare, and the **Datasets > Details** cards for datasets configured for tiering show the **Storage Tier: Performance Change** option.

{{< hint type=caution title="Shares are locked to a single dataset" >}}
When tiering is on, SMB shares and WebShares stop following nested datasets. Each share exposes only its own dataset, and any child datasets under it are no longer visible to clients through that share. Create a separate share for each dataset you want to expose.
{{< /hint >}}

See [Storage Tiering]({{< ref "StorageTiering.md" >}}) for more information on other tiering screens, and setting up or managing tiering.
{{< /enterprise >}}
{{< /expand >}}

* **Create Pool** opens the **[Pool Creation Wizard]({{< ref "PoolCreationWizardScreen" >}})**.

* {{< expand "Disconnect Button" "v" >}}
**Disconnect** opens a **Disconnect Pool: *poolname*** window with two options: **Export Pool** and **Delete Pool**.
Each option changes what shows in this window.

The **Disconnect Pool** window shows a different warning statement below the delete and export options.
The **Delete Pool** warning states all data is deleted from the pool, and instructs users to back up critical data before deleting the pool.
The **Export Pool** warning states you lose access to data in the exported pool until you import the pool, and instructs users to back up critical data before exporting the pool.

Expand the **System dataset will be moved off this pool** message to show the full statement about the system dataset.

{{< hint type=important >}}
Exporting/deleting can be a destructive process!
Back up all data before performing this operation. You might not be able to recover data lost through this operation.
{{< /hint >}}

<div style="display: flex; gap: 20px; justify-content: center; flex-wrap: wrap;">
  <figure style="margin: 0; flex: 1; max-width: 600px; text-align: center;">
    <img src="/images/SCALE/Storage/Diconnect-DeletePoolWindow.png" alt="Disconnect Delete Pool Window" style="width: 100%; height: auto; display: block;">
    <figcaption style="margin-top: 8px; font-style: bold; color: #555; text-align: left;">
      <b>Figure 3: Disconnect Delete Pool Window</b>
    </figcaption>
  </figure>

  <figure style="margin: 0; flex: 1; max-width: 600px; text-align: center;">
    <img src="/images/SCALE/Storage/Disconnect-ExportPoolWindow.png" alt="Disconnect Export Pool Window" style="width: 100%; height: auto; display: block;">
    <figcaption style="margin-top: 8px; font-style: bold; color: #555; text-align: left;">
      <b>Figure 4: Disconnect Export Pool Window</b>
    </figcaption>
  </figure>
</div>

The **Remove all related configurations** and **Confirm Delete Pool** shows at the bottom of the window after selecting **Delete Pool**.
The text field below shows after selecting the **Remove all related configuration** option.
This field accepts typed or copy/paste of the pool name.

**Deleted Saved Configurations from TrueNAS** and **Confirm Export Pool** shows at the bottom of the window after selecting **Export Pool**.
A text field below these options shows after selecting **Confirm Export Pool**.
This field accepts typed or copy/paste of the pool name.

**Disconnect** activates after entering the pool name in the confirmation field.

Disks in an exported pool become available for use in a new pool but remain marked as used by an exported pool.
If you select a disk used by an exported pool for use in a new pool, the system displays a warning message about the disk.

A status window shows progress. When complete, a final dialog states that the export/disconnect completed successfully.
{{< /expand >}}

* {{< expand "Expand Pool" "v" >}}
Select **Expand Pool** on the <span class="material-icons">more_vert</span> dropdown menu to increase the pool size to match all available disk space.
Users with pools using virtual disks use this option to resize these virtual disks apart from TrueNAS.

{{< trueimage src="/images/SCALE/Storage/ExpandPoolDialog.png" alt="Expand Pool Dialog" id="Expand Pool Dialog" >}}

**Confirm** activates the **Continue** button.
 {{< /expand >}}

* {{< expand "AutoTrim" "v" >}}

The **Auto TRIM** option on the <span class="material-icons">more_vert</span> dropdown menu opens the **AutoTRIM** dialog.
The **ZFS Health** card shows whether this function is set to on.

{{< trueimage src="/images/SCALE/Storage/PoolOptionsAutoTRIM.png" alt="Pool Option AutoTRIM" id="Pool Option AutoTRIM" >}}

When enabled, **Auto TRIM** allows TrueNAS to periodically review data blocks and identify which empty blocks of obsolete blocks it can delete.
Leave unselected to incorporate day block overwrites when a device write is started (default).
Select **Confirm** to activate **Save**.

{{< hint type=note title="Auto TRIM Recommendations" >}}
Auto TRIM is disabled by default because it can affect pool performance on some systems.
On newer NVMe platforms, enabling **Auto TRIM** is usually recommended.
{{< /hint >}}

{{< enterprise >}}
TrueNAS Enterprise customers should contact TrueNAS Support before changing the **Auto TRIM** setting.

{{< expand "Contacting Support" "v" >}}
{{< include file="/static/includes/iXsystemsSupportContact.md" >}}
{{< /expand >}}
{{< /enterprise >}}

For more details about TRIM in ZFS, see the `autotrim` property description in [zpool.8](https://zfsonlinux.org/manpages/0.8.1/man8/zpool.8.html).
  {{< /expand >}}

* {{< expand "Upgrade" "v" >}}

The **Storage Dashboard** shows the **Upgrade** button for existing pools after an upgrade to a new TrueNAS release that includes new [OpenZFS feature flags]({{< ref "VersionNotes.md#component-versions" >}}).
Newly created pools are always up-to-date with the OpenZFS feature flags in the installed TrueNAS release.

{{< include file="/static/includes/UpgradePools.md" >}}

{{< trueimage src="/images/SCALE/Storage/StorageDashboardUpgradPoolConfirmation.png" alt="Upgrade Pool Dialog" id="Upgrade Pool Dialog" >}}

The upgrade only takes a few seconds and is non-disruptive. However, it is best to upgrade when the pool is not in heavy use.

The upgrade process suspends I/O for a short period but is nearly instantaneous on a quiet pool.

It is not necessary to stop any sharing services to upgrade the pool.
{{< /expand >}}

## Storage Dashboard Cards

After adding a pool, the screen displays storage and pool cards.

The set of four pool cards and the **Export/Disconnect** and **Expand** buttons show for each pool created on the system.

Each set of pool cards provides access to screens for disks, datasets, VDEVs, snapshots, quotas, and pool ZFS functions for the pool.
For example, **Manage Devices** on the **Topology** card opens the **Devices** screen with the VDEVs configured for only that pool.

### Unassigned Disks and Disks with exported pools Cards

The **Unassigned Disks** card at the top of the **Storage Dashboard** shows when disks are available to add to a new or existing pool.
If the system has disks available and that are associated with exported pools, the **Disks with exported pools** shows instead.
The number of available disks shows, and the **Add to Pool** button.
The pool with the system dataset, and the state of the pool, shows in the dialog.

**Add to Pool** opens a window with two options:
* **New Pool**
* **Existing Pool**

**Existing Pool** shows the **Existing Pool** dropdown list of pools on the system.

**Add Disks** opens the **Pool Creation Wizard** when **New Pool** is selected. It opens the **Add VDEVs to Pool** wizard when **Existing Pool** is selected.
The **Storage** link in the breadcrumb at the top of the screen returns you to the **Storage Dashboard** to cancel adding to a new or existing pool.

If you attempt to use a disk assigned in an exported pool, a warning message prompts you to select a different disk.

To see information on each disk on the system, click **View Disks** on the **[Disk health](#disk-health-card)** card

{{< trueimage src="/images/SCALE/Storage/StorageDashboardUnassignedDisksWidget.png" alt="Unassigned Disks Card" id="Unassigned Disks Card" >}}

* {{< expand "Add To Pool Window" "v" >}}
**Add to Pool** on the **Unassigned Disks** card opens the **Add to Pool** window.
It displays the number of unassigned disks and provides the option to assign these disks to a new or existing pool.

{{< trueimage src="/images/SCALE/Storage/AddToPoolWindow.png" alt="Add To Pool" id="Add To Pool New Pool" >}}

The **Add To Pool** window has three radio buttons:

* **New Pool** opens the **Pool Creation Wizard**.
* **Existing Pool** shows the **Existing Pool** dropdown list of available pool options.
* **Existing Pool (Legacy)** adds the **Existing Pool** dropdown list of available pool options.

{{< trueimage src="/images/SCALE/Storage/AddToPoolExistingPool.png" alt="Add To Existing Pool" id="Add To Existing Pool" >}}

{{< trueimage src="/images/SCALE/Storage/AddToPoolExistingPoolLegacy.png" alt="Add To Existing Pool (Legacy)" id="Add To Existing Pool (Legacy)" >}}

**Add Disks** opens the **Pool Manager** screen if the existing pool was created with the **Pool Manager**, otherwise it opens the **Pool Creation Wizard**.
If you select **New Pool**, **Add Disks** opens the **Pool Creation Wizard** screen.
 {{< /expand >}}

### VDEVs Card

The **VDEVs** card shows information on the VDEVs configured on the system and the status of the pool.

The card lists each VDEV type (data, metadata, log, cache, spare, and dedup) associated with the pool.
A **Data VDEV** includes the data type (stripe, mirror, RAID, or mixed configuration), the number of disks (**wide**), and the storage capacity of that VDEV.

{{< trueimage src="/images/SCALE/Storage/StorageDashboardVDEVWidget.png" alt="VDEVs Card" id="VDEVs Card" >}}

**View VDEVs** opens the **[VDEVs]({{< ref "VDEVScreens" >}})** screen where you can add or manage existing VDEVs.

#### Status Indicators

Each pool card includes a color-coded icon just to the right of the header, near the VDEV lists to indicate the state of the pool VDEV, or near disks in the VDEV. Possible states are:
* Green circle with checkmark for a **Healthy**
* Orange circle with an exclamation mark for **No Redundancy** or **Pool is Unhealthy**
* Red circle with an x for **Pool is not Healthy**

This same information displays on the main **Dashboard** on the **Storage** card and a pool card.

### Usage Card

The **Usage** card shows information on the pool space datasets consumed and the status of pool usage.

The card includes a color-coded donut chart that illustrates the percentage of space the pool uses.
Blue indicates space usage in the 0-80% range, and red indicates anything above 80%.
A warning message displays below the donut graph when usage exceeds 80%.

**Usable Capacity** details pool space statistics by **Used** and **Available**.

{{< trueimage src="/images/SCALE/Storage/StorageDashboardUsageWidget.png" alt="Usage Card" id="Usage Card" >}}

**View Disk Reports** opens the pool usage reports for the selected pool.

{{< hint type=note >}}
Large (>1 petabyte) systems could report storage numbers inaccurately.
Storage configurations with more than 9,007,199,254,740,992 bytes round to the last 4 digits.
For example, a system with 18,446,744,073,709,551,615 bytes reports the number as 18,446,744,073,709,552,000 bytes.
{{< /hint >}}

**View Datasets** opens the **[Datasets]({{< ref "/Datasets" >}})** screen.

### Storage Health Card

The **Storage Health** card shows health-of-the-pool information.

Possible card details include:
* Pool status shows the pool status as** Online, no errors** or **Offline**, **Degraded no errors**.
* **Scheduled Scrub** shows the time based on a 24-hour clock and frequency of a scheduled scrub (the day the task runs).
* **Auto TRIM** shows when the auto trim feature is on or off.
* **Last Scan** shows the date and time of the last completed scrub.
* **Last Scan Errors** shows the number of errors detected during the last scrub.
* **Last Scan Duration** shows the time, in minutes and seconds, that the last scrub ran.
* **Deduplication Table** only shows if a dedup VDEV is added to the pool. Shows the size of the deduplication table.

{{< trueimage src="/images/SCALE/Storage/StorageDashboardDiskHealthWidget.png" alt="Storage Health Card" id="Storage Health Card" >}}

**Scrub Now** opens the **Scrub Pool** dialog. **Start Scrub** in the **Scrub Pool** dialog runs a check on the data integrity of the pool.
Scrubs identify data integrity problems, detect silent data corruptions caused by transient hardware issues, and provide early disk failure alerts.

**Configure** opens the **Configure Scheduled Scrub** screen.

**Prune** and **Set Quota** only show if the pool has a dedup VDEV and it contains duplicated files in the pool.

#### Configure Scheduled Scrub Screen

The **Configure Scheduled Scrub** screen sets a schedule for TrueNAS to run a scrub operation.

{{< trueimage src="/images/SCALE/Storage/ConfigureScheduledScrubScreen.png" alt="Configure Scheduled Scrub Screen" id="Configure Scheduled Scrub Screen" >}}

A scrub is a data integrity check of your pool.
Scrubs identify data integrity problems, detect silent data corruptions caused by transient hardware issues, and provide early disk failure alerts.
By default, TrueNAS automatically checks every pool to verify it is on a recurring scrub schedule.
If TrueNAS detects problems during the scrub, it corrects them automatically or generates an [alert]({{< ref "AlertSettingsScreen" >}}).

**Enabled** shows the schedule information on the **Storage Health** dashboard as the value for **Scheduled Scrub**.
When disabled, **Scheduled Scrub** changes to **Not Set** and shows the **Schedule** link. **Schedule** opens the **Configure Scheduled Scrub** screen.

**Schedule** shows a dropdown list of schedule options:
* **Hourly**, which runs the scrub at the start of each hour.
* **Daily**, which runs a scrub at **00:00** on the 24-hour clock.
  This is the time period where system processes and demands are likely at the lowest point, and where it reduces the drain on system resources.
* **Weekly**, which runs the scrub on Sundays at **00:00** for the same reason as with the **Daily** option.
* **Monthly**, which runs on the first day of the month at **00:00**.
* **Custom**, which runs at 12.00 AM, only on Sunday.
** **Create**, which opens the custom schedule window where you can select the frequency (how often it runs), time (in hours and minutes), start or finish times, and set a time zone.

**Threshold Days** sets the days before a completed scrub is allowed  to run again.
This controls the task schedule.
For example, scheduling a scrub to run daily and setting threshold days to *7* means the scrub attempts to run daily.
When the scrub is successful, it continues to check daily but does not run again until *seven* days have elapsed.
Using a multiple of *seven* ensures the scrub always occurs on the same weekday.

**Save** sets the schedule and adds the time and frequency to the **Storage Health** card.

{{< hint type=note >}}
Starting in TrueNAS 25.10, resilver priority settings are now located in **System Settings > Advanced Settings** on the **Storage** card.
{{< /hint >}}

#### Prune Deduplication Table Dialog

The **Prune Deduplication Table** dialog shows pruning measurement options the system should use when pruning the deduplication table (DDT).
Options are **Percentage** and **Age**.

**Percentage** shows a slider to set the size (maximum amount of storage) percentage threshold the DDT is filled before it reaches the maximum size.
 When reached, the system prunes the table.

 {{< trueimage src="/images/SCALE/Storage/DedupPruneDialog.png" alt="Prune Deduplication Table - Percentage" id="Prune Deduplication Table - Percentage" >}}

**Age** shows the **Age (in days)** field where you enter the number of days between pruning processes the system waits before automatically pruning the DDT.

 {{< trueimage src="/images/SCALE/Storage/DedupPruneDialogAge.png" alt="Prune Deduplication Table - Age" id="Prune Deduplication Table - Age" >}}

#### Deduplication Qutoa Dialog

The **Deduplication Quota for *poolname*** shows the **Quota** dropdown list with three options for setting the maximum size limit the deduplication table can reach.

**Auto** is the default option, which allows the system to set the quota and the size of a dedicated dedup VDEV.
This property works for both legacy and fast dedup tables.

{{< trueimage src="/images/SCALE/Storage/DedupQutoaDialog.png" alt="Deduplication Quota for Pool Dialog" id="Prune Deduplication Table Dialog" >}}

**Custom** shows the **Custom Qutoa** field where you enter the maximum size of the DDT (quota).

{{< trueimage src="/images/SCALE/Storage/DedupQutoaDialogCustom.png" alt="Deduplication Quota for Pool - Custom" id="Prune Deduplication Table - Custom" >}}

**None** disables the quota.

### Disk Health Card

The **Disk Health** card shows information on the health of the disks in a pool.

{{< trueimage src="/images/SCALE/Storage/StorageDashboardDiskHealthWidget.png" alt="Disk Health Card" id="Disk Health Card" >}}

The disk health details include:
* Disk temperature-related alerts
* Highest Temperature
* Lowest Temperature
* Average Disk Temperature

TrueNAS complies with SAS/SATA specifications and reports temperatures in Celsius. TrueNAS converts Kelvin to Celsius

**View Disks** opens the **Storage > [Disk]({{< ref "DisksScreen" >}})** screen.

**View Reports** opens the **Report** screen for the disks in the selected pool.

<div class="noprint">

## Section Contents

{{< children depth="2" description="true" >}}

</div>
