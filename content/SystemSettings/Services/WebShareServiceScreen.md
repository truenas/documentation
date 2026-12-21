---
title: "WebShare Service Screen"
description: "Provides information on the WebShare service screen and settings."
weight: 150
tags:
- services
- webShare
- shares
doctype: reference
aliases:
  - /scaleuireference/systemsettings/services/webshareservicescreen/
---


The **WebShare** service screen displays settings to configure the WebShare service.

{{< connect >}}
WebShare requires TrueNAS Connect to be configured and active.
WebShare is not currently available on TrueNAS Enterprise appliances.
**Enable TrueSearch** requires TrueNAS Connect to be configured and active.
{{< /connect >}}

{{< trueimage src="/images/SCALE/SystemSettings/WebShareServiceScreen.png" alt="WebShare Service Settings" id="WebShare Service Settings" >}}

{{< truetable >}}
| Icon | Description |
|------|-------------|
| **Enable TrueSearch** | Enables TrueSearch file indexing and search functionality. When enabled, the active WebShares are indexed for fast file searching. Requires a system connected to TrueNAS Connect. The number of indexed files depends on the system edition and TrueNAS Connect plan. |
| **Passkey** | Configures passkey authentication for WebShare. Options are: **Required** - Users must use passkeys. **Enabled** - Users see passkeys as an option. **Disabled** - Turns off passkey authentication. |
{{< /truetable >}}