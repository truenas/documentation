---
title: "Managing Groups"
description: "Provides instructions on adding and managing groups."
weight: 20
aliases:
  - /credentials/localgroups/
  - /scaletutorials/credentials/managelocalgroups/
tags:
 - groups
keywords:
- enterprise storage solution
- nas storage 
doctype: tutorial
---


TrueNAS offers groups as an efficient way to manage permissions for many similar user accounts.
See [Users]({{< ref "ManageUsers" >}}) for managing users.
The interface lets you manage UNIX-style groups.
If the network uses a directory service, import the existing account information using the instructions in [Active Directory]({{< ref "/Credentials/DirectoryServices" >}}).

{{< include file="archive/24.04PrivilegesWIP.md" >}}

## View Existing Groups

To see saved groups, go to **Credentials > Groups**.

{{< trueimage src="/images/SCALE/Credentials/GroupsListedSCALE.png" alt="Groups Screen" id="Groups Screen" >}}

By default, TrueNAS hides the built-in groups in the system.
Click the **Show Built-In Groups** toggle to show builtin groups.

## Adding a New Group

To create a group, go to **Credentials > Groups** and click **Add**.

{{< trueimage src="/images/SCALE/Credentials/AddGroupScreen.png" alt="Add Group Screen" id="Add Group Screen" >}}

Enter a unique number for the group ID in **GID**. TrueNAS uses this to identify a Unix group.
Enter a number above 3000 for a group with user accounts or enter the default port number as the GID for a system service.

Enter a name for the group.
The group name cannot begin with a hyphen (-).
Names cannot contain a space, tab, or any of these characters: colon (:), plus (+), ampersand (&), hash (#), percent (%), carat (^), open or close parentheses ( ), exclamation mark (!), at symbol (@), tilde (~), asterisk (*), question mark (?) greater or less than (<) (>), equal (=), but can have a dollar sign as the last character.
Group names must also align with the [Portable Filename Character Set](https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_282) defined by *The Open Group*.

{{< include file="/static/includes/AdminSudo.md" >}}

Enable **SMB Group** to allow Samba permissions and authentication to use this group. It makes this group available for permission editors over the SMB protocol, and adds the share ACL editor.
This is not used for SMB authentication or when determining the user session token or internal permissions checks.

{{< hint type=info >}}
Using the same group ID (GID) is not permitted as it can create confusion. The operating system treats it as the same group, even if a different name is assigned.
{{< /hint >}}

Click **Save**.

## Managing Groups

Click anywhere on a row to expand that group and show the group management buttons.

{{< trueimage src="/images/SCALE/Credentials/GroupsListedExpandedSCALE.png" alt="Expanded Group Screen" id="Expanded Group Screen" >}}

Use [**Members**](#update-members) to manage group membership, [**Edit**](#edit-group) to change group settings, or **Delete** to delete a group.
**Delete** is disabled if the group has members or privileges assigned.

### Update Members

To manage group membership, click on the group entry to expand it, then click **Members** to open the **Update Members** screen.
Builtin groups that are not editable are not shown on the list.

{{< trueimage src="/images/SCALE/Credentials/UpdateMembersScreen.png" alt="Update Members Screen" id="Update Members Screen" >}}

To add a user account to the group, select the user and then click the double right arrow <i class="fa fa-angle-double-right" aria-hidden="true"></i>.

To remove a user account from the group, select the user and then click the double left arrow <i class="fa fa-angle-double-left" aria-hidden="true"></i>.

Holding <kbd>Ctrl</kbd> while clicking each entry selects multiple groups.

Click **Save**.

### Edit Group

To edit an existing group, expand the group entry, and click <i class="material-icons" aria-hidden="true" title="Edit">edit</i> **Edit** to open the **Edit Group** configuration screen. See [Groups Screens]({{< ref "LocalGroupsScreens" >}}) for details on all settings.
