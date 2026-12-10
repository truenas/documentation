&NewLine;

{{< hint type="important" title="Deprecation Notice" >}}
This section tracks features removed in 28 and features deprecated in 28 for future removal.
Plan migrations immediately to avoid disruptions during upgrades.
{{< /hint >}}

## Features Removed in 28

<!-- Uncomment this line when there are no features removed in this version -->
<!-- *No features are currently removed in this version.* -->

### Built-in sedutil-cli utility

{{< deprecation-status deprecated="27" removed="28" >}}

TrueNAS 28 removes the built-in `sedutil-cli` utility for managing self-encrypting drives (SED) from the command line.
SED management is an Enterprise-licensed feature, and using the built-in utility on TrueNAS Community Edition has been an unsupported configuration since 25.04.
TrueNAS Community Edition users who manage SEDs from the command line must use a third-party tool such as [sedutil-cli](https://github.com/Drive-Trust-Alliance/sedutil).
TrueNAS does not support third-party tools and does not recommend them for production operation.

---

## Deprecated Features (Removal in Future Versions)

<!-- Comment out this line when adding deprecations -->
*No features are currently deprecated for future removal.*

---
