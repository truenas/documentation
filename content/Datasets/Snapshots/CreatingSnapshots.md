---
title: "Creating Snapshots"
description: "Provides instructions on creating ZFS snapshots in TrueNAS."
weight: 10
aliases:
  - /scaletutorials/datasets/creatingsnapshots/
  - /scaletutorials/storage/snapshotsscale/
  - /scaletutorials/storage/datasets/creatingsnapshots/
tags: 
 - snapshots
 - backup
 - storage
keywords:
- nas storage solution
- enterprise storage solutions
- nas data storage
- backup and data protection
doctype: tutorial
---


{{< include file="/static/includes/SnapshotsIntroSnippet.md" >}}

Taking snapshots requires the system have all [pools]({{< ref "CreatingPools" >}}), [datasets]({{< ref "/Datasets/ManagingDatasets" >}}), and [zvols]({{< ref "AddManageZvols" >}}) already configured.

### Snapshot Retention and Troubleshooting Best Practices

Keep snapshot policies simple and predictable. For each protected dataset, define how often they need recovery points and how long they must remain available.

TrueNAS issues a warning when the system-wide snapshot count exceeds 10,000. For guidance on estimating the snapshot count a recurring task produces, see [Periodic Snapshot Task best practices]({{< ref "/DataProtection/PeriodicSnapshotTasks/AddingPeriodicSnapshotTasks.md#periodic-snapshot-task-best-practices" >}}).

## Creating a Snapshot

{{< hint type=note >}}
Consider making a [Periodic Snapshot Task]({{< ref "AddingPeriodicSnapshotTasks" >}}) to save time and create regular, fresh snapshots.
{{< /hint >}}

There are two ways to access snapshot creation:

### From the Data Protection Screen
To access the **Snapshots** screen, go to **Data Protection** > **Periodic Snapshot Tasks** and click the **Snapshots** button in the lower left corner of the widget.

{{< trueimage src="/images/SCALE/DataProtection/DataProtectSnapshotTasksSCALE.png" alt="Create a New Snapshot" id="Create a New Snapshot" >}}

Existing snapshots display as a list.

{{< trueimage src="/images/SCALE/DataProtection/SnapshotsListingSCALE1.png" alt="Snapshot Screen" id="Snapshot Screen" >}}

### From the Datasets Screen
From the **Datasets** screen select the dataset to snapshot, then click **Create Snapshot** on the **Data Protection** widget.

{{< trueimage src="/images/SCALE/Storage/StorageSnapshotsListedContentSCALE.png" alt="Manage Snapshots" id="Manage Snapshots" >}}

If you click **Create Snapshot** the **Snapshots** screen opens filtered for the selected dataset.
Clear the dataset from the search field to see all snapshots.

You can also click the **Manage Snapshots** link on the **Data Protection** widget to open the **Snapshots** screen.

![StorageSnapshotsListedContentSCALE](/images/SCALE/Storage/StorageSnapshotsListedContentSCALE.png "Manage Snapshots") 

1. Click **Add** at the top right of the screen to open the **Add Snapshot** screen.
    
   {{< trueimage src="/images/SCALE/Datasets/AddSnapshotSCALE1.png" alt="Add a New Snapshot" id="Add a New Snapshot" >}}

2. Select a dataset or zvol from the **Dataset** dropdown list.

3. Accept the name suggested by the TrueNAS software in the **Name** field or enter any custom string to override the suggested name.

4. (Optional) Select an option from  the **Naming Schema** dropdown list that the TrueNAS software populated with existing periodic snapshot task schemas.
   If you select an option, TrueNAS generates a name for the snapshot using that naming schema from the selected periodic snapshot and replicates that snapshot.

   You cannot enter a value in both **Naming Schema** and in **Name** as selecting or entering a value in **Naming Schema** populates the other field.

5. (Optional) Select **Recursive** to include child datasets with the snapshot.

6. Click **Save** to create the snapshot.

## Snapshot Best Practices and Troubleshooting

### Best Practices

Keep snapshot policies simple and predictable. For each protected dataset, define how often it needs recovery points and how long they must remain available.

TrueNAS issues a warning when the system-wide snapshot count exceeds 10,000. For guidance on estimating the number of snapshots a periodic snapshot task produces, see [Periodic Snapshot Task best practices]({{< ref "/DataProtection/PeriodicSnapshotTasks/AddingPeriodicSnapshotTasks.md#periodic-snapshot-task-best-practices" >}}).

### Troubleshooting a High Snapshot Count

1. Go to **Data Protection > Periodic Snapshot Tasks** and click **Snapshots**, or click **Manage Snapshots** on the **Data Protection** widget on the **Datasets** screen.
   The **Snapshots** screen displays the list of snapshots.

2. Search by dataset name and review the snapshot names to find the datasets and naming schemas that produce the most snapshots.

3. Compare those snapshot names to the **Naming Schema** of each task on the **Periodic Snapshot Tasks** widget.
   Snapshots that match no task naming schema are not managed by a task and do not expire automatically.

4. Before you delete any snapshots, confirm that no replication task, hold, or clone depends on them.

{{< hint type=warning >}}
Do not shorten required retention or bulk-delete snapshots only to clear the warning. Fix the task settings or the unmanaged snapshots that cause the growth.
{{< /hint >}}

{{<include file="/static/includes/addcolumnorganizer.md">}}
