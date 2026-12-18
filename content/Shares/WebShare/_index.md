---
title: "WebShare"
description: "Tutorials to configure WebShare, a web-based file sharing feature in TrueNAS."
geekdocCollapseSection: true
weight: 60
tags:
- webshare
- shares
related: false
---

WebShare provides web-based file access to authorized users through a browser interface.
Unlike SMB or NFS shares that require mounting on client systems, WebShare allows users to browse, upload, download, and search files directly from a web browser.

{{< connect >}}
On community systems, WebShare requires TrueNAS Connect to be configured and active.
TrueNAS Enterprise systems with a license that includes WebShare do not require TrueNAS Connect.
See [Register a System](https://connect.truenas.com/docs/how-to/register-a-system/) in the TrueNAS Connect documentation.
{{< /connect >}}

{{< hint type=note >}}
WebShare access is currently limited to local TrueNAS users.
Directory Services (Active Directory, LDAP) users and groups cannot be granted WebShare access.
{{< /hint >}}

The **WebShare** widget displays **Open WebShare** and **Add** buttons, and a <span class="material-icons">more_vert</span> icon for accessing service options.
Each configured WebShare displays as a row showing the share name, path, and action icons to open the share in a new browser tab, edit the share, or delete the share.

<div class="noprint">

## Contents

{{< children depth="2" description="true" >}}

</div>
