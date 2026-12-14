---
title: "Adding Periodic Snapshot Tasks"
description: "Provides instructions on creating periodic snapshot tasks in TrueNAS."
weight: 20
aliases:
  - /scaletutorials/dataprotection/periodicsnapshottasksscale/
tags:
- snapshots
- replication
keywords:
- enterprise data storage 
- nas data storage
- data protection
- data backup and recovery
doctype: tutorial
---


Periodic snapshot tasks allow you to schedule creating read-only versions of pools and datasets at a given point in time. You can also access VMware snapshot integration and TrueNAS storage snapshots from the **Periodic Snapshot Tasks** widget.

{{< expand "How should I use snapshots?" "v" >}}
Snapshots do not make copies of the data so creating one is quick and if little data changed, they take very little space.
It is common to take frequent snapshots as soon as every 15 minutes, even for large and active pools.
A snapshot where no files changed takes no storage space, but as files changes happen, the snapshot size changes to reflect the size of the changes.
In the same way as all pool data, after deleting the last reference to the data you recover the space.

Snapshots keep a history of files, providing a way to recover an older copy or even a deleted file.
For this reason, many administrators take snapshots often, store them for a period of time, and store them on another system, typically using the **Replication Tasks** function.
Such a strategy allows the administrator to roll the system back to a specific point in time.
If there is a catastrophic loss, an off-site snapshot can restore data up to the time of the last snapshot.
{{< /expand >}}

## Creating a Periodic Snapshot Task

Create the required datasets or zvols before creating a snapshot task.

Go to **Data Protection > Periodic Snapshot Tasks** and click **Add**.

![AddPeriodicSnapshotTaskScreen](/images/SCALE/DataProtection/AddPeriodicSnapshotTaskScreen.png "Add Periodic Snapshot Task")

First, choose the dataset (or zvol) to schedule as a regular backup with snapshots, and how long to store the snapshots.

Next, define the task **Schedule**.
If you need a specific schedule, choose **Custom** and use the [Advanced Scheduler](#using-the-advanced-scheduler) section below.

Configure the remaining options for your use case. 
For help with [naming schema](#using-naming-schemas) and [lifetime](#setting-snapshot-lifetimes) settings refer to the sections below.

Click **Save** to save this task and add it to the list in **Data Protection > Periodic Snapshot Tasks**.

You can find any snapshots taken using this task in **Storage > Snapshots**.

To check the log for a saved snapshot schedule, go to **Data Protection > Periodic Snapshot Tasks** and click on the task. The **Edit Periodic Snapshot Tasks** screen displays where you can modify any settings for the task.

### Using the Advanced Scheduler
{{< expand "Advanced Scheduler" "v" >}}
{{< include file="/static/includes/SCALEAdvancedScheduler.md" >}}
{{< /expand >}}

### Using Naming Schemas

The **Naming Schema** determines how automated snapshot names generate.
A valid schema requires the *%Y* (year), *%m* (month), *%d* (day), *%H* (hour), and *%M* (minute) time strings. However, you can add more identifiers to the schema using any identifiers from the Python [strptime function](https://docs.python.org/3/library/datetime.html#strftime-and-strptime-behavior).

{{< hint type=important >}}
For **Periodic Snapshot Tasks** used to set up a replication task with the **Replication Task** function:

You can use custom naming schema for full backup replication tasks. If you are going to use the snapshot for an incremental replication task, use the default naming schema.
{{< /hint >}}

This uses some letters differently from POSIX (Unix) time functions.
For example, including `%z` (time zone) ensures that snapshots do not have naming conflicts when daylight time starts and ends, and *%S* (second) adds finer time granularity.

Examples: 

{{< truetable >}}
| Naming Scheme | Snapshot Names Look Like |
|---------------|--------------------------|
| replicationsnaps-1wklife-%Y%m%d_%H:%M | `replicationsnaps-1wklife-20210120_00:00`, `replicationsnaps-1wklife-20210120_06:00` |
| autosnap_%Y.%m.%d-%H.%M.%S-%z | `autosnap_2021.01.20-00.00.00-EST`, `autosnap_2021.01.20-06.00.00-EST` |
{{< /truetable >}}

{{< hint type=important >}}
When referencing snapshots from a Windows computer, avoid using characters like colon (:) that are invalid in a Windows file path.
Some applications limit filename or path length, and there might be limitations related to spaces and other characters.
Always consider future uses and ensure the name given to a periodic snapshot is acceptable.
{{< /hint >}}

{{< include file="/static/includes/FilesystemNameLengthNote.md" >}}

### Setting Snapshot Lifetimes

A snapshot lifetime value defines how long the snapshot schedule ignores that snapshot when it looks for obsolete snapshots to remove.
For example, defining a lifetime of two weeks on a snapshot created after a weekly snapshot schedule runs can cause TrueNAS to delete that snapshot three weeks later.
This is because the snapshot has a timestamp and defined lifetime that preserves the snapshot until the next time the scheduled snapshot task runs.

TrueNAS also preserves snapshots when at least one periodic task requires it.
For example, you have two schedules created where one schedule takes a snapshot every hour and keeps them for a week. The other schedule takes a snapshot every day and keeps them for 3 years.
Each has an hourly snapshot taken.
After a week, snapshots created at *01.00* through *23.00* get deleted, but you keep snapshots timed at *00.00* because they are necessary for the second periodic task. 
These snapshots get destroyed at the end of 3 years.

## Periodic Snapshot Task Best Practices

Keep task settings simple and predictable. For each protected dataset, define how often it needs recovery points and how long they must remain available. Then set the task **Schedule** and **Snapshot Lifetime** to match.

* Use Default Naming Schemas
  - Use the default **Naming Schema**, *auto-%Y-%m-%d_%H-%M*, unless a custom schema serves a specific operational need. Keep the schema consistent, because TrueNAS uses it to identify which snapshots to retain and replicate.
  - Avoid embedding retention periods such as *7day* or *monthly* in the **Naming Schema**. These labels do not control expiration and can become misleading if the task **Snapshot Lifetime** or **Schedule** changes. Use the task configuration to define frequency and retention.

### Plan for Recursive Snapshot Counts
  - Each child dataset or zvol receives a separate snapshot. 
    Estimate the total as covered datasets multiplied by retained recovery points, plus other snapshots and headroom. Budget overlapping tasks together.
    
    For example, a recursive task covering 400 datasets and zvols, including the selected parent, with one daily snapshot retained for 30 days produces approximately 12,000 snapshots. Retaining 14 daily recovery points instead produces approximately 5,600, leaving room for other snapshots and future growth. TrueNAS issues a warning when the system-wide snapshot count exceeds 10,000.

### Understand Overlapping Tasks
  - When periodic snapshot tasks cover the same dataset and generate the same snapshot name at an overlapping scheduled time, they share one snapshot.
    That snapshot remains protected until all applicable task retention periods have expired. Different naming schemas can generate separate snapshots at the same scheduled time, increasing the total snapshot count.

### Review Existing Snapshots
  - Review existing snapshots first. Changes to the **Naming Schema**, **Schedule**, **Dataset**, **Recursive**, or **Exclude** settings can affect which existing snapshots the task manages. 
  - Changing **Snapshot Lifetime** can affect how long the system retains those snapshots. Review the effect on existing snapshots and preserve their original removal dates when appropriate.

### Verify New Task Settings
  - Creating a new task does not automatically transfer management of existing snapshots. Verify that the new task settings match the snapshots you intend it to manage.

For help with a high snapshot count, see [Troubleshooting a High Snapshot Count]({{< ref "/Datasets/Snapshots/CreatingSnapshots.md#troubleshooting-a-high-snapshot-count" >}})
