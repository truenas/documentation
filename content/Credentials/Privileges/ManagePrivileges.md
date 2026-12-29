---
title: "Managing Privileges"
description: "Provides instructions on adding and managing groups privileges."
weight: 20
tags:
 - groups
keywords:
- enterprise storage solution
- nas storage 
doctype: tutorial
---


{{< hint type=warning >}}
Never modify the settings for the standard pre-defined privileges (listed below)! Changing these pre-defined roles can result in lost access to the UI!

Pre-defined TrueNAS privileges ares:

* **Read-Only Administrator** - Allows the user to view settings but not make changes in the UI.
* **Sharing Administrator** - Allows the user to create new shares and the share dataset.
* **Local Administrator** - Gives full control (read/write/execute permissions) to the user.
{{< /hint >}}

Active Directory can provision groups in TrueNAS or you can add new groups that you assign to users in AD.
After adding a group, verify or edit the privilege(s) granted to the users in the group.

## Adding a Privilege

{{< include file="/static/includes/AddPrivilege.md" >}}

## Adding Directory Service Groups to a Privilege

{{< enterprise >}}
Directory service groups on a privilege are available on Enterprise-licensed systems only.
Community systems without an Enterprise license do not show the **Directory Services Groups** field or the **Enable DS Authentication** prompt.
{{< /enterprise >}}

By default, directory service users have no UI or API access to TrueNAS.
To grant access, add the directory service group that contains the users to a privilege, and turn on directory service authentication.

Before you begin, join the system to a directory service such as Active Directory. See [Configuring Active Directory]({{< ref "ConfigAD" >}}) for instructions.
The directory service must be configured and not disabled for the **Enable DS Authentication** prompt to show.

1. Go to **Credentials > Privileges**.

2. Click **Add** to create a new privilege, or click the pencil icon on an existing privilege to open the **Edit Privilege** screen.
   Do not edit the predefined administrator privileges.

3. Click in the **Directory Services Groups** field and enter the name of the directory service group, including the domain. For example, *DOMAIN\groupname*. Select the group from the list or press <kbd>Enter</kbd>.
   TrueNAS checks that the group exists. If it does not exist, an error shows when you click **Save**.

4. If the **Enable DS Authentication** prompt shows, click **Enable DS Authentication**.
   The prompt shows when directory service authentication is off.
   TrueNAS turns on the option immediately, without saving the privilege. The button shows **Enabling...** and then the prompt closes.
   This is the same as enabling **Allow Directory Service users UI / API access** on the **System > Advanced Settings > Access Settings** screen.

5. Select the **Roles** to grant to the group members. To allow access to the **System > Shell** screen, select **Web Shell Access**.

6. Click **Save**.

Members of the directory service group can now sign in to the UI and use the API with the roles granted by the privilege.
To turn off access for all directory service users, clear **Allow Directory Service users UI / API access** on the **System > Advanced Settings > Access Settings** screen.
