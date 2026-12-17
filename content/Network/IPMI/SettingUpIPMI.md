---
title: "Setting Up IPMI"
description: "Guides you through setting up Intelligent Platform Management Interface (IPMI) on TrueNAS."
weight: 20
aliases:
  - /scaletutorials/network/settingupipmi/
  - /network/settingupipmi/
tags:
- network
- ipmi
doctype: tutorial
---


{{< include file="/static/includes/IPMICompatibility.md" >}}

Many [TrueNAS systems](https://www.truenas.com/docs/hardware/) include a built-in out-of-band management port, enabling system access even when the web interface is unavailable.

Intelligent Platform Management Interface (IPMI) allows users to check the log, access the BIOS setup, and boot the system without physical access.
IPMI also enables users to remotely access the system to assist with configuration or troubleshooting issues.

The **IPMI** card on the **Network** screen shows the available IPMI channels and gives access to IPMI configuration and event logs.

{{< trueimage src="/images/SCALE/Network/NetworkIPMIWidget.png" alt="IPMI Card" id="IPMI Card" >}}

## Configuring IPMI

TrueNAS detects the system IPMI channels automatically.
When the IPMI port connects to a network that uses DHCP, the channel shows the address it received.
Use the steps below to change those settings, for example to assign a static address.

Click <i class="material-icons" aria-hidden="true" title="Edit">edit</i> on the channel to open the **IPMI** configuration screen.

{{< trueimage src="/images/SCALE/Network/IPMIConfigurationScreen.png" alt="IPMI Configuration Screen" id="IPMI Configuration Screen." >}}

{{< enterprise >}}
On TrueNAS Enterprise High Availability (HA) systems, each controller can have its own IPMI connection.
The **IPMI** card shows the channels detected by TrueNAS. On HA systems, the **Remote Controller** option on the **IPMI** configuration screen lets you select the controller and shows the settings for that controller channel.
Similarly, **Flash Identify Light** turns on the identify light for the selected controller, and **Stop Flashing** turns off that light.

{{< trueimage src="/images/SCALE/Network/IPMIConfigurationRemoteController.png" alt="IPMI Remote Controller Selection" id="IPMI Remote Controller Selection for HA systems" >}}

{{< /enterprise >}}

To configure a static IPv4 connection for IPMI, do not select **DHCP**. Enabling **DHCP** disables address entry fields.

Enter the IPv4 address for the IPMI web interface.
Enter the IPv4 address subnet mask in **IPv4 Netmask**, such as *255.255.240.0*.
Enter the IPv4 connection default gateway.

To set up IPMI with a VLAN, first select **Enable VLAN**, then enter the VLAN identifier of the IPMI interface in **VLAN ID**.
We recommend configuring IPMI on a separate VLAN that is isolated from the main TrueNAS network.
This allows for IPMI access even if the main network is down.

Click **Save** to update IPMI configuration.

After saving the configuration, access the IPMI interface using a web browser and the IP address specified in **Network > IPMI** or click <span class="iconify" data-icon="ic:round-launch" title="Open"></span> to open the IPMI manager in a new browser tab. Note: If the IP address is set to 0.0.0.0 the icon does not show for the channel.
The management interface prompts for login credentials.
IPMI utility appearance and available functions vary by hardware.
Refer to your IPMI device documentation to learn the default administrator account credentials.

After logging in to the management interface, change the default administrative user name.
We recommend setting a strong IPMI password.
Refer to your IPMI device documentation for password requirements.
Document your password in a secure location.

Alternately, enter a new password in **Password** in the **Reset IPMI Password** section of the **IPMI** configuration screen.
The password must be eight to 16 characters long, and include a character from three of the four character types: uppercase, lowercase, digit, and allowed special ASCII punctuation characters (dot, dash, underscore, #, !, $, etc.). For example, *Mypassword1* or *Asecret!*.

## IPMI Alerts

Click **Show Events** on the **IPMI** card to show the **IPMI Events** log.

{{< trueimage src="/images/SCALE/Network/IPMIEvents.png" alt="IPMI Events" id="IPMI Events" >}}

Use the [Alert Settings Screen]({{< ref "AlertsSettingsServiceScreen" >}}) under the **Hardware** category to adjust IPMI alerts.
Configure the minimum warning level and frequency to display IPMI alerts in the TrueNAS UI.

{{< include file="/static/includes/IPMISELAlert.md" >}}
