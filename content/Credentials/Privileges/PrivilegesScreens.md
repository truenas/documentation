---
title: "Privileges Screens"
description: "Provides information on the Privileges screens and settings."
weight: 50
tags:
 - privileges
 - roles
doctype: reference
---

## Privileges Screen

{{< hint type="warning" title="Do Not Edit Predefined Admin Roles" >}}
Do not edit the existing predefined administrator roles (Full Control Admin, Readonly Admin, and Sharing Admin)!
Editing an unrestricted administrator account privilege can result in lost access to the system!
{{< /hint >}}

The **Privileges** screen shows pre-defined and user-configured roles defined on the system.
The **Privileges** screens show the default administrator groups and roles and define customized groupings of roles for different local or directory service-imported account groups.

{{< trueimage src="/images/SCALE/Credentials/PrivilegesScreen.png" alt="Privileges Screen" id="Privileges Screen" >}}

The table shows the **Name**, **Roles**, **Local Groups**, **DS Groups**, and **Web Shell Access** for each privilege.
The **Local Groups** and **DS Groups** columns show the number of groups assigned to the privilege.

### Add and Edit Privilege Screens {id="privilege_add"}

The new and edit privilege screens show the same settings but not all settings are editable.

{{< enterprise >}}
The **Directory Services Groups** field and the **Enable DS Authentication** prompt show only on Enterprise-licensed systems. Community systems without an Enterprise license show the **Local Groups** field only.

To give directory service users access to the UI and API, join a directory service such as Active Directory, add the directory service groups to a privilege, and turn on directory service authentication.
You can turn on directory service authentication from the [**Enable DS Authentication**](#enable-ds-authentication) prompt on this screen, or enable **Allow Directory Service users UI / API access** on **System > Advanced Settings > Access**.
See [Allowing Directory Service Users to Access the UI]({{< ref "advanced/#allowing-directory-service-users-to-access-the-ui" >}}) for more information.
{{< /enterprise >}}

{{< trueimage src="/images/SCALE/Credentials/AddNewPrivilegeScreen.png" alt="New Privilege Screen" id="New Privilege Screen" >}}

**Add** opens the **New Privilege** screen. 
The <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="currentColor" d="M20.71 7.04c.39-.39.39-1.04 0-1.41l-2.34-2.34c-.37-.39-1.02-.39-1.41 0l-1.84 1.83l3.75 3.75M3 17.25V21h3.75L17.81 9.93l-3.75-3.75z"/></svg> **Edit** icon opens the **Edit Privilege** screen for the selected privilege.

{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Name** | Assigns the name entered to a new privilege. Names can include the dash (-) or underscore(_) special characters, and upper and lowercase alphanumeric characters. Enter a descriptive name for the privilege. **Name** shows on the **Edit Privilege** screen but is not editable. |
| **Local Groups** | Shows a list of local groups configured on the system. Select a group from the dropdown list after clicking in the field. The privilege is applied to the selected group(s). Click the **x** next to a group name to remove the group from the privilege. |
| **Directory Services Groups** | Shows on Enterprise-licensed systems only. Enter the name of a group provided by the configured directory service, for example an Active Directory group, in the format *DOMAIN\groupname*. TrueNAS checks that the group exists. The privilege is applied to the users in the selected group(s). When the privilege has a directory service group and directory service authentication is off, the [**Enable DS Authentication**](#enable-ds-authentication) prompt shows below this field. |
| **Roles** | Select from a dropdown list of all available roles available to assign to the new privilege or change an existing privilege. Only the Readonly Admin, Sharing Admin, or Full Admin roles are supported in the web UI. |
| **Web Shell Access** | Select to grant the privilege access to the **System > Shell** screen. To open a shell for an app, container, or VM, the user also needs the write role for that resource type (`APPS_WRITE`, `CONTAINER_WRITE`, or `VM_WRITE`), which the **Full Admin** role includes. |
{{< /truetable >}}

#### Enable DS Authentication {id="enable-ds-authentication"}

{{< enterprise >}}
The **Enable DS Authentication** prompt shows on Enterprise-licensed systems only.
{{< /enterprise >}}

The prompt shows below the **Directory Services Groups** field. It tells you that directory service users have no UI or API access to TrueNAS until you enable directory service authentication.

The prompt shows when all of these conditions are true:

* The privilege has at least one directory service group.
* The system has an Enterprise license.
* A directory service is configured and is not disabled.
* Directory service authentication is off.

Click **Enable DS Authentication** to turn on directory service authentication. The button changes to **Enabling...** while TrueNAS applies the change, then the prompt closes.
This is the same setting as **Allow Directory Service users UI / API access** on the **System > Advanced Settings > Access Settings** screen.

TrueNAS applies this change immediately and separately from the privilege. Click **Save** to save the groups and roles on the privilege.
Directory service users still need a privilege that grants their roles to sign in to the UI or use the API.

Assigned administrator roles show on the [Users Screen]({{< ref "UsersScreen" >}}).

{{< include file="/static/includes/addcolumnorganizer.md" >}}
