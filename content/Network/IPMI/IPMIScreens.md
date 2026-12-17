---
title: "IPMI Screens"
description: "Provides information on the Network screen IPMI card and configuration screen."
weight: 50
aliases:
  - /scaleuireference/network/ipmiscreens/
  - /scaleclireference/service/cliipmi/
  - /network/ipmiscreens/
tags:
- network
- ipmi
doctype: reference
---


The **IPMI** card on the **Network** screen shows the available IPMI channels detected by TrueNAS.

{{< include file="/static/includes/IPMICompatibility.md" >}}

{{< trueimage src="/images/SCALE/Network/Network.png" alt="Network with IPMI" id="Network screen with IPMI channels." >}}

<span class="iconify" data-icon="ic:round-launch" title="Open"></span> opens the IPMI manager in a new browser tab where users can log into the IPMI web interface. It only shows for a channel where the IP address is not 0.0.0.0, which is a placeholder for a yet unspecified IP address for the channel.

<i class="material-icons" aria-hidden="true" title="Edit">edit</i> opens the **IPMI** configuration screen.

**Show Events** opens the **IPMI Events** log dialog.

{{< trueimage src="/images/SCALE/Network/IPMIEvents.png" alt="IPMI Events" id="IPMI Events" >}}

## IPMI Configuration Screen

TrueNAS automatically detects an IPMI connection and populates the **IPMI** screen with the network settings for that channel.

<i class="material-icons" aria-hidden="true" title="Edit">edit</i> opens the **IPMI** configuration screen showing the network settings for the current IPMI connection.

{{< trueimage src="/images/SCALE/Network/IPMIConfigurationScreen.png" alt="IPMI Configuration Screen" id="IPMI Configuration Screen." >}}

**Manage** opens the IPMI manager in a new browser tab where users can communicate with the server without having direct access to the hardware.

**<span class="iconify" data-icon="material-symbols:highlight-rounded"></span> Flash Identify Light** flashes the system IPMI light on the compatible connected hardware. On HA systems, it only flashes the light on the selected controller.

**<span class="iconify" data-icon="material-symbols:highlight-rounded"></span> Stop Flashing** stops flashing the system IPMI light on the compatible connected hardware. On HA systems, it only stops flashing the light on the selected controller.

{{< enterprise >}}
On TrueNAS Enterprise High Availability (HA) systems, the **IPMI** configuration screen includes the **Remote Controller** section.

{{< trueimage src="/images/SCALE/Network/IPMIConfigurationRemoteController.png" alt="IPMI Remote Controller Selection" id="IPMI Remote Controller Selection for HA systems" >}}
{{< /enterprise >}}

{{< truetable >}}
| Setting | Description |
|---------|-------------|
| **Remote Controller** (HA only) | Sets which controller settings to show in the screen. Options are **Active** or **Standby** with the controller number. All IPMI configuration changes and the identify light feature only apply to the selected controller. |
| **DHCP** | Sets TrueNAS to use DHCP to assign IPv4 network values. Enabling DHCP disables the network address fields. Disable to manually configure a static IPv4 connection. |
| **IPv4 Address** | Specifies the IPMI web interface static IPv4 address. |
| **IPv4 Netmask** | Specifies the IPv4 address subnet mask. |
| **IPv4 Default Gateway** | Specifies the IPv4 connection default gateway. |
| **Enable VLAN** | Enables setting a VLAN for the IPMI channel. Shows the **VLAN ID** field. |
| **VLAN ID** | Specifies the VLAN identifier if the IPMI out-of-band management interface is not on the same VLAN as management networking. |
| **Password** | Specifies a new password for connecting to the IPMI interface from a web browser. The password must be eight to 16 characters long, and include a character from three of the four character types: uppercase, lowercase, digit, and allowed special ASCII punctuation characters (dot, dash, underscore, #, !, $, etc.). For example, *Mypassword1* or *Asecret!*. |
{{< /truetable >}}
