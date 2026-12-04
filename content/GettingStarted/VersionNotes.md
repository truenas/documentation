---
title: "TrueNAS 27 Version Notes"
description: "Highlights, change log, and known issues for TrueNAS 27 releases."
weight: 10
aliases:
 - /releasenotes/
 - /gettingstarted/scalereleasenotes/
related: false
use_jump_to_buttons: true
jump_to_buttons:
  - text: "Latest Changes"
    anchor: "27.0.0"
    icon: "fiber-new"
  - text: "Known Issues"
    anchor: "known-issues"
    icon: "warning"
  - text: "27 Major Features"
    anchor: "major-features"
    icon: "new-releases"
  - text: "Deprecations"
    anchor: "deprecations"
    icon: "timeline"
  - text: "Full 27 Changelog"
    anchor: "full-changelog"
    icon: "history"
  - text: "Preparing to Upgrade"
    anchor: "upgrade-prep"
    icon: "update-truenas"
  - text: "Upgrade Paths"
    anchor: "upgrade-paths"
    icon: "conversion-path"
  - text: "Software Component Versions"
    anchor: "software-component-versions"
    icon: "component-versions"
---

## Notable Changes and Known Issues

<!-- Hugo-processed content for release notes tab box -->
<div style="display: none;" id="release-tab-content-source">
  <div data-tab-id="27.0.0" data-tab-label="27.0.0 Notable Changes">

December 8, 2026

The TrueNAS team is pleased to release TrueNAS 27.0.0!

### 27.0.0 Notable Changes

**New Features:**

* **Annual Release Cadence**: TrueNAS 27 introduces an annual release cadence with simplified version numbering, such as "27.0", replacing fish-themed code names.
* **WebShare with TrueSearch**: Browser-based file access with search by filename, content, or file type. TrueSearch also powers Spotlight search on SMB shares.
* **TrueNAS Object Interface (Early Access)**: Native S3-API object storage where each bucket is a ZFS dataset, managed from the web interface. Versioning and Object Lock require a TrueNAS Connect Plus license or a TrueNAS Enterprise system.
* **Containers**: Fully supported, with GPU passthrough. TrueNAS Enterprise systems with High Availability (HA) also get container failover between controllers (static IP required). Containers migrate automatically when updating from 25.10. See [Containers and Virtual Machines](#containers-virtual-machines).
* **SMB**: Spotlight search for macOS clients. TrueNAS Enterprise HA systems also get stateful failover.
* **Fusion Pools and Storage Tiering (Enterprise)**: TrueNAS Enterprise systems can move data between the flash and HDD tiers of a fusion pool without disrupting clients.
* **Storage**: Dedicated spares on dRAID pools and spare activation for special and dedup vdevs.
* **Networking and Fibre Channel**: Configurable Forward Error Correction (FEC) mode on network interfaces, and Fibre Channel Multi-Path I/O (Enterprise).
* **API Authentication**: SCRAM-SHA-512 mutual authentication for API keys through `auth.login_ex`. See [API Changes](#api-changes).

**Performance and Stability:**

* **OpenZFS 2.4**: Hybrid pool support, physical block rewriting, default user, group, and project quotas, and scrubs limited to a set time window. See [OpenZFS Feature Flags](#zfs-feature-flags).
* **Linux Kernel 6.18**: See [Software Component Versions](#software-component-versions).
* **Samba 4.24**: See the [Samba 4.24.4 Release Notes](https://www.samba.org/samba/history/samba-4.24.4.html).
* **NVIDIA Driver**: The 580 Long Term Support Branch, supported through August 2028.
* **SMB**: Faster directory listings for macOS clients, faster dataset creation with the SMB, Multiprotocol, and Apps presets, and SMB3 unix extensions on Multi-Protocol shares.
* **High Availability (Enterprise)**: Faster failover, better resilience to brief interconnect interruptions, and a fix for a VRRP IPv6 issue that could let both HA controllers become MASTER.
* **iSCSI and Fibre Channel**: Fixed several target driver crashes. Fibre Channel is available on TrueNAS Enterprise systems.
* **Reliability fixes**: Resolved an NFS kernel panic during client reconnects and a web interface outage after upgrade on systems with many RSA-4096 certificates.

**UI/UX Improvements:**

* Clearer pool state indicators, including resilvering and the reason a pool is degraded, on the **Storage Dashboard**.
* Touch and mobile usability improvements.
* Option to deregister a system from TrueNAS Connect.

**Breaking Changes Requiring Action (updating from 25.10):**

Systems updating from TrueNAS 25.10 must review several changes before upgrading, including the REST API removal, the two-factor authentication interval change, and legacy virtual machines that are not migrated.
See [Preparing to Upgrade](#upgrade-prep) for details and the related tabs in the [Upgrading TrueNAS](#upgrading) section.

See the 27 [Major Features](#major-features) and [Full Changelog](#full-changelog) for more information.

**Notable changes since 27-RC.1:**

* Fixes TrueSearch index errors and lost index entries caused by file names that are not valid UTF-8 ([NAS-144655](https://ixsystems.atlassian.net/browse/NAS-144655), [NAS-144671](https://ixsystems.atlassian.net/browse/NAS-144671)).
  A file name with invalid UTF-8 bytes made searches fail with `index read inconsistency detected`, and TrueSearch then dropped files from the index. TrueSearch now handles these file names, and REST and Spotlight results keep the original bytes of the name.

* Fixes TrueSearch missing file deletes and moves ([NAS-144608](https://ixsystems.atlassian.net/browse/NAS-144608), [NAS-144607](https://ixsystems.atlassian.net/browse/NAS-144607), [NAS-144609](https://ixsystems.atlassian.net/browse/NAS-144609)).
  Heavy delete activity could overflow the file event queue and leave deleted files in the index, and moved files or folders stayed stale until the next full daily scan. TrueSearch now recovers from event queue overflows and handles moves and renames, and the replacement index shards now use the correct first-flush threshold.

* Fixes TrueSearch indexing past the document limit set by the license or configuration ([NAS-144506](https://ixsystems.atlassian.net/browse/NAS-144506), [NAS-144509](https://ixsystems.atlassian.net/browse/NAS-144509)).
  Indexing never stopped at the document cap, and the capacity check was tied to a single index shard. TrueSearch now enforces the limit across the whole index.

* Fixes TrueSearch pruning that never resumed, queue deadlocks, and TrueSearch not starting in a virtual machine ([NAS-144530](https://ixsystems.atlassian.net/browse/NAS-144530), [NAS-144260](https://ixsystems.atlassian.net/browse/NAS-144260)).
  On large shares, pruning paused on a busy queue and never resumed, and heavy file changes could deadlock the queue and crash the service. On a system running as a VM, TrueSearch never started because `/etc/truesearch/config.json` was never generated. Both cases are fixed.

* Fixes NVMe over TCP rejecting large transfers ([NAS-144298](https://ixsystems.atlassian.net/browse/NAS-144298)).
  The NVMe-oF TCP target reported no maximum transfer size, so initiators sent single I/O requests of up to 32 MiB, and the target rejected them with `failed to map data` errors. The target now reports a transfer size limit that it accepts.

* Fixes new logins failing with `PAM_SESSION_ERR` after a few hours of uptime ([NAS-144252](https://ixsystems.atlassian.net/browse/NAS-144252)).
  After an upgrade from 25.10, web and SSH logins started failing with `Login with credentials failed: [PAM_SESSION_ERR]: pam_open_session() failed` while existing sessions kept working. The fix stops a session key leak and reduces the size of the session payload.

* Fixes SSH public key validation for local users ([NAS-143402](https://ixsystems.atlassian.net/browse/NAS-143402)).
  A new local user with **SSH Access** enabled, an Ed25519 public key, and **Allow SSH Login with Password** disabled could not authenticate with the key. TrueNAS now validates user SSH public keys the same way OpenSSH does.

* Fixes Time Machine share datasets being created on the boot pool ([NAS-145377](https://ixsystems.atlassian.net/browse/NAS-145377)).
  With **auto_dataset_creation** enabled, a Time Machine share whose dataset was briefly unmounted, for example during a replication run, created new datasets on the boot pool. TrueNAS now passes the share dataset when it creates the per-user datasets.

* Fixes a spare added to an existing pool being too small to replace a data disk ([NAS-145149](https://ixsystems.atlassian.net/browse/NAS-145149)).
  A spare added to an existing pool received a smaller partition than the existing disks, so a replacement could fail with `device is too small`. A new spare now matches the size of the existing pool disks.

* Fixes TrueNAS Connect certificates not renewing when the certificate authority cannot find the certificate ([NAS-145003](https://ixsystems.atlassian.net/browse/NAS-145003)).
  The daily renewal check treated any lookup failure as `renewal not needed`. When TrueNAS Connect moved an account between certificate authorities, the certificate was skipped every day until it expired. TrueNAS now renews the certificate when the lookup fails.

* Updates the TrueSearch Go toolchain to 1.27.3 and the `xz` library to v0.5.15 for security fixes ([NAS-144799](https://ixsystems.atlassian.net/browse/NAS-144799), [NAS-144800](https://ixsystems.atlassian.net/browse/NAS-144800)).
  Go 1.25 is out of upstream support, and Go 1.27.3 fixes CVE-2026-111943 in `crypto/x509`, which stops certificate verification from trusting a set of distrusted intermediate certificate authorities. The `xz` update fixes reachable vulnerabilities found by `govulncheck`.

* Adds SMTP server certificate validation to outbound email ([NAS-145252](https://ixsystems.atlassian.net/browse/NAS-145252), [NAS-145274](https://ixsystems.atlassian.net/browse/NAS-145274)).
  Authenticated SMTP connections did not verify the server TLS certificate, so credentials could be sent to an impostor server. The mail settings now include a **Validate Certificate** option for SSL and TLS connections. Turn it off only if your mail server uses a certificate that TrueNAS cannot verify.

* Fixes a kernel crash in ZFS while reading dataset and snapshot properties ([NAS-144724](https://ixsystems.atlassian.net/browse/NAS-144724)).
  A NULL pointer dereference in ZFS caused a kernel panic and an unexpected reboot while inspecting datasets and snapshots. ZFS no longer refills a plain ARC buffer when it authenticates the buffer, which prevents the crash.

* Fixes critical license alerts on systems with a TrueNAS Connect license ([NAS-144046](https://ixsystems.atlassian.net/browse/NAS-144046)).
  Licenses from TrueNAS Connect are bound to a hardware fingerprint, not to a serial number or chassis model. The license check now skips the serial and chassis comparisons for these licenses, so the `System serial does not match license` and `TrueNAS is running on unsupported hardware` alerts no longer appear.

* Adds a video model choice for virtual machines ([NAS-144426](https://ixsystems.atlassian.net/browse/NAS-144426)).
  Every VM with a display device used a QXL video adapter and users could not change it. The VM display settings now let you select the video model, such as VirtIO or VGA.

* Adds a memory limit for containers ([NAS-145073](https://ixsystems.atlassian.net/browse/NAS-145073), [NAS-145022](https://ixsystems.atlassian.net/browse/NAS-145022)).
  The container create and edit forms and the container details now include a memory limit in MiB, with a minimum of 20 MiB. An empty value means no limit.

* Adds a badge for apps that need action ([NAS-140733](https://ixsystems.atlassian.net/browse/NAS-140733)).
  Apps that need your attention now show a badge, and the badge points you to the **Notes** card that explains the required action.

* Improves hardware disk encryption (SED) details in the UI ([NAS-144117](https://ixsystems.atlassian.net/browse/NAS-144117), [NAS-144134](https://ixsystems.atlassian.net/browse/NAS-144134), [NAS-144115](https://ixsystems.atlassian.net/browse/NAS-144115)).
**Advanced Settings** now shows the saved global SED password so you can confirm it saved correctly. The **VDEVs** Hardware Disk Encryption card shows the SED capability and status of each disk, and the global SED settings checkbox on pool import uses the primary color.

* Improves TrueSearch indexing and search speed and memory use ([NAS-144631](https://ixsystems.atlassian.net/browse/NAS-144631), [NAS-144632](https://ixsystems.atlassian.net/browse/NAS-144632), [NAS-144633](https://ixsystems.atlassian.net/browse/NAS-144633), [NAS-144635](https://ixsystems.atlassian.net/browse/NAS-144635), [NAS-144636](https://ixsystems.atlassian.net/browse/NAS-144636), [NAS-144637](https://ixsystems.atlassian.net/browse/NAS-144637), [NAS-144638](https://ixsystems.atlassian.net/browse/NAS-144638), [NAS-144641](https://ixsystems.atlassian.net/browse/NAS-144641)).
  Batched database updates, two-phase search results, batched deletes, parallel text extraction, a size-based merge policy, narrower file watcher rescans, search cancellation with admission control, and throttled merges reduce CPU, disk, and memory use during indexing and searches on large shares.

* Fixes TrueSearch running out of memory and slow results pages on large shares ([NAS-144753](https://ixsystems.atlassian.net/browse/NAS-144753), [NAS-144757](https://ixsystems.atlassian.net/browse/NAS-144757), [NAS-144858](https://ixsystems.atlassian.net/browse/NAS-144858)).
  Short wildcard searches such as `1*` in Finder expanded without a limit and could use about 40 GB of memory until the system stopped TrueSearch. Each results page also repeated the whole search. Short wildcard searches are now bounded, and results pages are served from a compact cache.

* Fixes TrueSearch missing or repeating search results ([NAS-144854](https://ixsystems.atlassian.net/browse/NAS-144854), [NAS-144857](https://ixsystems.atlassian.net/browse/NAS-144857), [NAS-144855](https://ixsystems.atlassian.net/browse/NAS-144855), [NAS-144658](https://ixsystems.atlassian.net/browse/NAS-144658), [NAS-144819](https://ixsystems.atlassian.net/browse/NAS-144819)).
  Searches could omit matches beyond a per-shard limit, miss file names joined by underscores such as `IMOLA_Jupiter.pdf` when searching for `Jupiter*`, drop path matches, repeat results when an old index copy outscored a newer one, and report more total hits than paging returned. Search results are now complete and consistent.

* Fixes Spotlight search disconnecting or failing on SMB shares ([NAS-144829](https://ixsystems.atlassian.net/browse/NAS-144829), [NAS-144828](https://ixsystems.atlassian.net/browse/NAS-144828), [NAS-144827](https://ixsystems.atlassian.net/browse/NAS-144827)).
  Idle Samba connections closed after 30 seconds, a timeout on a continuation page returned zero hits and dropped the connection, and a TrueSearch crash restart left the search sockets missing. Spotlight search now stays connected and recovers after a restart.

* Fixes TrueSearch indexing stalls and incomplete indexes ([NAS-144755](https://ixsystems.atlassian.net/browse/NAS-144755), [NAS-144754](https://ixsystems.atlassian.net/browse/NAS-144754), [NAS-144756](https://ixsystems.atlassian.net/browse/NAS-144756), [NAS-144669](https://ixsystems.atlassian.net/browse/NAS-144669), [NAS-144611](https://ixsystems.atlassian.net/browse/NAS-144611)).
  A false `Index limit reached` message dropped files far below the limit, slow archives stalled the indexing pipeline for over an hour, an idle merge rewrote a large shard to add one or two documents, pruning read only the first 15000 entries of each directory, and directories went unwatched at the `max_user_watches` limit. Indexing now completes reliably.

* Keeps the **Folder** field disabled in the Cloud Sync Task Wizard until you select a bucket ([NAS-145050](https://ixsystems.atlassian.net/browse/NAS-145050)).
  Browsing folders for an S3 credential before choosing a bucket sent an invalid request and showed `[EINVAL] cloud_sync.attributes.bucket: Field required`. The field now stays disabled until a bucket is selected.

* Fixes Backblaze B2 backup jobs failing with invalid authentication token errors ([NAS-144662](https://ixsystems.atlassian.net/browse/NAS-144662)).
  After an upgrade to 27-RC.1, a B2 key that worked in `rclone` from the shell failed verification in the web interface. TrueNAS no longer includes leading or trailing whitespace in values it writes to the `rclone` configuration.

* Fixes editing a Cloud Backup task that uses a zvol path with **Take Snapshot** enabled ([NAS-144176](https://ixsystems.atlassian.net/browse/NAS-144176)).
  Saving changes failed with an `EZFS_INVALIDNAME` error because of a leading slash in the dataset name. These tasks can now be edited.

* Fixes several Rsync task issues ([NAS-143382](https://ixsystems.atlassian.net/browse/NAS-143382), [NAS-144174](https://ixsystems.atlassian.net/browse/NAS-144174), [NAS-143926](https://ixsystems.atlassian.net/browse/NAS-143926)).
  Rsync tasks failed with `rsync command returned 12 - STREAMIO` after an upgrade to 25.10.7, **Additional Parameters** were split when you reopened the edit screen, and saving a task for a remote host that uses a non-standard SSH port failed with `Host key not found in SSH Connection Settings`. All three are fixed.

* Fixes a race condition when starting several one-time replications at once ([NAS-143644](https://ixsystems.atlassian.net/browse/NAS-143644)).
  Two `replication.run_onetime` jobs submitted at nearly the same time could lose a scheduler signal and leave one accepted job running indefinitely. The jobs now start and finish correctly.

* Fixes a resilver that showed an impossible progress value ([NAS-141532](https://ixsystems.atlassian.net/browse/NAS-141532)).
  A resilver after a cleared drive fault stalled at 0% and then reported `14,729,248.44%`. The scan now counts skipped blocks as examined, based on an upstream OpenZFS fix, so progress displays correctly.

* Fixes a healthy pool disappearing from the pool list ([NAS-143028](https://ixsystems.atlassian.net/browse/NAS-143028)).
  A pool with an error log entry that could not be resolved was treated as missing, so `pool.query` dropped the healthy pool. TrueNAS now keeps the pool in the list.

* Fixes creating a zvol with `refreservation=auto` failing with `out of space` ([NAS-144060](https://ixsystems.atlassian.net/browse/NAS-144060)).
  `zfs create -V 1G -o refreservation=auto` failed because the `auto` value was not resolved when the zvol was created. The command now succeeds.

* Fixes `pool.dataset.create` with `create_ancestors` not mounting the parent datasets it creates ([NAS-144152](https://ixsystems.atlassian.net/browse/NAS-144152)).
  Creating a zvol through the WebSocket API with `create_ancestors: true` did not leave usable parent datasets, unlike the earlier REST API behavior. TrueNAS now mounts ancestor datasets after it creates them.

* Blocks exporting VM disks that do not use 512-byte sectors to VHDX, VDI, or VMDK ([NAS-143506](https://ixsystems.atlassian.net/browse/NAS-143506)).
  These formats assume a 512-byte sector size, so an export of a disk with a different sector size produced a wrong image. TrueNAS now refuses these exports with an error.

* Fixes NFSv4 ACL group permissions not applying for NFS exports that use **Mapall User** ([NAS-144075](https://ixsystems.atlassian.net/browse/NAS-144075)).
  A group granted read access in an NFSv4 ACL could not read files through an export with **Mapall User** set. The group permissions now apply.

* Fixes SNMP trap alerts failing for text with non-Latin-1 characters ([NAS-142976](https://ixsystems.atlassian.net/browse/NAS-142976)).
  A raise trap for an alert such as `Update Available` could fail, and the error handling then stopped the whole alert sending job, so receivers got cancellation traps for alerts they never saw announced. Raise traps are now delivered.

* Fixes the syslog-ng alert never firing ([NAS-144415](https://ixsystems.atlassian.net/browse/NAS-144415)).
  The alert checked for the wrong exit code from `systemctl`, so it never triggered, and its once-a-minute status check filled the journal. The alert now fires when syslog-ng stops, and the journal noise is gone.

* Fixes the scrub paused alert failing on a timezone comparison ([NAS-144408](https://ixsystems.atlassian.net/browse/NAS-144408)).
  The **ScrubPaused** alert failed repeatedly on systems with a non-UTC time zone because of a mismatch in timezone-aware dates. The alert now works in all time zones.

* Fixes init and shutdown scripts inheriting the middleware environment ([NAS-142566](https://ixsystems.atlassian.net/browse/NAS-142566)).
  After an upgrade from 26-BETA.2, the Apps service did not start on boot, and the workaround was to unset and reselect the apps pool. TrueNAS no longer passes the `middlewared` environment to init and shutdown scripts.

* Fixes an orphaned `ix-apps` mount blocking the Apps pool from being unset ([NAS-142807](https://ixsystems.atlassian.net/browse/NAS-142807)).
  Deleting an app could leave its dataset mounted, which blocked **Unset Pool** and restarting the Apps service. TrueNAS now sets `canmount=noauto` across the whole apps dataset tree.

* Fixes the Apps list selecting a different app on its own ([NAS-144889](https://ixsystems.atlassian.net/browse/NAS-144889)).
  With several apps running, the list unselected the app you chose and selected the first or second one. Your selection now stays.

* Removes the **Force-remove iXVolumes** option from app deletion ([NAS-143052](https://ixsystems.atlassian.net/browse/NAS-143052)).
  The `force_remove_ix_volumes` setting no longer had any effect and is removed from the `app.delete` API. The delete dialog no longer shows the checkbox. **Remove iXVolumes** works as before.

* Makes container networking explicit ([NAS-144922](https://ixsystems.atlassian.net/browse/NAS-144922), [NAS-144247](https://ixsystems.atlassian.net/browse/NAS-144247)).
  Previously a container without a NIC device received a hidden NIC with a new random MAC address on every start, so its DHCP address changed after each restart. A container now needs a NIC device to have a network, and the UI helps you add one.

* Fixes the VM SPICE console stopping keyboard and mouse input after 60 seconds idle ([NAS-143369](https://ixsystems.atlassian.net/browse/NAS-143369)).
  nginx closed the `inputs` and `cursor` channels of an idle console while the picture kept updating. The console now keeps accepting input.

* Shows **Session Timeout** on the **Access** card and links it to **Preferences** ([NAS-144381](https://ixsystems.atlassian.net/browse/NAS-144381)).
  The **Access Settings** dialog had no place to enter the number of seconds. **Session Timeout** now appears on the **Access** card with a link to **Preferences**.

* Improves the TrueNAS Connect alert wording ([NAS-144092](https://ixsystems.atlassian.net/browse/NAS-144092)).
  The alert said `TrueNAS Connect has been disabled from TrueNAS Connect`, which was confusing. The message now says that this system was disabled.

* Updates the **Web Interface HTTP -> HTTPS Redirect** tooltip to state that subdomains are also redirected ([NAS-144196](https://ixsystems.atlassian.net/browse/NAS-144196)).
  TrueNAS sends the HSTS header with `includeSubDomains`, so any subdomain also redirects to HTTPS. Do not host HTTP-only devices, such as an IPMI interface, under a TrueNAS subdomain.

* Adds the missing firmware for Realtek RTL8127A network adapters ([NAS-144251](https://ixsystems.atlassian.net/browse/NAS-144251)).
  The `r8169` driver includes support for the RTL8127A, but the `rtl8127a-1.fw` firmware file was missing from the system. TrueNAS now pulls firmware packages from Debian trixie-backports, which include the file.

* Fixes drive temperature reading errors in the `drivetemp` kernel driver ([NAS-142826](https://ixsystems.atlassian.net/browse/NAS-142826)).
  The SCSI log sense path mishandled errors and parsing, which could return bad temperature values. Drive temperatures now read correctly.

* Fixes the Dashboard console being blank in additional web interface sessions ([NAS-142893](https://ixsystems.atlassian.net/browse/NAS-142893)).
  The console showed messages in the first session and stayed blank in any other session open at the same time. All sessions now show console messages.

* Fixes the two-factor authentication QR code showing iXsystems instead of TrueNAS ([NAS-143511](https://ixsystems.atlassian.net/browse/NAS-143511)).
  The QR code listed the issuer as `iXsystems`, so authenticator apps showed the old logo. The issuer is now TrueNAS.

* Fixes container MTU, web shell home directory, and migration reports ([NAS-144238](https://ixsystems.atlassian.net/browse/NAS-144238), [NAS-144864](https://ixsystems.atlassian.net/browse/NAS-144864), [NAS-143385](https://ixsystems.atlassian.net/browse/NAS-143385)).
  The host-side network link now copies the bridge MTU, so jumbo frames work in containers. The container web shell now uses the container user home directory, and only host web shells use the TrueNAS user home directory. TrueNAS now raises an alert when Incus VM-type instances were not migrated.

* Updates the HTTP Strict Transport Security (HSTS) header ([NAS-144033](https://ixsystems.atlassian.net/browse/NAS-144033)).
  The `max-age` value is now 31536000 seconds (one year), which meets both STIG and OMB requirements, and `preload` is removed because it is not required by any security standard and is hard to undo. `includeSubDomains` stays.

* Adds Webshare MCP server options ([NAS-142270](https://ixsystems.atlassian.net/browse/NAS-142270)).
  `webshare.update` accepts `mcp_enabled`, `mcp_allowed_groups`, and `mcp_allow_write`. Every MCP group must also be a Webshare login group, and enabling MCP without a group is rejected.

* Fixes bridge creation failing silently when a member cannot be added ([NAS-143293](https://ixsystems.atlassian.net/browse/NAS-143293)).
  A NIC that a VM or container uses directly in MACVLAN mode cannot also be a bridge member. TrueNAS used to log the failure and report success, which could cut the network until the change rolled back. The change now fails with an error and rolls back, the bridge member list no longer offers those NICs, and validation rejects them.

* Fixes several web interface display issues ([NAS-144241](https://ixsystems.atlassian.net/browse/NAS-144241), [NAS-142236](https://ixsystems.atlassian.net/browse/NAS-142236), [NAS-144321](https://ixsystems.atlassian.net/browse/NAS-144321)).
  The WebShare login username field turned white and unreadable in dark mode when a password manager filled it, tooltips blocked the storage tier controls, and the **Datasets** tree was too wide compared with the **Details** panel.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 27 changelog or visit the <a href="https://ixsystems.atlassian.net/issues?filter=14775" target="_blank">TrueNAS 27.0.0 Changelog</a> in Jira.

{{< expand "27-RC.1 Notable Changes" "v" >}}

{{< hint type=warning title="Early Release Software" >}}
Early releases are intended for testing and feedback purposes.
Do not use early-release software for critical tasks.
{{< /hint >}}

October 6, 2026

The TrueNAS team is pleased to release TrueNAS 27-RC.1!

**Notable changes:**

* Renames TrueNAS 26 to TrueNAS 27.
  TrueNAS 26 is now TrueNAS 27, and TrueNAS 27-RC.1 is the first release under the new name.
  The earlier 26-BETA.1, 26-BETA.2, and 26-BETA.3 releases keep their original names, and their documentation remains available in the [26 documentation](https://www.truenas.com/docs/scale/26/).

* Adds the TrueNAS Object Interface (Early Access).
  Object storage (S3 API) is now available as a native TrueNAS service, in addition to the containerized third-party app.
  Each bucket is a ZFS dataset, so object data gets the same snapshots, quotas, replication, and data integrity as other data, and is managed from the same web interface.
  27-RC.1 covers the core S3 API, including multipart uploads, object tagging, bucket and object ACLs, versioning, and immutability.
  Versioning and Object Lock require a TrueNAS Connect Plus license or a TrueNAS Enterprise system.
  Early Access means TrueNAS wants your feedback: try it with your applications and report what works and what doesn't on the [forums](https://forums.truenas.com/).
  See [Configuring S3 Object Storage](https://www.truenas.com/docs/scale/27/shares/s3/configurings3) and the [27-RC.1 feature set blog post](https://www.truenas.com/blog/truenas-27-rc1-feature-set) for more information.

* Fixes the web interface staying unavailable after an upgrade on systems with many RSA-4096 certificates ([NAS-143641](https://ixsystems.atlassian.net/browse/NAS-143641)).
  On systems with many RSA-4096 certificates, middleware could take about a minute to regenerate `/etc/nginx/nginx.conf` after an upgrade, and nginx failed to start because the file did not exist yet. The web interface now stays available while the configuration regenerates.

* Fixes editing a user account moving the home directory for that user to its parent directory ([NAS-143753](https://ixsystems.atlassian.net/browse/NAS-143753)).
  The **Edit User** form submitted the parent of the home directory path instead of the path itself, so saving any change relocated the home directory for the user and changed permissions on the parent directory. The form now submits the correct home directory path.

* Updates the default certificate signing requests (CSRs) TrueNAS generates for HTTPS and TrueNAS Connect ([NAS-142603](https://ixsystems.atlassian.net/browse/NAS-142603), [NAS-142604](https://ixsystems.atlassian.net/browse/NAS-142604)).
  Default CSRs requested a TLS client authentication extended key usage (EKU) that public certificate authorities no longer issue for server certificates, and the CSR subject listed outdated contact details. Default CSRs no longer request the unneeded client authentication EKU and use current contact information.

* Updates the **Containers** screen for middleware `container.*` API changes ([NAS-142088](https://ixsystems.atlassian.net/browse/NAS-142088)).
  Deleting a container now runs as a background job with **Force** and **Recursive** options instead of completing immediately. The **Containers** screen reflects this job-based delete flow.

* Fixes an NFS server issue that could crash the system when a client retransmits a request ([NAS-142560](https://ixsystems.atlassian.net/browse/NAS-142560)).
  If an NFSv4.1 client connection dropped and reconnected while a request was still being answered, two copies of the same request could reach the server and both read from the same cached reply slot at once. `nfsd` no longer modifies a session slot while replaying its cached reply, which prevents the resulting crash.

* Fixes VRRP not delivering IPv6 advertisements between HA controllers, which could let both controllers claim to be MASTER ([NAS-142303](https://ixsystems.atlassian.net/browse/NAS-142303)).
  Without a configured unicast source address, VRRP sent IPv6 traffic from the interface link-local address, so the peer advertisements never reached the address the other controller expected. Both controllers could then become MASTER for the same IPv6 virtual IP. VRRP instances now set the correct unicast source IP so IPv6 advertisements are received.

* Fixes several iSCSI, Fibre Channel, and iSER target driver crashes ([NAS-142264](https://ixsystems.atlassian.net/browse/NAS-142264), [NAS-142258](https://ixsystems.atlassian.net/browse/NAS-142258), [NAS-142126](https://ixsystems.atlassian.net/browse/NAS-142126), [NAS-142161](https://ixsystems.atlassian.net/browse/NAS-142161)).
  SCST, the underlying target driver that handles iSCSI, Fibre Channel, and iSER connections, had several race conditions that could crash the target or corrupt memory: removing a LUN while another teardown ran, losing a session access control group during reassignment, unregistering a target while queued work still referenced it, and rapid connect/disconnect cycles over iSCSI over InfiniBand (iSER). The driver now handles all of these cases correctly.

* Fixes intermittent permission denied errors on NFS shares for Active Directory and LDAP users ([NAS-142228](https://ixsystems.atlassian.net/browse/NAS-142228)).
  When `rpc.mountd` used `--manage-gids` and a brief winbind or SSSD outage occurred, the group lookup could return zero groups, and the kernel cached that empty result as valid. The affected user lost all supplementary group access on every export until the cache expired. Empty group replies are now treated as failures instead of being cached as valid, so the lookup is retried.

* Improves High Availability (HA) resilience to brief interconnect interruptions ([NAS-142152](https://ixsystems.atlassian.net/browse/NAS-142152)).
  A short interruption on the inter-controller NTB link could trigger an unnecessary peer reset or start kernel-level lock recovery. HA now waits longer for the link to recover before treating a brief interruption as a real peer failure.

* Allows toggling ALUA on an iSCSI target when the standby HA controller is unreachable ([NAS-142057](https://ixsystems.atlassian.net/browse/NAS-142057)).
  Administrators could not change the Asymmetric Logical Unit Access (ALUA) setting if the standby controller was offline. ALUA can now be toggled regardless of standby controller reachability.

* Fixes an error that blocked replacing an unavailable disk in a pool ([NAS-141804](https://ixsystems.atlassian.net/browse/NAS-141804)).
  Attempting to replace a disk that had gone unavailable failed with a `'NoneType' object has no attribute 'replace'` error instead of completing the replacement. Disk replacement now handles unavailable disks correctly.

* Fixes the **Session Timeout** setting under **Access Settings** not taking effect ([NAS-143940](https://ixsystems.atlassian.net/browse/NAS-143940)).
  A configured session timeout of several hours had no effect, and the session expired within minutes of switching browser tabs instead. The **Session Timeout** setting now applies for its full configured duration.

* Improves TrueSearch performance on shares with about 1 million files ([NAS-143855](https://ixsystems.atlassian.net/browse/NAS-143855)).
  Searches on very large shares could take seven to eight seconds and time out in the client (for example, Finder), even after moving the search index to faster storage. TrueSearch performance is improved for these large-scale shares.

* Fixes disk image import failures and incorrect size reporting ([NAS-143736](https://ixsystems.atlassian.net/browse/NAS-143736), [NAS-143839](https://ixsystems.atlassian.net/browse/NAS-143839)).
  A disk image exported from a zvol on 25.10 could not be imported after being moved to a 26-BETA.3 system, and importing a 50 GiB disk image showed a **Size** requirement of 50 GiB when the import actually needed 51 GiB. Disk images exported from 25.10 now import correctly on TrueNAS 26, and import now reports the size the target zvol actually needs.

* Fixes Webshare not offering a way to continue when passkey registration fails ([NAS-140894](https://ixsystems.atlassian.net/browse/NAS-140894)).
  If a user aborted or failed passkey registration, Webshare said they could still use Webshare without a passkey but showed no button to proceed, only the **Create Passkey** button. Webshare now offers a way to continue past a failed or abandoned passkey registration.

* Fixes scheduled replication tasks not running automatically ([NAS-142970](https://ixsystems.atlassian.net/browse/NAS-142970)).
  A scheduled replication task ran correctly when started manually, but its cron schedule showed no upcoming runs for the current month, only for the next month, so it never fired automatically. Cron scheduling for replication tasks now includes runs in the current month.

* Fixes the **Storage Dashboard** throwing an error and showing no pools ([NAS-142517](https://ixsystems.atlassian.net/browse/NAS-142517)).
  After upgrading, the **Storage Dashboard** could throw a `class_special_usable` property error and display no pools when some pools had special vdevs and others did not. The dashboard now handles pools with and without special vdevs correctly.

* Fixes compound `AND`/`!=` filters not excluding matching events in the audit log search ([NAS-142222](https://ixsystems.atlassian.net/browse/NAS-142222)).
  Searching SMB audit logs with a filter like `Event != "Authentication" AND Event != "Close"` still returned **Authentication** events in the results. Compound filters now correctly exclude the events they specify.

* Fixes applying ACLs to app storage paths that already contain data ([NAS-142117](https://ixsystems.atlassian.net/browse/NAS-142117)).
  Editing the ACL on an already-running app mount path could fail with `[EFAULT]`/`[EPERM]` errors stating that the path contains existing data and force was not specified, but the UI had no way to select the force option. ACL edits on app mount paths now work without this error.

* Fixes app upgrade jobs reporting success when the image pull fails ([NAS-142191](https://ixsystems.atlassian.net/browse/NAS-142191)).
  Upgrading a custom app whose image pull failed still finished the job with a **SUCCESS** status and a message that the app was upgraded and redeployed, even though nothing changed. The failure was previously logged only to `/var/log/app_lifecycle.log` and never reached the job status shown in the UI. The job now reports failure when the image pull does not succeed.

* Fixes the NVMe-TCP service generating an invalid configuration when a subsystem uses associated hosts ([NAS-141762](https://ixsystems.atlassian.net/browse/NAS-141762)).
  Adding a namespace to an NVMe-TCP subsystem configured with associated hosts could reinitialize the kernel NVMe target with a configuration that conflicted with the associated-hosts setting, logging `Can't set allow_any_host when explicit hosts are set!` and preventing new namespaces from working. The service now generates a configuration consistent with associated hosts.

* Fixes migrated LXC containers no longer working after the `.ix-virt` dataset is deleted ([NAS-141666](https://ixsystems.atlassian.net/browse/NAS-141666)).
  Containers migrated from Incus were not tracked in `/mnt/.truenas_containers` the way newly created containers are, so after the `.ix-virt` dataset was removed, the migrated containers stopped working and could not even be deleted. Migrated containers are now tracked correctly so they keep working after migration.

* Fixes a virtual machine installation media upload ending up as a 0-byte file ([NAS-141825](https://ixsystems.atlassian.net/browse/NAS-141825)).
  Uploading installation media for a new VM could complete with the resulting file at 0 bytes instead of the expected image size. Uploaded installation media now saves with the correct file size.

* Fixes Docker failing to pull larger images inside a privileged LXC container ([NAS-141470](https://ixsystems.atlassian.net/browse/NAS-141470)).
  Docker running inside an LXC container with **ID Map Type** set to **Privileged** could fail to pull nontrivial images. Docker can now pull these images inside a privileged container.

* Fixes `mail.send` omitting Cc recipients from the outgoing email ([NAS-141845](https://ixsystems.atlassian.net/browse/NAS-141845)).
  `mail.send` added Cc addresses only to the `Cc:` header, but SMTP delivery is driven by the envelope recipient list, which was built from the To addresses alone. Cc recipients never received the email even though they appeared to be included. Cc addresses are now added to the SMTP envelope so they receive the email.

* Fixes Docker failing to configure for **Apps** on every reboot after upgrading to 26-BETA.1 or 26-BETA.2 ([NAS-141446](https://ixsystems.atlassian.net/browse/NAS-141446)).
  After upgrading, Docker configuration for the **Apps** service could fail on boot, and the only workaround was to unset and reselect the apps pool, which had to be repeated after every reboot. Docker now configures correctly for **Apps** on boot.

* Fixes alert emails that were not RFC 5322 compliant and could bounce from Gmail ([NAS-141699](https://ixsystems.atlassian.net/browse/NAS-141699)).
  Alert emails formatted in a way that violated RFC 5322 could be rejected by providers like Gmail, so the alert never reached the recipient. Alert emails are now formatted to comply with RFC 5322.

* Fixes Webshare blocking a quick re-login after a session disconnect on the TrueNAS Connect Free tier ([NAS-141712](https://ixsystems.atlassian.net/browse/NAS-141712)).
  The Free tier allows only a single Webshare session, so closing a tab or losing network connection could lock a user out of logging back in immediately, forcing them to wait for a long timeout or a service restart. Users can now log back in promptly after a session disconnect.

* Fixes invalid rclone configuration files caused by unescaped special characters ([NAS-142234](https://ixsystems.atlassian.net/browse/NAS-142234)).
  Generating rclone configuration files by hand could produce an invalid INI file when a setting contained special characters. Configuration files are now generated with `configparser`, which escapes special characters correctly.

* Fixes the dashboard network throughput graph showing data from only one interface in a bond ([NAS-142731](https://ixsystems.atlassian.net/browse/NAS-142731)).
  The network throughput graph on the dashboard displayed traffic for only one member of a bonded interface instead of the combined total, so it never showed the bond's actual maximum speed. The graph now reflects throughput for all interfaces in the bond.

* Fixes an app keeping an invalid NVIDIA GPU UUID after the GPU is replaced ([NAS-142006](https://ixsystems.atlassian.net/browse/NAS-142006)).
  After replacing a NVIDIA GPU in the system, an existing app could keep referencing the old GPU UUID instead of the new one, even though the system correctly reported the new GPU. Apps now pick up the replacement GPU UUID correctly.

* Fixes a scrub-paused alert that fires too early and shows the literal text `'pool'` instead of the pool name ([NAS-142198](https://ixsystems.atlassian.net/browse/NAS-142198)).
  Pausing a scrub for only a few minutes could trigger the alert meant for a scrub paused more than eight hours, and the alert text showed the placeholder `'pool'` rather than the actual pool name. The alert now fires only after eight hours and shows the correct pool name.

* Fixes the **Apps** dataset preset overwriting the **Case Insensitive** and **Atime** choices for a user ([NAS-141792](https://ixsystems.atlassian.net/browse/NAS-141792)).
  Selecting **Case Insensitive** and leaving **Atime** enabled in Advanced Settings while using the **Apps** dataset preset saved the dataset as case-sensitive with **Atime** disabled instead. The preset now keeps these user-configured settings.

* Fixes the storage dashboard disk health panel becoming corrupted when not all pool devices report SMART values ([NAS-141753](https://ixsystems.atlassian.net/browse/NAS-141753)).
  If any device in a pool lacked SMART values, the disk health panel display could become corrupted. The panel now displays correctly even when some devices have no SMART data.

* Fixes Webshare failing to generate share links for files with Chinese file names or paths ([NAS-142148](https://ixsystems.atlassian.net/browse/NAS-142148)).
  Webshare could not create a share link when the file name or path contained Chinese characters. Share links now work correctly for these file names and paths.

* Fixes high CPU usage caused by console CLI redraw when a key input gets stuck ([NAS-141550](https://ixsystems.atlassian.net/browse/NAS-141550)).
  A stuck physical key, or a stuck virtual key sent over IPMI or another out-of-band method, could lock the console CLI menu process to 100% of a CPU thread. The CLI now handles stuck key input without pegging the CPU.

* Identifies USB passthrough devices by their physical port in the VM and Container UI ([NAS-142433](https://ixsystems.atlassian.net/browse/NAS-142433)).
  USB passthrough devices were identified only by vendor and product ID, which cannot tell two identical devices apart and can change after a replug. The device picker now identifies devices by their physical port, which survives replugs and reboots and distinguishes identical devices.

* Improves consistency of the pool usage indicator between the **Dashboard** and **Storage Dashboard** ([NAS-142168](https://ixsystems.atlassian.net/browse/NAS-142168)).
  The same vdev usage percentage could show as a normal green indicator on the **Dashboard** while showing as an orange warning with a red gauge on the **Storage Dashboard**, using different thresholds in each place. The two dashboards now use consistent usage thresholds.

* Updates Go to 1.25.12 for TrueSearch to include upstream security fixes ([NAS-141713](https://ixsystems.atlassian.net/browse/NAS-141713)).
  TrueSearch built against an older Go release that has since received important security fixes. TrueSearch now builds with Go 1.25.12 or later.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 27 changelog or visit the <a href="https://ixsystems.atlassian.net/issues?filter=14697" target="_blank">TrueNAS 27-RC.1 Changelog</a> in Jira.

{{< /expand >}}

{{< trademark-notice s3="true" >}}

  </div>

  <div data-tab-id="known-issues" data-tab-label="Known Issues">

{{< hint type="important" title="Known Issues in 27" >}}
These are ongoing issues that can affect multiple versions in the 27 series.
<br> When resolved, issues move to **Notable Changes** for the appropriate release.
{{< /hint >}}

### Current Known Issues

* The **Backup Tasks** dashboard card does not display **TrueCloud Backup** or **Periodic Snapshot** tasks, even when those tasks are configured and have completed successfully.
  The tasks run normally and appear as expected on the **Data Protection** screen; only the dashboard card omits them.
  Other task types, such as Replication and Cloud Sync, appear on the card as expected.
* Upgrading to TrueNAS 27 can disrupt two-factor authentication (2FA) for any account with a stored token interval other than 30 or 60 seconds. TrueNAS 27 supports only these two intervals and clears the stored 2FA secret for any affected account during the upgrade. A non-standard interval can come from the API, or from the global 2FA interval setting in TrueNAS releases before 24.04, which applied a single interval to every 2FA account on the system and persists across upgrades. The current web interface always uses a 30-second interval. See [Two-Factor Authentication](#two-factor-authentication) for who is affected and how to restore access.

* TrueSearch indexing runs as a background task with no progress indicator ([NAS-144243](https://ixsystems.atlassian.net/browse/NAS-144243)).
  After you enable TrueSearch for WebShare or **Enable Search (Spotlight)** for SMB, TrueNAS indexes the shares in the background without showing a job or progress.
  Indexing can use significant CPU and disk I/O while it runs, and searches can be very slow or time out until indexing finishes.
  Searches return results during indexing, and performance returns to normal after indexing completes. The time this takes depends on the number of files.
  For best performance, always keep the TrueSearch index on SSD-backed storage.

<a href="https://ixsystems.atlassian.net/issues/?filter=14776" target="_blank">See the latest status on Jira</a> for public issues discovered in TrueNAS 27 that are being resolved in a future TrueNAS release.

See the [Release Notes](https://forums.truenas.com/c/release-notes/13) section of the TrueNAS forum for ongoing updates about known issues, investigations, and statistics about TrueNAS releases.

  </div>

  <div data-tab-id="major-features" data-tab-label="27 Major Features">

{{< include file="/static/includes/27FeatureList.md" >}}

  </div>
  <div data-tab-id="full-changelog" data-tab-label="Full 27 Changelog">
<!-- CSV Changelog Table with Version Support -->
<div id="csv-changelog-container"></div>
  </div>

  <div data-tab-id="deprecations" data-tab-label="Deprecations">

{{< include file="/static/includes/DeprecationsList.md" >}}

For additional resources, see the [Feature Deprecations]({{< ref "Deprecations" >}}) page.

  </div>

</div>

<!-- Linkable Tab Box -->
<div id="release-tabs-container"></div>

<script src="/js/linkable-tabs.js?v=4.8"></script>
<script src="/js/linkable-tabs-init.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    initializeHugoTabs('release-tab-content-source', 'release-tabs-container', '27.0.0');
});
</script>

<!-- CSV Changelog Table Script - Load outside tab content to prevent redeclaration -->
{{< changelog-scripts >}}
<script>
// Initialize changelog table for version
initializeChangelogTableForTabs('27');
</script>

## Upgrading TrueNAS {#upgrading}

<!-- Hugo-processed content for upgrade notes tab box -->
<div style="display: none;" id="tab-content-source">
  <div data-tab-id="upgrade-prep" data-tab-label="Preparing to Upgrade">

{{< include file="/static/includes/UpgradeNotesBoilerplate.md" >}}

* The TrueNAS REST API is removed in TrueNAS 27. Systems still using the REST API must migrate to the JSON-RPC 2.0 WebSocket API before upgrading. See [API Changes](#api-changes) for migration guidance and details about API authentication improvements in TrueNAS 27.
* TrueNAS 27 supports only 30 and 60 second two-factor authentication (2FA) token intervals. Upgrading from 25.10 clears the stored 2FA secret for any account with a different interval, and that account has no working 2FA until the user sets it up again. Renew the 2FA secret for affected accounts before upgrading. See [Two-Factor Authentication](#two-factor-authentication).
* Legacy virtual machines created from the **Instances** screen, still shown on the **Containers** screen in TrueNAS 25.10, are not migrated to TrueNAS 27. The VM disk stays on the pool, but you must re-create the VM and reattach the disk. Record each VM configuration and take a snapshot before upgrading. Containers migrate automatically at the first boot after upgrading, except on HA-capable TrueNAS Enterprise systems. See [Containers and Virtual Machines](#containers-virtual-machines).

{{< include file="/static/includes/AppsUnversionedAdmonition.md" >}}

  </div>

  <div data-tab-id="api-changes" data-tab-label="API Changes">

### API Improvements in TrueNAS 27

#### REST API Removal

{{< include file="/static/includes/RESTAPIDeprecationNotice.md" >}}

{{< include file="/static/includes/APIDocs.md" >}}

You can access TrueNAS API documentation in the web interface by clicking <i class="material-icons" aria-hidden="true" title="laptop" style="vertical-align: top;">laptop</i> **My API Keys** on the top right toolbar <i class="material-icons" aria-hidden="true">account_circle</i> user settings dropdown menu to open the **User API Keys** screen.
Click **API Docs** to view API documentation.

#### Improved API Authentication

TrueNAS 27 introduces `auth.login_ex` as a unified WebSocket API authentication method that supports password (`PASSWORD_PLAIN`), API key (`API_KEY_PLAIN`), OTP token (`OTP_TOKEN`), and the new SCRAM-SHA-512 (`SCRAM`) mechanism. SCRAM provides mutual authentication between client and server without transmitting raw key material.

The legacy `auth.login` and `auth.login_with_api_key` methods are deprecated and scheduled for removal in TrueNAS 28. Their functionality is fully replaced by `auth.login_ex`, which continues to support `API_KEY_PLAIN` and the other non-SCRAM mechanisms beyond TrueNAS 28. SCRAM is the recommended choice for new clients that can adopt it.

See the [SCRAM Authentication primer](https://github.com/truenas/middleware/blob/stable/27/docs/source/accounts/scram_authentication.rst) for guidance on implementing SCRAM in custom API clients and migrating pre-TrueNAS 26 API keys to the optimized precomputed format.

For the full list of deprecated and removed API methods, see [Feature Deprecations]({{< ref "Deprecations" >}}).

  </div>

  <div data-tab-id="two-factor-authentication" data-tab-label="Two-Factor Authentication">

### Two-Factor Authentication Interval Change

TrueNAS 27 restricts the two-factor authentication (2FA) token interval to 30 or 60 seconds. TrueNAS 27 validates Time-based One-Time Password (TOTP) login codes and accepts only these two intervals.

A non-standard interval could have been set through the API, or through the global 2FA setting in TrueNAS releases before 24.04, where the web interface exposed an editable interval field that applied a single value to every 2FA account on the system. That value persists across upgrades. The current web interface always sets a 30-second interval and no longer exposes this field, so 2FA configured through the UI on TrueNAS 24.04 or later uses the supported 30-second interval. A non-standard interval worked for web interface logins in earlier releases but stops working after upgrading to TrueNAS 27. Both local accounts and directory services (Active Directory or LDAP) accounts are in scope.

During the upgrade, TrueNAS clears the stored 2FA secret and resets the interval to 30 for any affected account. That account has no working 2FA until the user sets up 2FA again.

To avoid any interruption, affected users re-enroll before upgrading. Go to **Credentials > Two Factor Auth**, click **Renew 2FA Secret**, then scan the new QR code with an authenticator app. The renewed secret uses the default 30-second interval. If you are not sure whether an account is affected, renew the 2FA secret for that account anyway. A renewal is safe for accounts that are not affected.

To restore 2FA for an affected account after upgrading:

- On standard systems, where 2FA is not required to log in, the user signs in with their password, then re-enrolls 2FA at **Credentials > Two Factor Auth**.
- On systems that require 2FA to log in (for example, STIG mode), an administrator issues a one-time password for the affected user. An administrator who can still sign in generates it at **Credentials > Users**: select the affected user, then click **Generate One-Time Password** on the **Password** widget. If every administrator is locked out, an administrator with console access generates it from the console:

  {{< cli >}}  
  midclt call auth.generate_onetime_password '{"username": "*account-name*"}'
  {{< /cli >}}

  Replace {{< cli >}}*account-name*{{< /cli >}} with the name of the affected user account. The command returns a one-time password (for example, `1_nIaCpK-OhJPNQ-I6BfKr-29CyQB`). The user enters it in place of their password at the login screen, then reconfigures 2FA at **Credentials > Two Factor Auth**.

  </div>

  <div data-tab-id="containers-virtual-machines" data-tab-label="Containers and Virtual Machines">

### Containers and Virtual Machines

#### Containers

LXC containers, introduced as an experimental feature in earlier TrueNAS releases, are fully supported in TrueNAS 27.
Due to backend technology changes in TrueNAS 27, containers on the **Containers** screen require migration.
Containers migrate automatically at the first boot after upgrading, except on HA-capable TrueNAS Enterprise systems.
Contact [TrueNAS Enterprise Support](https://www.truenas.com/support/) if you have containers on a TrueNAS Enterprise system that does not migrate them.
See [Migrating Containers from TrueNAS 25.10]({{< ref "/Containers/ManagingContainers.md#migrating-containers-from-truenas-2510" >}}) for what TrueNAS migrates.

TrueNAS 27 adds the following container improvements:

- **Enterprise HA support** — Containers can now fail over between HA controllers ([NAS-138309](https://ixsystems.atlassian.net/browse/NAS-138309)).
  HA container failover requires a **static IP configuration**. Containers using DHCP do not fail over.
- **GPU passthrough** — NVIDIA and other supported GPU devices can now be assigned to LXC containers from the container configuration screen ([NAS-138569](https://ixsystems.atlassian.net/browse/NAS-138569), [NAS-138570](https://ixsystems.atlassian.net/browse/NAS-138570), [NAS-138700](https://ixsystems.atlassian.net/browse/NAS-138700)).
- **USB and PCIe passthrough fixes** — A regression that prevented USB and PCIe device passthrough to containers and VMs is resolved in 27.0.0 ([NAS-139045](https://ixsystems.atlassian.net/browse/NAS-139045), [NAS-139356](https://ixsystems.atlassian.net/browse/NAS-139356)).

See [Containers]({{< ref "/Containers/ManagingContainers.md" >}}) for configuration details.

#### Virtual Machines

Legacy virtual machines from the **Instances** screen, still shown on the **Containers** screen in TrueNAS 25.10, are not automatically migrated to TrueNAS 27.
No migration tool, wizard, or notification exists for these VMs.
TrueNAS does not preserve the VM configuration, UEFI variables, or Trusted Platform Module (TPM) state.
The VM disk remains on the pool.

Before upgrading, while still running TrueNAS 25.10, record each VM configuration and zvol name, and take a recursive snapshot of the pool the instances use.
See [Preparing to Upgrade to TrueNAS 27](https://www.truenas.com/docs/scale/25.10/scaletutorials/virtualmachines/#preparing-to-upgrade-to-truenas-27) in the TrueNAS 25.10 documentation.

After upgrading, see [Migrating Legacy VMs to Virtual Machines]({{< ref "/VirtualMachines/ManagingVMs.md#migrating-legacy-vms-to-virtual-machines" >}}) to re-create the VM and reattach the VM disk.

  </div>

  <div data-tab-id="disk-health-management" data-tab-label="Drive Health Management">

### Drive Health Management

TrueNAS monitors the condition of installed HDD and SSD drives (SAS, SATA, and NVMe) through three integrated layers:

- **ZFS** detects sudden failures in real time during active read and write operations and marks affected vdevs or disks as faulted immediately.
- **TrueNAS Middleware** polls SMART data from every drive every 90 minutes. When a polled attribute crosses a failure threshold, TrueNAS generates an alert.
- **Alert logic** filters incoming SMART and ZFS data to suppress known-benign attribute fluctuations, reducing false-positive alerts by approximately 50% compared to prior releases.

Drive health status is visible on the [**Disk Health**]({{< ref "/Storage/StorageDashboardScreens.md#disk-health-widget" >}}) card on the **Storage** dashboard. Active alerts appear in the **Alerts** panel with details on the affected disk and recommended next steps.

Community Edition users can supplement automated monitoring with manual SMART tests run via cron jobs or the `smartctl` command-line tool. Third-party tools such as [Scrutiny](https://apps.truenas.com/catalog/scrutiny_community/) are also available from the TrueNAS Apps catalog.

See [Drive Health Management]({{< ref "/Storage/Disks/DriveHealthManagement.md" >}}) for full details.

  </div>

  <div data-tab-id="upgrade-paths" data-tab-label="Upgrade Paths">

### Upgrade Paths

{{< include file="/static/includes/27UpgradeMethods.md" >}}

{{< include file="/static/includes/SCALEUpgradePaths.md" >}}
  </div>  
  <div data-tab-id="migrating-from-tn13" data-tab-label="Migrating from TrueNAS 13.0 or 13.3">

### Migrating from TrueNAS 13.0 or 13.3

{{< include file="/static/includes/MigrateCOREtoSCALEWarning.md" >}}

Depending on the specific system configuration, migrating from a FreeBSD-based TrueNAS version can be a straightforward or complicated process.
See the [Migration articles]({{< ref "/GettingStarted/Migrate/" >}}) for cautions and notes about differences between each software and the migration process.

{{< enterprise >}}
{{< include file="/static/includes/EnterpriseMigrationSupport.md" >}}

{{< include file="/static/includes/iXsystemsSupportContact.md" >}}
{{< /enterprise >}}
  </div>  
</div>

<!-- Linkable Tab Box -->
<div id="upgrade-notes-container"></div>

<script src="/js/linkable-tabs.js?v=4.8"></script>
<script src="/js/linkable-tabs-init.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    initializeHugoTabs('tab-content-source', 'upgrade-notes-container', 'upgrade-prep');
});
</script>

## Component Versions and ZFS Feature Flags {#component-versions-feature-flags}

<!-- Hugo-processed content for component versions tab box -->
<div style="display: none;" id="component-tab-content-source">
  <div data-tab-id="software-component-versions" data-tab-label="Software Component Versions">

### Software Component Versions {#component-versions-tab}

Click the component version number to see release notes for that component.

{{< component-versions "27" >}}

\*TrueNAS (25.10 and later) includes the [NVIDIA open GPU kernel module drivers](https://github.com/NVIDIA/open-gpu-kernel-modules).
  These drivers work with Turing and later GPUs.
  Earlier architectures (Pascal, Maxwell, Volta) are not compatible.
  </div>

  <div data-tab-id="zfs-feature-flags" data-tab-label="ZFS Feature Flags">

### OpenZFS Feature Flags

TrueNAS integrates many features provided by the upstream [OpenZFS project](https://openzfs.org/wiki/Main_Page).
Any new feature flags introduced since the previous OpenZFS version that was integrated into TrueNAS (OpenZFS 2.3.9) are listed below:

{{< truetable class="tn-blue" >}}
| Feature Flag | GUID | Notes |
|--------------|------|-------|
| `block_cloning_endian` | [com.truenas:block_cloning_endian](https://openzfs.github.io/openzfs-docs/man/v2.4/7/zpool-features.7.html#block_cloning_endian) | Corrects ZAP entry endianness issues in the Block Reference Table (BRT) used by block cloning. Read-only compatible. |
| `dynamic_gang_header` | [com.klarasystems:dynamic_gang_header](https://openzfs.github.io/openzfs-docs/man/v2.4/7/zpool-features.7.html#dynamic_gang_header) | Enables larger gang headers based on pool sector size. Not read-only compatible; must be manually enabled. |
| `physical_rewrite` | [com.truenas:physical_rewrite](https://openzfs.github.io/openzfs-docs/man/v2.4/7/zpool-features.7.html#physical_rewrite) | Enables physical block rewriting that preserves logical birth times, reducing incremental send stream sizes. Read-only compatible. |
{{< /truetable >}}

For more details on feature flags, see [OpenZFS Feature Flags](https://openzfs.github.io/openzfs-docs/Basic%20Concepts/Feature%20Flags.html) and [OpenZFS zpool-feature.7](https://openzfs.github.io/openzfs-docs/man/7/zpool-features.7.html).
  </div>  
</div>

<!-- Linkable Tab Box -->
<div id="component-tabs-container"></div>

<script src="/js/linkable-tabs.js?v=4.8"></script>
<script src="/js/linkable-tabs-init.js"></script>
<script src="/js/jump-to-button-fix.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    initializeHugoTabs('component-tab-content-source', 'component-tabs-container', 'software-component-versions');
});
</script>
