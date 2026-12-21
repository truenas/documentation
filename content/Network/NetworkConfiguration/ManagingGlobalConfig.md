---
title: "Managing Network Configurations"
description: "Provides instructions on configuring or managing global network configuration settings."
weight: 10
aliases:
  - /scaletutorials/network/managingglobalconfig/
  - /scaletutorials/network/addingglobalconf/
  - /network/managingglobalconfig/
tags:
- network
doctype: tutorial
---


The **Network Configuration** card shows existing general network settings. It is used to set up the default gateway and DNS servers, specify services allowed to externally communicate, enter an HTTP proxy, or specify a hostname database.

{{< include file="/static/includes/NetworkWarn.md" >}}

{{< expand "Can I configure these options elsewhere?" "v" >}}
Users can configure many of the interface, DNS, and gateway options using the [Console Setup menu]({{< ref "ConsoleSetupMenuSCALE" >}}).
Be sure to check both locations when troubleshooting network connectivity issues.
{{< /expand >}}

## Adding Network Settings

Use the **Network Configuration** card to add general network settings like the default gateway and DNS name servers, and specifying which services are allowed or restricted from external communication.

To add new or change existing network interfaces, see [Interface Configurations]({{< ref "/Network/Interfaces/" >}}).

Go to **System > Network**, and click **Settings** on the **Network Configuration** card to open the **Edit Global Configuration** screen.

1. Enter the hostname for your TrueNAS in **Hostname**. For example, replace the default value *truenas* with something like *localnas*.

   {{< hint type=note >}}
   If you plan to use Active Directory or SMB services, the hostname is also used as the NetBIOS name and must comply with NetBIOS naming restrictions: maximum 15 characters, cannot contain `\ / : * ? " < > |`, and cannot use Microsoft or RFC 852 reserved words (ANONYMOUS, AUTHENTICATED USER, BATCH, BUILTIN, DIALUP, DOMAIN, ENTERPRISE, INTERACTIVE, INTERNET, LOCAL, NETWORK, NULL, PROXY, RESTRICTED, SELF, SERVER, USERS, WORLD, GATEWAY, GW, TAC). TrueNAS 25.04 and later enforce these restrictions through validation.
   {{< /hint >}}

   {{< trueimage src="/images/SCALE/Network/GlobalConfigHostAndDomainNameSettings.png" alt="Global Configuration Host and Domain Name Settings" id="Global Configuration Host and Domain Name Settings" >}}

2. Enter the system domain name in **Domain**. For example, replace the default **local** with *example.com*.
   Do not enable **Inherit domain from DHCP** if you plan to manually enter a domain name. When enabled it disables manual entry of a domain name.

3. Enter the IP addresses for your DNS name servers in **Primary**, **Secondary**, and/or **Tertiary**.
   For home users, enter **8.8.8.8** in the **Primary** field so your TrueNAS can communicate externally with the Internet.
   Refer to [Managing Network Settings (Enterprise HA)]({{< ref "ManageNetworkSettingsHA.md" >}}) for information on HA DNS server and other HA network settings.

   {{< trueimage src="/images/SCALE/Network/GlobalConfigNameserverSettings.png" alt="Global Configuration Nameserver Settings" id="Global Configuration Nameserver Settings" >}}

4. Enter the IP address for your default gateway into the **IPv4 Default Gateway** if you are using IPv4 IP addresses.
   Enter the IPv6 address in the **IPv6 Default Gateway** if you are using IPv6 addresses.

5. Select the desired **Outbound Activity** option in the **Outbound Network** section.

   * Selecting **Allow All** permits all services to communicate externally.

   * Selecting **Deny All** prevents services from communicating externally.

   * Selecting **Allow Specific** shows the **Services** dropdown list field that shows services that you can choose to allow to communicate externally.
     Services not selected cannot communicate externally.

   * Selecting **Allow All Except** shows the **Services** dropdown list field that shows services that you can choose to deny the ability to communicate externally.
     Services not selected for this option are allowed external communication.

   {{< trueimage src="/images/SCALE/Network/GlobalConfigOutboundSettings.png" alt="Global Configuration Outbound Settings" id="Global Configuration Outbound Settings" >}}

   Select as many services as desired.

6. Click **Save**. The **Network Configuration** card on the **Network** screen shows the new settings.
