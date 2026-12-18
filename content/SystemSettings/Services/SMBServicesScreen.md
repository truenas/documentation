---
title: "SMB Service Screen"
description: "Provides information in the SMB service screen and settings."
weight: 110
aliases:
  - /scaleuireference/systemsettings/services/smbservicesscreen/
  - /scaleuireference/shares/smb/smbservicesscreen/
  - /scaleclireference/service/clismb/
tags:
 - smb
 - services
doctype: reference
---


The **System > Services** screen includes three options on the **SMB** service row:
* **View Logs** opens the [**Audit** screen]({{< ref "/SystemSettings/Audit/Auditing#accessing-auditing-screens" >}}).
* **View Sessions** opens the [**SMB Status** screen]({{< ref "SMBSharesScreens" >}}).
* <span class="material-icons">edit</span> **Configure** icon opens the **SMB Service** screen showing the **Basic Settings** by default.

## SMB Service Screen
The **SMB** service screen displays setting options to configure TrueNAS SMB service settings to fit your use case.

{{< trueimage src="/images/SCALE/SystemSettings/SMBServiceOptionsSCALE.png" alt="SMB Service Basic Settings" id="SMB Service Basic Settings" >}}

Click **Save** or **Cancel** to close the configuration screen and return to the **Services** screen.

### Basic Settings

{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **NetBIOS Name** | Enter the NetBIOS name for the TrueNAS system (maximum 15 characters). Cannot contain: `\ / : * ? " < > |`. Cannot use Microsoft or RFC 852 reserved words. Must differ from the **Workgroup** name. TrueNAS 25.04 and later enforce these restrictions. Automatically populates with the original system hostname. |
| **NetBIOS Alias** | Enter alias names (maximum 15 characters each). Cannot contain: `\ / : * ? " < > |`. Cannot use Microsoft or RFC 852 reserved words. TrueNAS 25.04 and later enforce these restrictions. Separate multiple aliases with a space between them. |
| **Workgroup** | Enter a name that matches the Windows workgroup name (maximum 15 characters). Cannot contain: `\ / : * ? " < > |`. Cannot use Microsoft or RFC 852 reserved words. TrueNAS 25.04 and later enforce these restrictions. If you do not configure a workgroup and Active Directory is active, TrueNAS detects and sets the correct workgroup from Active Directory. |
| **Description** | (Optional) Enter any notes or descriptive details about the service configuration. |
| **Minimum Protocol** | Select the minimum SMB protocol version the server accepts from clients. Default is **SMB2**. <ul><li>**SMB1 – legacy clients (not recommended)** allows SMB1 connections in addition to SMB2/3. Use only when an older client requires SMB1. SMB audit logging is not available and transport encryption cannot be set to **Required**.</li></ul><ul><li>**SMB2 – default** accepts SMB2 dialect 2.04 and later, including SMB3. Disables SMB1.</li></ul><ul><li>**SMB3 – modern clients only** restricts access to clients that support the SMB3 (3.0+) dialect family. Could break access for embedded devices that only support SMB2.</li></ul> |
| **NTLMv1 Auth** | Off by default. Select to allow [smbd](https://www.samba.org/samba/docs/current/man-html/smbd.8.html) attempts to authenticate users with the insecure and vulnerable NTLMv1 encryption. This setting allows backward compatibility with older versions of Windows, but we do not recommend it. Do not use on untrusted networks. |
{{< /truetable >}}

{{< include file="/static/includes/MicrosoftNTLMDeprecation.md" >}}

{{< include file="/static/includes/SMBShareMSDOSalert.md" >}}

### Advanced Settings

{{< trueimage src="/images/SCALE/SystemSettings/SMBServiceAdvanced1.png" alt="SMB Service Advanced Settings" id="SMB Service Advanced Settings" >}}

{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **UNIX Charset** | Select the character set to use internally from the dropdown list of options. **UTF-8** is standard for most systems as it supports all characters in all languages. |
| **Transport Encryption Behavior** | Select the option for the level of transport encryption to implement. Options and behaviors:<ul><li>**Default - follow upstream/TrueNAS default**</li><li>**Negotiate - only encrypt transport if explicitly requested by the SMB client**</li><li>**Desired - encrypt transport if supported by client during session negotiation**</li><li>**Required - always encrypt transport (rejecting access if client does not support encryption - incompatible with Minimum Protocol set to SMB1)**</li></ul>the TrueNAS and Samba default behavior allows SMB clients to negotiate different encryption levels for SMB shares. When set to **Default**, there is no technical limitation preventing an SMB client from negotiating an encrypted session if it is required. **Default** enables negotiating encryption but does not turn on data encryption globally per share. For more information on SMB1 and SMB2 session or per-share encryption, see [Samba Server SMB Encrypt(s)](https://www.samba.org/samba/docs/current/man-html/smb.conf.5.html#SERVERSMBENCRYPT). For more information on using Windows client-side SMB signing, see [Windows SMB Signing Policies](https://learn.microsoft.com/en-us/troubleshoot/windows-server/networking/overview-server-message-block-signing#policy-locations-for-smb-signing). |
| **Use Debug** | Select to log more detailed information about SMB. By default, TrueNAS logs error and warning-level messages. We do not recommend enabling debug logging for production servers as it can generate large log files and impact performance. |
| **Use Syslog Only** | Select to log authentication failures in <file>/var/log/messages</file> instead of the default <file>/var/log/samba4/log.smbd</file>. |
| **Local Master** | Selected by default and determines if the system participates in a browser election. Leave cleared when the network contains an Active Directory server or when Vista or Windows 7 machines are present. |
| **Enable Apple SMB2/3 Protocol Extensions** | Select to allow MacOS to use these [protocol extensions](https://support.apple.com/en-us/HT210803) to improve the performance and behavioral characteristics of SMB shares. TrueNAS requires Apple SMB2/3 protocol extensions for Time Machine support and **Final Cut Pro Storage Share** workflows. You must enable this setting before creating shares with the **Time Machine Share** or **Final Cut Pro Storage Share** purpose options. |
| **Multichannel** | SMB multichannel allows servers to use multiple network connections simultaneously by combining the bandwidth of several network interface cards (NICs) for better performance. SMB multichannel does not function if you combine NICs into a link aggregation. |
| **Enable Search (Spotlight)** | Allows macOS clients to use Spotlight to search for file contents on SMB shares. Enables the TrueSearch indexing service, which indexes all enabled, non-encrypted SMB shares. Requires a system connected to TrueNAS Connect or a TrueNAS Enterprise license that includes TrueSearch. The number of indexed files depends on the system edition and TrueNAS Connect plan. When the setting is unavailable, a notice displays with a link to configure TrueNAS Connect. Encrypted datasets are not indexed. |
| **Stateful Failover** | Available in High Availability (HA) configurations with an Enterprise license. Maintains SMB session state across HA failover events. SMB clients recover existing connections without re-authentication after a controller failover. This setting is incompatible with **Minimum Protocol** set to **SMB1** and with shares using the **Multi-Protocol Share** or **Legacy Share** purpose. |
{{< /truetable >}}

{{< connect >}}
**Enable Search (Spotlight)** requires a system connected to TrueNAS Connect or a TrueNAS Enterprise license that includes TrueSearch.
{{< /connect >}}

{{< trueimage src="/images/SCALE/SystemSettings/SMBServiceAdvanced2.png" alt="SMB Service Advanced Settings (continued)" id="SMB Service Advanced Settings (continued)" >}}

{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Administrators Group** | Enter or select members from the dropdown list. Members of this group are local administrators and automatically have privileges to take ownership of any file in an SMB share, reset permissions, and administer the SMB server through the Computer Management MMC snap-in. |
| **Guest Account** | Select the account for guest access from the dropdown list. The default is **nobody**. The selected account must have permission for the shared pool or dataset. To adjust permissions, edit the dataset Access Control List (ACL), add a new entry for the chosen guest account, and configure the permissions in that entry. If you delete the selected **Guest Account**, the field resets to **nobody**. |
| **File Mask** | Overrides default **0664** file creation mask, which creates files with read and write access for everybody. |
| **Directory Mask** | Overrides default directory creation mask of **0775**, which grants everyone directory read, write, and execute access. |
| **Bind IP Addresses** | Click **Add** to specify static IP addresses that SMB listens on for connections. Select an IP address from the dropdown list for each entry. Leaving this empty defaults to listening on all active interfaces. |
{{< /truetable >}}
