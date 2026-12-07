---
title: "Updating TrueNAS Enterprise HA"
description: "Provides instructions on how to update TrueNAS releases on Enterprise (HA) systems."
weight: 20
aliases:
  - /scaletutorials/systemsettings/updatehascale/
tags:
- update
- enterprise
- HA
keywords:
- enterprise storage solutions
- nas storage solutions
- software storage solutions
doctype: tutorial
---


{{< enterprise >}}
This procedure only applies to TrueNAS Enterprise (HA) systems.
If attempting to migrate from FreeBSD- to Linux-based TrueNAS versions, see [TrueNAS Migrations]({{< ref "MigratingFromCORE" >}}).

Installing, upgrading, or making some changes to TrueNAS on High Availability (HA) systems is complicated and should be guided by Enterprise-level support.
Contact TrueNAS Enterprise Support for assistance whenever attempting to install or make some changes to TrueNAS on Enterprise HA hardware.

{{< expand "Contacting Support" "v" >}}
{{< include file="/static/includes/iXsystemsSupportContact.md" >}}
{{< /expand >}}
{{< /enterprise >}}

## Updating Enterprise (HA) Systems

If the system does not have an administrative user account, [create the admin user]({{< ref "ManageUsers" >}}) as part of this procedure.

Take a screenshot of the license information found on the **Support** card on the **System > General Settings** screen. You use this to verify the license after the update.

We recommend saving a system debug before updating the system. The system config file is saved as part of the update process below. To save a debug file, go to **System > General Settings** and click **Save Debug**.

The system must be healthy and failover enabled before you start the update. The system should show an alert at the top of any screen, on the **Alerts** panel accessed from the top toolbar, and on the **Update** screen if there is a problem with the HA system or failover. If not healthy, TrueNAS does not show the option to update the system. Contact Support for more information on resolving issues with your TrueNAS system.

{{< hint type=important title="Disable SMB Stateful Failover before updating" >}}
If **Stateful Failover** is enabled in the SMB service configuration, TrueNAS blocks the update with an error.
Go to **System > Services**, click <i class="material-icons" aria-hidden="true" title="Configure">edit</i> **Configure** on the **SMB** row, expand **Advanced Settings**, and disable **Stateful Failover**. Re-enable it after both controllers are updated.
See [Enabling SMB Stateful Failover]({{< ref "AddManageSMBShares#enabling-smb-stateful-failover" >}}) for details.
{{< /hint >}}

To update your Enterprise (HA) system to the latest TrueNAS release, log into the TrueNAS UI using the virtual IP (VIP) address:

1. Check for updates.
   You can go to the main **Dashboard** and click **Check for Updates** on the **System Information** card for the active controller, or go to the **System > Update** screen.
   If an update is available for the profile specified in **Update Profile**, it shows on the **Update** screen.

   Click **Check for Updates** on the main **Dashboard** to go to the **System > Update** screen.

2. Review the update shown in the **Installed Version** section, then click **Install Update** in the **Update Available** section to proceed with the automatic installation.

   If manually installing from an image file, click **Install** to the right of **Manual Update**.
   
3. Save the password secret seed and configuration settings to a secure location.
   The **Save configuration settings** window opens.
   Leave **Export Password Secret Seed** selected, then click **Save Configuration**.
   The system downloads the file with sensitive system data. Keep this file in a secure location.

<div style="margin-left: 33px">{{< include file="/static/includes/SecretSeed.md" >}}</div>

   For automatic updates, after saving the configuration file and secret seed, a confirmation dialog opens.
   Click **Install** to begin the automatic update to both controllers.
   TrueNAS downloads the files to the active controller, then transfers them to the standby controller.

   If manually installing the update, after saving the config file and secret seed the **Manual Update** screen opens.
   Click **Choose File** on the **Manual Update** screen, use the file browser to select the <kbd>update</kbd> file downloaded to your system, then click **Apply Update** to start the update process.
   TrueNAS applies the update to the active controller first, and then sends it to the standby controller.

   The UI shows the progress for each controller separately, labeling them as active or standby.
   The standby controller reboots automatically and comes back online with the new version.
   The **Complete the Upgrade** dialog prompts you to fail over to the standby controller. Click **Close**.

4. Initiate the system failover from the main **Dashboard**. Click **Initiate Failover** on the standby controller **System Information** card.
   The system opens a warning dialog stating failover temporarily interrupts system services. Click **Failover** to begin the failover.

   The previously active controller restarts and finishes the update.
   When the update completes the previously active controller comes back online as the standby controller.
   
Log in to the UI (as described in the section below). Both controllers are now on the new version.

Remember to enable SMB stateful failover if your system has this feature and you disabled it before the update.

### Signing In after Failover

Sign in to the TrueNAS UI when the login screen shows. If using the root user to sign in and you have not created the full admin user, create the admin account (see step 2 below). If using admin, continue to the next step.

1. Verify the system license after the update. Go to **System > General Settings**.
   Verify the license information in the screenshot of the **Support** card you took before the update matches the information on the **Support** card after updating the system.

2. Verify the admin user settings. If not created, [create the admin user]({{< ref "ManageUsers" >}}) account now.
   
   Before adding a new admin user, create a dataset for home directories if you do not have one already set up.

   If editing an existing admin user, select the user on the **Credentials > Users** screen and click **Edit**.
   
   If you want the admin account to have the ability to execute `sudo` commands in an SSH session, set **Allow Access** to both **TrueNAS Access** and **SSH Access**, assign the new admin user the **Full Admin** role. 
   Add the SSH public key, enter and confirm the password, then go to **Sudo Commands** to set the option for sudo access you want to allow.
   
   Verify **Shell** is set to **zsh** if you want to give the admin user the ability to execute commands in **Shell**.

   To set a location where the admin user can save or browse files, and then select the dataset path in **Home Directory**.
   If set to the default **/nonexistent** files are not saved for this user.

   Click **Save** to create the user or save changes to the existing user.

3. Verify the admin user can log in to the UI.

   a. Log out of the UI.

   b. Enter the admin user credentials in the sign-in splash screen.
      If you cannot log in with the new admin account, log in as the root user again, select the user, fix the configuration, save it, log out, and try to log in with it again.

4. Disable the root user password after validating access to the TrueNAS UI using the admin credentials.
   Go to **Credentials > User**, select the root user, then click **Edit**. Select **Disable Password** and click **Save**.

Finish the update by saving your updated [system configuration file]({{< ref "SetUpBackUpSCALE" >}}) to a secure location and [create a new boot environment]({{< ref "ManageBootEnviron" >}}) to use as a restore point if it becomes necessary. Also save a new system debug file after completing the update. Having the debug saved before and after an update provides useful information if your system experiences problems related to the upgrade.
