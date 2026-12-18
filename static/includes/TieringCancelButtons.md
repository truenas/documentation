&NewLine;

{{< hint type=important >}}
Clicking **Apply** on the **Change Storage Tier** dialog changes the storage tier immediately.
**Cancel** closes the dialog without applying a change, but it cannot undo a tier change after you click **Apply** because the request has already gone to the server.

If you select **Move existing data**, TrueNAS starts a data migration job after you click **Apply**. While a migration job exists, a migration status appears next to **Storage Tier**. Click it to open the **Data Migration** dialog.

**Cancel** on the **Data Migration** dialog only shows while the migration is running or queued. Clicking **Cancel** stops the data transfer, but the storage tier stays changed and data already moved stays in place.
{{< /hint >}}