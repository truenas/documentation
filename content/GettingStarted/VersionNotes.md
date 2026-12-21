---
title: "25.10 (Goldeye) Version Notes"
description: "Highlights, change log, and known issues for TrueNAS 25.10 releases."
weight: 10
aliases:
- /gettingstarted/scalereleasenotes/
related: false
use_jump_to_buttons: true
jump_to_buttons:
  - text: "Latest Changes"
    anchor: "25.10.10"
    icon: "fiber-new"
  - text: "Known Issues"
    anchor: "known-issues"
    icon: "warning"
  - text: "25.10 Major Features"
    anchor: "major-features"
    icon: "new-releases"
  - text: "Full 25.10 Changelog"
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
  <div data-tab-id="25.10.10" data-tab-label="25.10.10">

December 22, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.10!
This maintenance release updates Samba to fix two security vulnerabilities and updates the Linux kernel to v6.12.122, which fixes at least 565 upstream CVEs. It also fixes a disk reservation race during forced failover takeovers on TrueNAS Enterprise HA systems, speeds up NVMe disk reservation commands, fixes a ZFS kernel thread that looped continuously while a pool was suspended, and removes the **Default TrueNAS Controller** checkbox from the **Failover** form.

**Notable changes:**

* Updates Samba to fix two security vulnerabilities ([NAS-145915](https://ixsystems.atlassian.net/browse/NAS-145915)).
  The update fixes [CVE-2026-135115](https://www.samba.org/samba/security/CVE-2026-135115.html), where a local unprivileged user could get a DCE/RPC session as `NT AUTHORITY\SYSTEM` over the local RPC sockets of Samba, and [CVE-2026-125632](https://www.samba.org/samba/security/CVE-2026-125632.html), where an anonymous client could read up to 8 KiB of server memory per request through the `svcctl` RPC service. The first issue allows a takeover of the domain on an Active Directory domain controller. The second issue was used to steal password hashes, machine passwords, and SMB session keys.

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.122) to address upstream CVEs ([NAS-145909](https://ixsystems.atlassian.net/browse/NAS-145909)).
  The update fixes at least 565 upstream CVEs. CVEs for this kernel are still being assigned, so the final count could be higher. The highest-rated fixes include CVE-2026-143152 and CVE-2026-143522 (both CVSS 9.8), a TCP issue with segments coalesced after a FIN and an overflow of the receive header offset during tunnel decapsulation. The TCP fixes are reachable by any network peer, the NVMe-oF fix by NVMe-oF hosts when the service is on, and the SMB client fix by a mounted SMB server. The other critical issues need features that TrueNAS does not set up, such as tunnels, IPv6 BIG TCP, NFS over RDMA as a client, or the SRP target, or a Broadcom SoC network driver that TrueNAS does not build. None of these CVEs is in the CISA Known Exploited Vulnerabilities catalog.

* Fixes a race that could let a TrueNAS Enterprise HA controller report disk reservations that it did not hold ([NAS-145895](https://ixsystems.atlassian.net/browse/NAS-145895)).
  During a forced failover takeover while the other controller was still running, `fenced` could count a disk as reserved while the other controller still held it. The new active controller then imported the pool on disks that rejected its writes, which caused ZFS write errors and checksum errors and could damage data when the takeover happened under a high write load. `fenced` now checks that it holds each disk after it takes the reservation and tries again up to three times. If another controller still holds a disk, `fenced` stops the takeover and TrueNAS does not import the pool. A controller that lost a disk no longer takes it back from the new active controller.

* Improves the speed of NVMe disk reservation commands on TrueNAS Enterprise HA systems ([NAS-145934](https://ixsystems.atlassian.net/browse/NAS-145934)).
  `fenced` sends reservation commands to all disks from several threads, but the commands ran one at a time because each one held the Python global interpreter lock during the system call. Commands to disks on different HBAs, and to native NVMe disks, can now overlap. On a test system with 26 NVMe disks, refreshing the reservation keys of all disks took about half as long (1.14 seconds before and 0.55 seconds after).

* Fixes a ZFS kernel thread looping continuously while a pool is suspended ([NAS-145914](https://ixsystems.atlassian.net/browse/NAS-145914)).
  When a pool suspended, the `txg_sync_thread` kernel thread kept running in a busy loop instead of waiting, and a pool could stay stuck in that state. This is a fix from upstream OpenZFS.

* Removes the **Default TrueNAS Controller** checkbox from the **Failover** form on TrueNAS Enterprise HA systems ([NAS-141694](https://ixsystems.atlassian.net/browse/NAS-141694)).
  The checkbox had no real use case and could confuse users, potentially causing an unexpected failover event.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=14817" target="_blank">TrueNAS 25.10.10 (Goldeye) Changelog</a> in Jira.

  </div>
  <div data-tab-id="25.10.1-25.10.9" data-tab-label="25.10.1 – 25.10.9">

{{< expand "25.10.9 Notable Changes" "v" >}}

December 15, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.9!
This maintenance release updates the Linux kernel to v6.12.120, which includes the fix for NFS2ROOT (CVE-2026-99362), and updates Samba to fix three security vulnerabilities. It also fixes a Web Shell file descriptor leak that could stop the web interface from loading.

**Notable changes:**

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.120) to address upstream CVEs.
  The update includes the fix for CVE-2026-99362 (NFS2ROOT), a heap overflow in the Linux NFS server that affects NFSv4.1 and NFSv4.2. See the [NFS2ROOT impact statement](https://security.truenas.com/scale/impact-statements/cve-2026-99362-nfs2root/) for affected versions and mitigations.

* Updates Samba to fix three security vulnerabilities and removes AES-128-GMAC SMB signing ([NAS-145757](https://ixsystems.atlassian.net/browse/NAS-145757)).
  The update fixes [CVE-2026-120972](https://www.samba.org/samba/security/CVE-2026-120972.html), where a client could reauthenticate an existing SMB session as a different user, [CVE-2026-126983](https://www.samba.org/samba/security/CVE-2026-126983.html), where AES-128-GMAC signing reuses nonces on SMB3 session binds (multichannel), and [CVE-2026-120378](https://www.samba.org/samba/security/CVE-2026-120378.html), where a domain controller could crash `winbindd` with an invalid domain index in a name lookup. The nonce reuse cannot be fixed without a protocol change, so Samba no longer supports AES-128-GMAC signing. The default SMB3 signing algorithms are now AES-128-CMAC and HMAC-SHA256, and an existing configuration that lists AES-128-GMAC ignores it with a warning.

* Fixes **Shell** sessions leaking terminal file descriptors ([NAS-145376](https://ixsystems.atlassian.net/browse/NAS-145376)).
  Each **Shell** session opened a pseudoterminal file descriptor in `middlewared` and did not close it. This applied to host, app, VM, and instance shells. After many sessions, `middlewared` reached its open file limit, the web interface stopped at "Connecting to TrueNAS", and API connections timed out. TrueNAS now closes the descriptor when the session ends.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=14812" target="_blank">TrueNAS 25.10.9 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10.8 Notable Changes" "v" >}}

November 5, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.8!
This release updates the Linux kernel to address more than 1,600 upstream CVEs. It also fixes a dataset passphrase exposure in internal job arguments, NVMe over TCP I/O errors on large transfers, and SMB, rsync, Cloud Sync, TrueNAS Connect, and Apps issues.

**Notable changes:**

* Fixes an issue that exposed dataset passphrases in plain text in internal job arguments ([NAS-144783](https://ixsystems.atlassian.net/browse/NAS-144783)).
  When a passphrase-encrypted dataset was unlocked from the web interface, the passphrase was stored unredacted in the arguments of an internal `zfs.dataset.bulk_process` job. TrueNAS now treats these arguments as secret so the passphrase no longer appears in job details.

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.113) ([NAS-143852](https://ixsystems.atlassian.net/browse/NAS-143852), [NAS-144791](https://ixsystems.atlassian.net/browse/NAS-144791)).
  This update fixes more than 1,600 upstream CVEs. Several of these are critical or high severity issues in components TrueNAS uses.
  Key fixes include:

  * NFS server: Fixes several use-after-free errors where the server freed client state while another operation still used it ([CVE-2026-89662](https://www.cve.org/CVERecord?id=CVE-2026-89662), [CVE-2026-89658](https://www.cve.org/CVERecord?id=CVE-2026-89658), [CVE-2026-89659](https://www.cve.org/CVERecord?id=CVE-2026-89659), [CVE-2026-89660](https://www.cve.org/CVERecord?id=CVE-2026-89660), [CVE-2026-90036](https://www.cve.org/CVERecord?id=CVE-2026-90036), [CVE-2026-90037](https://www.cve.org/CVERecord?id=CVE-2026-90037), and [CVE-2026-89708](https://www.cve.org/CVERecord?id=CVE-2026-89708)).
  * NFS lock manager: Fixes a use-after-free error ([CVE-2026-89485](https://www.cve.org/CVERecord?id=CVE-2026-89485)).
  * Kerberos-protected NFS: Fixes memory errors when the server processes malformed Kerberos messages ([CVE-2026-89551](https://www.cve.org/CVERecord?id=CVE-2026-89551) and [CVE-2026-89542](https://www.cve.org/CVERecord?id=CVE-2026-89542)).
  * NVMe over TCP: Fixes missing length checks on data a host sends ([CVE-2026-89482](https://www.cve.org/CVERecord?id=CVE-2026-89482)) and a heap overflow in NVMe-oF authentication ([CVE-2026-98725](https://www.cve.org/CVERecord?id=CVE-2026-98725)).
  * Network stack: Fixes errors in how IP fragments are queued ([CVE-2026-74662](https://www.cve.org/CVERecord?id=CVE-2026-74662)), BIG TCP aggregation ([CVE-2026-80725](https://www.cve.org/CVERecord?id=CVE-2026-80725)), an IPv4 checksum offset that a guest could use to corrupt host memory ([CVE-2026-99999](https://www.cve.org/CVERecord?id=CVE-2026-99999)), an IPv6 use-after-free error ([CVE-2025-40158](https://www.cve.org/CVERecord?id=CVE-2025-40158)), and an [IPv4 TCP use-after-free error](https://security.truenas.com/scale/impact-statements/cve-2026-98432-tcp-uaf/) (CVE-2026-98432).
  * `io_uring`: Fixes a use-after-free error in a task the kernel runs for the submission queue ([CVE-2026-98858](https://www.cve.org/CVERecord?id=CVE-2026-98858)).

* Fixes an issue where large NVMe over TCP transfers failed and caused I/O errors on connected hosts ([NAS-144298](https://ixsystems.atlassian.net/browse/NAS-144298)).
  The NVMe over TCP target told hosts it had no limit on transfer size, but it rejected any single transfer larger than 4 MiB. Linux hosts that sent larger transfers received I/O errors, which could silently lose data on some file systems such as `ext4`. The target now reports a transfer size limit that hosts follow.

* Fixes an error that prevented changes to SMB service settings when directory services are enabled ([NAS-143595](https://ixsystems.atlassian.net/browse/NAS-143595)).
  An error in the check for NetBIOS alias changes caused any attempt to save a change on the SMB service screen to fail with the error `too many values to unpack (expected 2)`. SMB service settings now save as expected.

* Fixes rsync tasks that failed when the extra options contained quoted values ([NAS-143382](https://ixsystems.atlassian.net/browse/NAS-143382)).
  A change in 25.10.7 caused TrueNAS to use quoted values in the **Extra options** field literally. For example, `--rsync-path="sudo rsync"` was treated as a single command named `sudo rsync` and the task failed. TrueNAS now handles quoted values the same way as in 25.10.6.

* Fixes cloud sync tasks that failed for Backblaze B2 credentials with leading or trailing spaces ([NAS-144662](https://ixsystems.atlassian.net/browse/NAS-144662)).
  Spaces copied along with a Backblaze B2 key could cause an invalid authorization token error when TrueNAS verified the credential or ran the task. TrueNAS now removes leading and trailing spaces from credential values before it uses them.

* Fixes certificate generation that failed when the certificate authority responded slowly ([NAS-144031](https://ixsystems.atlassian.net/browse/NAS-144031)).
  Requests from TrueNAS to TrueNAS Connect timed out after 15 seconds, which was not always long enough when the certificate authority was slow. This caused certificate generation to fail. TrueNAS now waits up to 55 seconds for a response.

* Fixes apps that kept an invalid NVIDIA GPU identifier after a GPU replacement ([NAS-142006](https://ixsystems.atlassian.net/browse/NAS-142006)).
  When a GPU was replaced with a different card in the same slot, an app that used it kept the old card identifier and the app failed to start. TrueNAS now updates the stored identifier to match the installed card.
  Edit and save the app, or redeploy it, to apply the updated identifier.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=14737" target="_blank">TrueNAS 25.10.8 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10.7 Notable Changes" "v" >}}

September 2, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.7!

**Notable changes:**

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.105).

* Fixes an NFS server hang that could stop the server from expiring clients ([NAS-142112](https://ixsystems.atlassian.net/browse/NAS-142112)).
  A leaked callback reference on an NFSv4 delegation could leave client teardown waiting forever. After this happened, no further NFSv4 client cleanup could complete, and the `rpc.nfsd` process could not be stopped without a system reboot. A brief network interruption on a client that held a write delegation was enough to trigger it. This release includes two upstream kernel fixes that prevent the leak.

* Fixes a kernel panic in the NFS server that could occur when a client's dropped connection caused the same request to arrive twice ([NAS-142560](https://ixsystems.atlassian.net/browse/NAS-142560)).
  If an NFSv4.1 client lost its connection twice in quick succession, two copies of the same request could reach the server at the same time. Both were read from the session reply cache, but one thread could also modify that cached entry while the other read it, which caused a NULL pointer dereference and crashed the system. TrueNAS now leaves the cached reply untouched when replaying it.

* Fixes a crash that could occur when unregistering an iSCSI target while a peer controller was leaving the cluster ([NAS-142264](https://ixsystems.atlassian.net/browse/NAS-142264)).
  On Enterprise HA systems, target unregistration during failover could follow a stale list pointer if another teardown ran at the same time, which crashed the system or corrupted memory. The affected code now restarts its list walk from the beginning after each removal instead of relying on a saved position.

* Fixes a crash that could occur when a task management command arrived while an iSCSI session was being reassigned to a new access control group ([NAS-142258](https://ixsystems.atlassian.net/browse/NAS-142258)).
  An `ABORT_TASK` or other task management request received during session reassignment could dereference a pointer that was temporarily cleared, which crashed the task management thread. TrueNAS now keeps the previous access control group installed until the reassignment finishes.

* Fixes a crash in the iSER (iSCSI over RDMA) target driver that could occur when a connection closed during active I/O ([NAS-142161](https://ixsystems.atlassian.net/browse/NAS-142161)).
  A response posted just before a connection closed could be released twice, and the second release read from memory that had already been reused, which crashed the target. TrueNAS now tracks response ownership correctly so this cannot happen.

* Fixes a crash that could occur when a Fibre Channel target driver was unloaded while a target's enabled state was still being changed ([NAS-142126](https://ixsystems.atlassian.net/browse/NAS-142126)).
  A queued request to enable or disable a target could still run after the target began unregistering, which re-armed a port whose driver was already partially torn down and crashed the system. TrueNAS now blocks queued work for a target once it starts unregistering.

* Fixes an Enterprise HA networking issue that could let both controllers become active for the same IPv6 virtual IP ([NAS-142303](https://ixsystems.atlassian.net/browse/NAS-142303)).
  The VRRP service listened for advertisements on the wrong IPv6 address, so it never received the peer controller's advertisements and considered itself the primary controller for every IPv6 VIP. TrueNAS now binds the listener to the correct address so failover state is tracked correctly.

* Improves resilience to brief Non-Transparent Bridge (NTB) interruptions on Enterprise HA systems ([NAS-142152](https://ixsystems.atlassian.net/browse/NAS-142152)).
  A short NTB packet loss event could trigger an unnecessary cluster reset. TrueNAS now waits up to 60 seconds for the NTB link to recover before treating the peer controller as down.

* Updates ZFS 2.3 from version 2.3.4 to 2.3.9 ([NAS-142153](https://ixsystems.atlassian.net/browse/NAS-142153), [NAS-142538](https://ixsystems.atlassian.net/browse/NAS-142538)).
  This update includes upstream fixes for silent read corruption after block cloning, data loss during redacted replication send, zvol sync writes that did not reach the ZIL, incomplete dRAID rebuilds, and a permission check gap that let a caller open a device without read access. There is no on-disk format change.

* Fixes intermittent "permission denied" errors on NFS shares for users in Active Directory or LDAP environments ([NAS-142228](https://ixsystems.atlassian.net/browse/NAS-142228)).
  A brief winbind or SSSD outage could cause the kernel to cache an empty group list for a user. This stripped that user of access to any share that depended on group membership for up to 30 minutes, even after the directory service recovered. TrueNAS no longer treats these empty replies as valid.

* Fixes an issue where a single unreachable container registry could stop TrueNAS from checking for app updates ([NAS-142192](https://ixsystems.atlassian.net/browse/NAS-142192)).
  If one registry returned an unexpected error, such as a certificate mismatch, the update check stopped for every remaining app. Affected apps could not be upgraded from the web interface until a later check succeeded. TrueNAS now logs the error for the failing image and continues checking the rest.

* Reduces unnecessary restarts of the `ix-vendor` service caused by routine IPv6 network activity ([NAS-142227](https://ixsystems.atlassian.net/browse/NAS-142227)).
  Routers that send frequent IPv6 router advertisements could cause TrueNAS to treat each address lifetime refresh as a new address change, restarting the service every few seconds. TrueNAS now recognizes these refreshes and ignores them.

* Fixes a serialization error in the reporting API when aggregated data was not requested ([NAS-142197](https://ixsystems.atlassian.net/browse/NAS-142197)).
  Calls to `reporting.get_data` with aggregation disabled failed validation and logged a serialization warning instead of returning a clean result. This affected features, such as Dashboard graphs, that request non-aggregated reporting data.

* Fixes an issue where testing an alert service could hide the real reason the test failed ([NAS-140259](https://ixsystems.atlassian.net/browse/NAS-140259)).
  A coding error in the alert service test handler raised an unrelated error before the actual failure reason could be reported, so users saw a misleading message instead of the real cause of a failed test.

* Fixes Cloud Sync tasks that failed to run when cloud credentials contained certain special characters ([NAS-142234](https://ixsystems.atlassian.net/browse/NAS-142234)).
  Some characters in credential values could produce an invalid rclone configuration file, which caused the Cloud Sync task to fail. TrueNAS now escapes these characters when generating the configuration.

* Fixes the snapshot task **Lifetime** field accepting invalid values of `0` and `-1` ([NAS-142610](https://ixsystems.atlassian.net/browse/NAS-142610)).
  The web interface allowed a snapshot task to be saved with a lifetime of zero or a negative number, neither of which is a valid retention period. The field now rejects these values.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues?filter=14691" target="_blank">TrueNAS 25.10.7 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10.6 Notable Changes" "v" >}}

August 12, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.6!
This release updates the Linux kernel and NVIDIA GPU driver to address security vulnerabilities and maintain driver support. It also fixes Fibre Channel crashes on Enterprise systems, false drive self-test alerts, deduplication table pruning errors, and directory services configuration changes.

**Notable changes:**

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.99) ([NAS-142007](https://ixsystems.atlassian.net/browse/NAS-142007)).
  TrueNAS 25.10.6 advances the kernel from v6.12.95 in the previous release to v6.12.99. This update includes fixes for more than 250 upstream CVEs, including several critical issues in components TrueNAS uses: a reference count underflow in the TCP request socket queue ([CVE-2026-53260](https://www.cve.org/CVERecord?id=CVE-2026-53260)), an NFS server failure to release layout state after an unsuccessful lease request ([CVE-2026-53399](https://www.cve.org/CVERecord?id=CVE-2026-53399)), out-of-bounds reads in the NVMe target discovery log page and authentication reply handling ([CVE-2026-64320](https://www.cve.org/CVERecord?id=CVE-2026-64320) and [CVE-2026-64319](https://www.cve.org/CVERecord?id=CVE-2026-64319)), unbounded transfer lengths in the `siw` and `rtrs-srv` RDMA drivers ([CVE-2026-64268](https://www.cve.org/CVERecord?id=CVE-2026-64268) and [CVE-2026-64269](https://www.cve.org/CVERecord?id=CVE-2026-64269)), a traffic control action handling issue ([CVE-2026-64530](https://www.cve.org/CVERecord?id=CVE-2026-64530)), a BPF device map issue with fragmented frames ([CVE-2026-64355](https://www.cve.org/CVERecord?id=CVE-2026-64355)), and an out-of-bounds read in TIPC broadcast acknowledgment handling ([CVE-2026-64450](https://www.cve.org/CVERecord?id=CVE-2026-64450)).

* Updates the NVIDIA GPU driver to version 580.173.02 ([NAS-142008](https://ixsystems.atlassian.net/browse/NAS-142008)).
  The 570 driver branch included in earlier releases reached end of life and does not build against the 6.12.99 kernel. TrueNAS now ships the 580 long-term support branch, which NVIDIA supports through June 2028.

* Fixes crashes when Fibre Channel target mode starts or stops ([NAS-142014](https://ixsystems.atlassian.net/browse/NAS-142014), [NAS-142018](https://ixsystems.atlassian.net/browse/NAS-142018)).
  If the Fibre Channel target driver detached while the adapter still delivered traffic, an incoming login or abort request could reference memory that was already released and crash the system. TrueNAS now checks for this condition and drops or rejects the request instead. TrueNAS also reports an error and leaves target mode disabled when target registration fails, rather than enabling the port anyway.

* Fixes false drive self-test failure alerts and errors when TrueNAS reads drive SMART data ([NAS-140652](https://ixsystems.atlassian.net/browse/NAS-140652), [NAS-141951](https://ixsystems.atlassian.net/browse/NAS-141951)).
  TrueNAS read the oldest NVMe self-test result instead of the newest, so some drives raised a "failed a SMART selftest" alert for a test that did not fail. A drive that returned a self-test entry without a status also produced a `KeyError` that filled `/var/log/middlewared.log` with errors and stopped the SMART alert check from completing. TrueNAS now handles both cases so self-test alerts reflect actual drive results.

* Fixes several issues with deduplication table (DDT) pruning ([NAS-142045](https://ixsystems.atlassian.net/browse/NAS-142045)).
  Pruning could select the wrong entries when the target age matched a histogram boundary, and the youngest age bin did not start at zero, so the age of recent entries could be misjudged. Counters could also overflow on tables with more than two billion entries. Pruning now uses the time the histogram build starts as the age cutoff and handles large tables correctly.

* Fixes the **Save** button that stayed unavailable on the directory services configuration screen ([NAS-138641](https://ixsystems.atlassian.net/browse/NAS-138641)).
  After an upgrade from 25.04 to 25.10, the **Save** button in **Credentials > Directory Services** could stay greyed out no matter which setting changed, which blocked all directory services configuration changes. The button now becomes available when a setting changes.

* Adds the ability to change the ALUA setting when the standby controller is unreachable ([NAS-142057](https://ixsystems.atlassian.net/browse/NAS-142057)).
  On Enterprise HA systems, TrueNAS blocked changes to the ALUA setting when it could not reach the standby controller. Administrators can now turn ALUA on or off while the standby controller is down.

* Improves failover speed by moving a remote disk scan out of the critical failover path ([NAS-141988](https://ixsystems.atlassian.net/browse/NAS-141988), [NAS-140406](https://ixsystems.atlassian.net/browse/NAS-140406)).
  On Enterprise HA systems, failover asked the other controller to rescan its disks before it imported the pool, which could stall failover for a minute or more while services stayed offline. The request now runs outside the critical failover section and does not wait for a response.

* Fixes audit entry parsing that could restart the audit handler ([NAS-139610](https://ixsystems.atlassian.net/browse/NAS-139610)).
  A local authentication event could produce an audit message with a `hostname` value that contained spaces and its own key and value pairs. The audit parser did not expect this format, which raised an exception and forced `truenas_audit_handler` to restart. The parser now handles these messages correctly.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=14650" target="_blank">TrueNAS 25.10.6 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10.5 Notable Changes" "v" >}}

July 23, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.5!
This release updates the Linux kernel to address local privilege escalation and other security vulnerabilities. It also fixes a console memory leak, incorrect drive health data, stalled TrueCloud Backup jobs, SSH key handling for replication and cloud credentials, alert email delivery, and share ACL edits.

**Notable changes:**

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.95) ([NAS-141384](https://ixsystems.atlassian.net/browse/NAS-141384), [NAS-141588](https://ixsystems.atlassian.net/browse/NAS-141588), [NAS-141696](https://ixsystems.atlassian.net/browse/NAS-141696)).
  TrueNAS 25.10.5 advances the kernel from the previous release through v6.12.93, v6.12.94, and v6.12.95. This update mitigates several kernel vulnerabilities, including the [SharedFrag local privilege escalation](https://security.truenas.com/scale/impact-statements/cve-2026-43503-shared-frag/) (CVE-2026-43503) and the [PeditCOW local privilege escalation](https://security.truenas.com/scale/impact-statements/cve-2026-46331-pedit-cow/) (CVE-2026-46331). The v6.12.95 update adds further high-severity upstream fixes, including an out-of-bounds read in the rxrpc ACK parser ([CVE-2026-53151](https://www.cve.org/CVERecord?id=CVE-2026-53151)), use-after-free issues in network bonding ([CVE-2026-31419](https://www.cve.org/CVERecord?id=CVE-2026-31419) and [CVE-2026-52975](https://www.cve.org/CVERecord?id=CVE-2026-52975)), a use-after-free in eventpoll ([CVE-2026-46242](https://www.cve.org/CVERecord?id=CVE-2026-46242)), an IPv6 tunnel network namespace issue ([CVE-2026-52909](https://www.cve.org/CVERecord?id=CVE-2026-52909)), an SCTP UDP-tunnel handling fix ([CVE-2026-53070](https://www.cve.org/CVERecord?id=CVE-2026-53070)), and a SELinux overlayfs access-check bypass ([CVE-2026-46054](https://www.cve.org/CVERecord?id=CVE-2026-46054)), along with additional upstream security and stability fixes.

* Fixes a memory leak in the console CLI process that could cause system-wide out-of-memory crashes ([NAS-141238](https://ixsystems.atlassian.net/browse/NAS-141238)).
  The CLI process running on the system console (`getty@tty1`) could leak a large amount of memory over time, eventually exhausting system RAM and triggering out-of-memory (OOM) kills that affected other processes. The leak is fixed so the console CLI no longer consumes excess memory.

* Fixes faulty parsing of `smartctl` output that could produce incorrect drive health information ([NAS-141215](https://ixsystems.atlassian.net/browse/NAS-141215)).
  TrueNAS could misread the output of the `smartctl` utility when collecting SMART data from drives, which could lead to inaccurate disk health reporting. The parsing logic is corrected so SMART attributes are read reliably.

* Fixes TrueCloud Backup jobs that could hang indefinitely and hide restic error messages ([NAS-141287](https://ixsystems.atlassian.net/browse/NAS-141287)).
  A `KeyError` while reading restic progress output caused TrueCloud Backup to discard all restic error messages, so failing jobs could appear stuck with no explanation. TrueNAS now handles the progress output correctly and surfaces the underlying restic errors.

* Fixes several SSH key handling issues affecting remote replication and cloud credentials ([NAS-141677](https://ixsystems.atlassian.net/browse/NAS-141677)).
  Removing an SSH key pair now correctly updates SFTP cloud credentials that used that key. Encrypted SSH private keys are rejected more consistently during validation, and remote SSH semi-automatic setup returns a clear error when the selected key pair is missing or invalid. SSH pairing with TrueNAS 13 systems during remote replication setup now works correctly.

* Fixes alert emails that were not RFC 5322 compliant and could be rejected by mail providers ([NAS-141699](https://ixsystems.atlassian.net/browse/NAS-141699)).
  Alert notification emails did not conform to RFC 5322, so some providers such as Gmail bounced them and administrators did not receive the alerts. TrueNAS now generates compliant messages so alert emails are delivered reliably.

* Fixes an issue that prevented editing a share ACL ([NAS-139535](https://ixsystems.atlassian.net/browse/NAS-139535)).
  Attempts to edit the ACL on a share could fail, which blocked permission changes. Editing share ACLs now works as expected.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues?filter=14579" target="_blank">TrueNAS 25.10.5 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10.4 Notable Changes" "v" >}}

June 3, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.4!
This release updates the Linux kernel and Samba to address multiple security vulnerabilities, and includes data integrity, NFS, iSCSI, networking, and Active Directory fixes.

**Notable changes:**

* Updates the Linux kernel to the latest 6.12 LTS release (v6.12.91).
  This update mitigates several kernel vulnerabilities, including the [Dirty-Frag local privilege escalation](https://security.truenas.com/scale/impact-statements/cve-2026-43284-43500-dirty-frag/) (CVE-2026-43284 and CVE-2026-43500), the [CIFSwitch local privilege escalation](https://security.truenas.com/scale/impact-statements/cifswitch/) in the CIFS client (CVE-2026-46243), a ptrace privilege issue ([CVE-2026-46333](https://www.cve.org/CVERecord?id=CVE-2026-46333)), and the related Fragnesia privilege escalation in the ESP-in-TCP path ([CVE-2026-46300](https://www.cve.org/CVERecord?id=CVE-2026-46300)). It also enables additional CPU side-channel mitigations.

* Updates Samba to version 4.22.10 to address multiple security vulnerabilities.
  This Samba maintenance release resolves several CVEs, including a missing access check that let read-only users set or delete reparse point attributes (CVE-2026-1933) and a flaw in the WORM (Write Once, Read Many) module that allowed protected files to be overwritten by renaming a new file over them (CVE-2026-2340). See the [Samba 2026 security release impact statement](https://security.truenas.com/scale/impact-statements/samba-2026-security-release/) for the TrueNAS-specific impact assessment, or the [Samba 4.22.10 release notes](https://www.samba.org/samba/history/samba-4.22.10.html) for the complete upstream list.

* Fixes a potential double free when freeing blocks cloned after deduplication table pruning.
  Blocks created through block cloning could be freed more than once if their deduplication table (DDT) entries had already been pruned, because the free path did not check the block reference table (BRT) first.

* Fixes virtual machines stored on NFSv4.1 datasets failing to power on.
  A change introduced in 25.10.2.1 could cause the NFSv4 change cookie to move backward after a file left the cache due to memory pressure, a remount, or a reboot. NFSv4.1 clients that depend on a monotonic change cookie, notably VMware ESXi, rejected the affected files. A virtual machine stored on an NFSv4.1-exported ZFS dataset then failed to power on with the error "The file specified is not a virtual disk." This release reverts that change while a complete fix is finalized upstream.

* Fixes a kernel crash in the iSCSI target layer during SCSI bus or LUN resets.
  A use-after-free in the clustered locking path of the iSCSI target could crash the system during a SCSI reset, most often on Enterprise High Availability (HA) systems while a peer controller was leaving the cluster. The target layer now waits for lock teardown to complete before releasing the associated memory.

* Improves iSCSI LUN replacement during High Availability failover.
  On Enterprise HA systems, cleanup of a replaced LUN could stall during failover while a peer controller was being evicted from the cluster, which blocked later LUN replacements. Cleanup is now held until the cluster coordination it depends on has finished.

* Fixes a validation error that blocked static network configuration on some High Availability systems.
  On HA-capable systems, saving a static network configuration could incorrectly fail with "Enabling DHCPv4/v6 on HA systems is unsupported" even when DHCP was not being enabled. This affected fresh installs before any interface had a saved configuration. The check now triggers only when DHCP or IPv6 autoconfiguration is explicitly enabled.

* Improves Active Directory rejoin, reset, and recovery handling.
  This release hardens the Active Directory rejoin and directory services reset operations, improves domain controller selection on systems with more than one available controller, and produces clearer diagnostics when a join or authentication problem occurs.

* Fixes ZFS automatic snapshots not being created after a Time Machine backup until the Mac reconnects.
  When a Time Machine SMB share has automatic snapshots enabled, recent macOS versions (Tahoe and later) sometimes keep the SMB session open after a backup completes instead of disconnecting, which prevented the post-backup ZFS snapshot from being taken until the client reconnected or restarted. The snapshot logic is updated to handle these persistent Time Machine sessions.

* Reduces excessive winbind log messages for failed user and group lookups.
  When Active Directory is enabled, looking up a user or group that does not exist (for example through `getpwnam` or `getgrnam`) generated a warning for every failed lookup, which could rapidly fill the winbind log. These messages are now logged at informational level instead of as warnings.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues?filter=14508" target="_blank">TrueNAS 25.10.4 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10.3 Notable Changes" "v" >}}

April 14, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.3!

**Notable changes:**

* Fixes read authentication errors caused by block cloning between encrypted ZVOLs with different encryption keys ([NAS-140263](https://ixsystems.atlassian.net/browse/NAS-140263)).
  Block cloning between encrypted ZVOLs that did not share compatible encryption keys was allowed, but subsequent reads of the cloned data produced authentication failures. TrueNAS now verifies that encryption keys match before allowing a block clone operation to proceed.

* Fixes Active Directory users and groups not found when using the idmap_ad backend with RFC2307 ([NAS-140077](https://ixsystems.atlassian.net/browse/NAS-140077)).
  The idmap_ad backend failed when smb.conf was configured to disallow a private krb5.conf, preventing Active Directory users and groups from being resolved. Shares and services that depend on directory service identities were inaccessible on affected systems.

* Fixes pool creation errors on systems with a USB boot drive or other disk with a duplicate serial number ([NAS-139947](https://ixsystems.atlassian.net/browse/NAS-139947)).
  The disk availability check incorrectly blocked pool creation if any disk on the system had a duplicate serial number, even when that disk was unrelated to the new pool. USB boot drives commonly have blank or duplicate serial numbers and were the most frequent cause. Note that TrueNAS does not recommend USB boot devices. Installing on SATA, SAS, or NVMe flash media is recommended.

* Fixes issues with log VDEV removal ([NAS-140080](https://ixsystems.atlassian.net/browse/NAS-140080)).
  Resolves errors that could occur when removing a log VDEV from a storage pool. Affected systems encountered failures during the log VDEV removal process.

* Fixes link aggregation failover not working out of the box ([NAS-136978](https://ixsystems.atlassian.net/browse/NAS-136978)).
  Resolves an issue where the MII polling interval was not correctly configured for bonding interfaces using the FAILOVER protocol. The bonding driver could not monitor slave link status, causing failover to fail silently when an interface lost carrier.

* Fixes Netlink socket errors that caused network interface operations to fail ([NAS-140041](https://ixsystems.atlassian.net/browse/NAS-140041)).
  Concurrent netlink route operations could collide at the kernel level, producing "Netlink socket busy" (EBUSY) errors. This was most visible as bond status alert failures. The fix serializes netlink route operations to prevent collisions, increases the retry limit, and adds a short delay between retries to reduce the chance of repeated failures.

* Fixes NTB transport memory allocation failures during link state changes ([NAS-139627](https://ixsystems.atlassian.net/browse/NAS-139627)).
  Non-Transparent Bridge (NTB) transport memory windows were allocated and freed on every link up/down event. Allocating several megabytes of physically contiguous memory on a running system could fail, causing instability. Memory windows are now pre-allocated at boot, avoiding repeated allocation attempts during link changes. This primarily affects TrueNAS Enterprise High Availability (HA) systems.

* Fixes stale NFS file handles for ZFS snapshots that could not be recovered without a client reboot ([NAS-140474](https://ixsystems.atlassian.net/browse/NAS-140474)).
  When mountd failed to resolve a snapshot's filesystem ID — such as after failover, snapshot expiration, or an automount failure — it permanently cached a negative response, causing all subsequent file handle lookups to return ESTALE errors. Client-side remounts did not clear the cached state. The fix replaces the permanent negative cache with a 120-second retry window, allowing recovery once the snapshot becomes accessible again.

* Documentation improvement: Adds [Drive Health Management](#disk-health-management) documentation covering how TrueNAS 25.10 monitors drive health through ZFS real-time failure detection, automated 90-minute SMART polling, and improved alert filtering. Also covers manual SMART test scheduling options available to TrueNAS Community Edition users. See the [Drive Health Management tutorial]({{< ref "/SCALETutorials/Storage/Disks/DriveHealthManagement.md" >}}) for full details.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=14130" target="_blank">TrueNAS 25.10.3 (Goldeye) Changelog</a> in Jira.

{{< expand "25.10.3.1 Notable Changes" "v" >}}

May 7, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.3.1!
This release mitigates [CVE-2026-31431](https://security.truenas.com/link/?reference=CVE-2026-31431), a Linux kernel vulnerability in the AEAD cryptographic socket interface, and includes additional fixes primarily affecting TrueNAS Enterprise systems and users.

**Notable changes:**

* Mitigates [CVE-2026-31431](https://security.truenas.com/link/?reference=CVE-2026-31431), a CVSS 7.8 local privilege escalation vulnerability in the Linux kernel AEAD cryptographic socket interface (CWE-669: Incorrect Resource Transfer Between Spheres).
  While the specific attack vector does not directly affect ZFS, TrueNAS integrates the upstream kernel patch as a security best practice. The fix reverts AEAD socket operations to out-of-place mode, eliminating the incorrect resource transfer between memory spheres that the vulnerability exploits.

* Fixes Kerberos-secured NFS mounts failing after HA failover or system reboot when the NFS service is not configured to start automatically ([NAS-138933](https://ixsystems.atlassian.net/browse/NAS-138933)).
  When the NFS service did not have **Start Automatically** enabled, gssproxy failed to initialize when the service was started manually after a reboot or failover, causing `/proc/net/rpc/use-gss-proxy` to return 0. Kerberos-secured NFS mounts (krb5, krb5i, and krb5p) were unavailable as a result. This affected systems joined to both FreeIPA and Active Directory.

* Restores SNMP visibility for ZFS filesystem datasets and adds a new MIB table covering the full dataset tree.
  A long-standing regression caused the SNMP agent to report only zvols, silently omitting filesystem datasets from network monitoring tools such as Zabbix and Nagios. The SNMP agent now enumerates the complete dataset tree. A new `datasetTable` MIB entry exposes both filesystems and zvols with index, descriptor, and used, available, and referenced byte counts. The existing `zvolTable` is unchanged, so monitoring configurations that already poll it continue to work.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues?filter=14398" target="_blank">TrueNAS 25.10.3.1 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< /expand >}}

{{< expand "25.10.2 Notable Changes" "v" >}}

February 19, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.2!

**Notable changes:**

* Fixes critical upgrade failure affecting some systems upgrading from TrueNAS 25.04 to 25.10 ([NAS-139541](https://ixsystems.atlassian.net/browse/NAS-139541)).
  Resolves "Could not prepare Boot variable: No space left on device" error that caused affected systems to become unbootable after failed upgrade attempts.
* Fixes SMB service startup failure after upgrading from older TrueNAS versions with legacy ACL configurations ([NAS-139076](https://ixsystems.atlassian.net/browse/NAS-139076)).
  Systems with legacy SMB share permission strings stored in their configuration database could not start the SMB service after upgrading to 25.10.1. This update automatically converts legacy permission formats to the current binary format during service initialization.
* ~~Improves NFS performance for NFSv4 clients ([NAS-139128](https://ixsystems.atlassian.net/browse/NAS-139128)).~~
  This item was included in the 25.10.2 release notes in a clerical error. This improvement is included in TrueNAS 25.10.2.1.
  <!--Adds support for STATX_CHANGE_COOKIE to properly surface ZFS sequence numbers to NFS clients via knfsd. This ensures the NFS change_info4 structure accurately tracks directory and file changes, improving client attribute cache invalidation and reducing unnecessary server requests. Previously, the system synthesized change IDs algorithmically based on ctime, which could fail to increment consistently due to kernel timer coarseness.-->
* Improves ZFS pool import performance and write operation responsiveness ([NAS-138879](https://ixsystems.atlassian.net/browse/NAS-138879)).
  Limits the time async destroy operations can run per transaction group, preventing these operations from blocking pool imports and other write operations. Pool imports that previously took extended time due to prolonged async destroy operations complete more quickly.
* Fixes disk replacement validation incorrectly rejecting identical capacity drives ([NAS-138678](https://ixsystems.atlassian.net/browse/NAS-138678)).
  Resolves "device is too small" error when attempting to replace failed drives with identical capacity models. The system now correctly validates replacement drive capacity and allows legitimate disk replacements to proceed.
* Reduces excessive API calls during user and group selection in the web interface ([NAS-139459](https://ixsystems.atlassian.net/browse/NAS-139459)).
  Implements longer debounce period for autocomplete fields to prevent the system from making API requests for every keystroke. This reduces system load and eliminates logs filled with failed requests during routine typing.
* Reduces background CPU usage when running containerized applications ([NAS-139089](https://ixsystems.atlassian.net/browse/NAS-139089)).
  Optimizes YAML processing and Docker stats collection to reduce asyncio_loop CPU usage caused by repeated container inspection operations holding the Global Interpreter Lock.
* Fixes Dashboard storage widget displaying "Unknown" for used and free space ([NAS-138705](https://ixsystems.atlassian.net/browse/NAS-138705)).
  Resolves issue where secondary storage pools showed no capacity metrics in the Dashboard widget, preventing visibility into actual storage usage and availability.
* Fixes network configuration lockout caused by invalid IPv6 routes ([NAS-139575](https://ixsystems.atlassian.net/browse/NAS-139575)).
  Resolves issue where unusual IPv6 route entries in the routing table prevented access to network settings, app management, and bug reporting. The system now gracefully handles invalid route entries instead of becoming unresponsive.
* Fixes network bridge creation validation errors ([NAS-139196](https://ixsystems.atlassian.net/browse/NAS-139196)).
  Resolves Pydantic validation failures that prevented users from creating network bridges through the standard workflow of removing IPs from an interface, creating a bridge, and reassigning those IPs.
* Adds **Hosts Allow** and **Hosts Deny** network access controls to SMB shares ([NAS-138814](https://ixsystems.atlassian.net/browse/NAS-138814)).
  Provides IP-based access restrictions for SMB shares across all relevant purpose presets. Also adds ability to synchronize Kerberos keytab Service Principal Names (SPNs) with Active Directory updates for improved multiprotocol share management.
* Fixes IPv6 address formatting in Kerberos configuration for Active Directory ([NAS-139734](https://ixsystems.atlassian.net/browse/NAS-139734)).
  Resolves Active Directory authentication failures when using IPv6 addresses for Kerberos Distribution Centers (KDCs). The system now properly formats IPv6 addresses with square brackets in krb5.conf, preventing "Invalid argument while getting initial credentials" errors.
* Improves Users page default filter to include Directory Services users ([NAS-139073](https://ixsystems.atlassian.net/browse/NAS-139073)).
  Directory Services users now appear in the default view without requiring manual filter adjustment. This improves discoverability of directory service accounts in the user management interface.
* Fixes SSH access removal for user accounts ([NAS-139130](https://ixsystems.atlassian.net/browse/NAS-139130)).
  Resolves issue where clearing the SSH Access option appeared to save without error, but the SSH indicator persisted in the user list. Users can now properly disable SSH access through the web interface.
* Fixes session expiry settings not being respected ([NAS-138467](https://ixsystems.atlassian.net/browse/NAS-138467)).
  Resolves issues where users were logged out unexpectedly during active operations despite configured session timeout settings, and where page refresh (F5) triggered the login screen despite an active session. Session expiration now functions as configured.
* Fixes certificate management for certificates with large Distinguished Names ([NAS-139056](https://ixsystems.atlassian.net/browse/NAS-139056)).
  Certificates with DNs exceeding 1024 characters (typically those with many Subject Alternative Names) can now be properly imported and managed. Previously, these certificates would upload successfully but fail during subsequent listing operations.
* Fixes Cloud Sync tasks becoming invisible after upgrading from TrueNAS CORE to SCALE ([NAS-138886](https://ixsystems.atlassian.net/browse/NAS-138886)).
  Resolves data inconsistency where the `bwlimit` field contained empty objects instead of empty arrays, preventing the UI from displaying cloud sync tasks. Tasks remained functional via command-line but were not visible in the web interface.
* Improves S3 endpoint URI validation for Cloud Sync tasks ([NAS-138903](https://ixsystems.atlassian.net/browse/NAS-138903)).
  Adds upfront validation to ensure S3 endpoints include the required `https://` protocol prefix. Previously, omitting the protocol resulted in an unhelpful "Invalid endpoint" error. The system now provides clearer guidance during configuration.
* Fixes iSCSI extent wizard hanging when adding second extent to a target ([NAS-138856](https://ixsystems.atlassian.net/browse/NAS-138856)).
  Resolves issue where an unsaved changes popup appeared unexpectedly after saving, followed by duplicate item errors. The wizard pane now closes automatically as expected, though the extent is added successfully despite the confusing error messages.
* Fixes error notifications displaying placeholder text ([NAS-139010](https://ixsystems.atlassian.net/browse/NAS-139010)).
  Resolves formatting bug where error notifications showed "%(err)s Warning" instead of descriptive error messages.
* Improves error dialog usability for long error messages ([NAS-138424](https://ixsystems.atlassian.net/browse/NAS-138424)).
  Adds proper scrolling to error dialogs with lengthy content. Previously, users had to zoom out to 50% to see action buttons when error messages (such as those listing numerous dependent clones) extended beyond the visible area.
* Restricts root account group membership to preserve system stability.
  The system now locks root account group membership to the builtin_administrators group and prevents modification through the UI. This prevents accidental removal of required privileges that could cause scheduled tasks, cloud sync operations, cron jobs, and other system functions to fail. To disable root account access to the TrueNAS UI, use the **Disable Password** option in **Credentials > Local Users** instead of modifying group membership.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=13831" target="_blank">TrueNAS 25.10.2 (Goldeye) Changelog</a> in Jira.

{{< expand "25.10.2.1 Notable Changes" "v" >}}

February 25, 2026

The TrueNAS team is pleased to release TrueNAS 25.10.2.1!
This is a small maintenance release to fix NIC bonding disruptions and SMB Legacy Share validation errors after the TrueNAS 25.10.2 release, and includes the NFS performance improvement for NFSv4 clients that was originally announced for 25.10.2.

**Notable changes:**

* Improves NFS performance for NFSv4 clients ([NAS-139128](https://ixsystems.atlassian.net/browse/NAS-139128)).
  Adds support for STATX_CHANGE_COOKIE to properly surface ZFS sequence numbers to NFS clients via knfsd. The NFS change_info4 structure now accurately tracks directory and file changes, which reduces unnecessary server requests. Client attribute cache invalidation is also improved. Previously, the system synthesized change IDs based on ctime, which could fail to increment consistently due to kernel timer coarseness.

* Fixes NIC bonding configuration disrupted after a system update ([NAS-139889](https://ixsystems.atlassian.net/browse/NAS-139889)).
  Resolves an issue where network interface bond configurations could break after a TrueNAS 25.10.2 update. Affected systems could lose network connectivity on bonded interfaces.

* Fixes SMB Legacy Share validation errors that broke share management UI forms ([NAS-139892](https://ixsystems.atlassian.net/browse/NAS-139892)).
  Resolves an issue where SMB shares using the **Legacy Share** preset with certain `path_suffix` variable substitutions failed middleware validation. The SMB share configuration forms became unusable in the web interface as a result.

* Fixes API result serialization failures caused by unhandled validation errors ([NAS-139896](https://ixsystems.atlassian.net/browse/NAS-139896)).
  Resolves an issue where certain Pydantic validation errors were not caught during API result serialization. This caused unexpected errors to appear in the web interface instead of proper error messages.

* Fixes SSL certificate connection failure error handling ([NAS-139938](https://ixsystems.atlassian.net/browse/NAS-139938)).
  Resolves an AttributeError that occurred when an HTTPS connection failed due to a certificate error. Cloud sync tasks, replication, or other SSL-dependent network operations could surface a secondary AttributeError instead of the original connection failure message.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=14029" target="_blank">TrueNAS 25.10.2.1 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< /expand >}}

{{< expand "25.10.1 Notable Changes" "v" >}}

December 18, 2025

The TrueNAS team is pleased to release TrueNAS 25.10.1!

**Notable changes:**

* Fixes issue where storage pools appeared offline after upgrading to 25.10.0 ([NAS-138236](https://ixsystems.atlassian.net/browse/NAS-138236)).
  Affected systems experienced temporarily missing VDEVs that required a system reboot to restore pool access.
* Adds **Final Cut Pro Storage Share** purpose preset for SMB shares ([NAS-138402](https://ixsystems.atlassian.net/browse/NAS-138402)).
  Provides optimized configuration for Final Cut Pro workflows. See [Setting Up Final Cut Pro SMB Shares]({{< ref "/SCALETutorials/Shares/SMB/FCPShare.md" >}}) for more information.
* Adds automatic validation for SMB share audit logging configurations.
  TrueNAS 25.10.1 automatically disables SMB shares when auditing is enabled and watch or ignore lists contain invalid groups (deleted/renamed groups or groups that are no longer SMB-type). This protective measure prevents auditing misconfigurations that could cause security or compliance issues. The system generates alerts identifying affected shares and problematic groups. See [Configuring SMB Auditing](ManageSMBShares#configuring-smb-auditing) for configuration details and troubleshooting steps.
* Adds REST API usage monitoring alert.
  TrueNAS now displays a daily alert when deprecated REST API endpoints are accessed, helping identify integrations that need migration. TrueNAS deprecated the REST API in version 25.04. Full removal is planned for TrueNAS 27. For more information about the JSON-RPC 2.0 over WebSocket API, see the [API documentation](https://api.truenas.com/v25.10/jsonrpc.html).
* Adds **Clear Config** button to the directory services configuration form.
  This button allows users to easily remove existing directory service configurations. This is useful for troubleshooting, reconfiguration, or switching between directory service types.
* Updates Samba from 4.22.5 to 4.22.6 ([NAS-138644](https://ixsystems.atlassian.net/browse/NAS-138644)).
  Includes upstream fix for Time Machine backup failures on newer macOS versions. Resolves an issue where Time Machine backups failed on macOS 15.2 (Tahoe) and later due to a Samba 4.22 behavioral change affecting directory rename operations for open files. TrueNAS 25.04 releases are unaffected.
* Fixes Windows 11 virtual machine Trusted Platform Module (TPM) persistence ([NAS-138165](https://ixsystems.atlassian.net/browse/NAS-138165)).
  Resolves issue where BitLocker PINs and other TPM data reset after every VM restart. Users need to reset their PIN after upgrading, after which persistence functions normally.
* Fixes Secure Boot for virtual machines ([NAS-137898](https://ixsystems.atlassian.net/browse/NAS-137898)).
  Resolves issue where VMs with Secure Boot enabled failed to boot signed operating systems like Windows 11 due to missing Microsoft keys in OVMF firmware.
* Fixes VM image file upload default location ([NAS-138502](https://ixsystems.atlassian.net/browse/NAS-138502)).
  Prevents ISO files from being saved to the boot drive /mnt folder when users do not change the default upload location during VM image upload.
* Fixes VDI disk import for virtual machines ([NAS-137897](https://ixsystems.atlassian.net/browse/NAS-137897)).
  Resolves errors when creating VMs using .vdi disk images.
* Improves error handling for legacy FreeNAS dataset properties ([NAS-138629](https://ixsystems.atlassian.net/browse/NAS-138629)).
  Users can encounter `"aclmode: failed to get property"` errors when editing datasets on long-running systems that contain invalid `aclmode=discard_chmod` property values from legacy FreeNAS versions. This update improves error messaging to help identify affected datasets. If you encounter this error, run `zfs set aclmode=passthrough dataset_name` via CLI to reset the property to a valid value, then reboot the system.
* Improves error messaging for pool operations ([NAS-138330](https://ixsystems.atlassian.net/browse/NAS-138330)).
  Provides clearer error messages when attempting to extend VDEVs or replace disks fails due to ZFS checkpoints or other conditions.
* Fixes rsync tasks using SSH keychain credentials ([NAS-138334](https://ixsystems.atlassian.net/browse/NAS-138334)).
  Resolves UnboundLocalError that prevented saving or running SSH-based rsync tasks after upgrading to 25.10.0.
* Improves replication error messages ([NAS-138202](https://ixsystems.atlassian.net/browse/NAS-138202)).
  Provides clearer error messages when replication tasks fail due to interrupted SSH connections or network issues.
* Fixes email sending error after upgrading to 25.10.0 ([NAS-138270](https://ixsystems.atlassian.net/browse/NAS-138270)).
  Resolves `'str' object has no attribute 'decode'` error when attempting to send test emails or system notifications.
* Restores HDD temperature data via SNMP ([NAS-138433](https://ixsystems.atlassian.net/browse/NAS-138433)).
  Resolves issue where SNMP queries for disk temperature (OID .1.3.6.1.4.1.50536.3) returned no data after upgrading to 25.10.0.
* Fixes issue disabling SSH and Shell access for user accounts ([NAS-138307](https://ixsystems.atlassian.net/browse/NAS-138307)).
  The **Save** button no longer disables when clearing these access options.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=13697" target="_blank">TrueNAS 25.10.1 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

  </div>
  <div data-tab-id="25.10.0" data-tab-label="25.10.0">

October 28, 2025

The TrueNAS team is pleased to release TrueNAS 25.10.0!

Special thanks to (Github users): [Aurélien Sallé](https://github.com/MDVAurelien), [ReiKirishima](https://github.com/ReiKirishima), [AquariusStar](https://github.com/AquariusStar), [RedstoneSpeaker](https://github.com/RedstoneSpeaker), [Lee Jihaeng](https://github.com/SejoWuigui), [Marcos Ribeiro](https://github.com/marcosasribeiro), [Christos Longros](https://github.com/chrislongros), [dany22m](https://github.com/dany22m), [Aindriú Mac Giolla Eoin](https://github.com/aindriu80), [William Li](https://github.com/WilliamLi0623), [Franco Castillo](https://github.com/castillofrancodamian), [MAURICIO S BASTOS](https://github.com/msbastos), [TeCHiScy](https://github.com/TeCHiScy), [Chen Zhaochang](https://github.com/chenwickc), [Helak](https://github.com/helakostain), [dedebenui](https://github.com/dedebenui), [Henry Essinghigh](https://github.com/essinghigh), [Sophist](https://github.com/Sophist-UK), [Piotr Jasiek](https://github.com/pht31337), [David Sison](https://github.com/davids3), [Emmanuel Ferdman](https://github.com/emmanuel-ferdman) and [zrk02](https://github.com/zrk02) for contributing to TrueNAS 25.10.
For information on how you can contribute, visit https://www.truenas.com/docs/contributing/.

### 25.10.0 Notable Changes

**New Features:**
* **NVMe over Fabric**: TCP support (Community Edition) and RDMA (Enterprise) for high-performance storage networking with 400GbE support.
* **Virtual Machines**: Secure Boot support, disk import/export (QCOW2, RAW, VDI, VHDX, VMDK), and Enterprise HA failover support.
* **Update Profiles**: Risk-tolerance based update notification system.
* **Apps**: Automatic pool migration and external container registry mirror support.
* **Enhanced Users Interface**: Streamlined user management and improved account information display.

**Performance and Stability:**
* **ZFS**: Critical fixes for encrypted snapshot replication, Direct I/O support, improved memory pressure handling, and enhanced I/O scaling.
* **VM Memory**: Resolved ZFS ARC memory management conflicts preventing out-of-memory crashes.
* **Network**: 400GbE interface support and improved DHCP-to-static configuration transitions.

**UI/UX Improvements:**
* Redesigned Updates, Users, Datasets, and Storage Dashboard screens.
* Improved password manager compatibility.

**Breaking Changes Requiring Action:**
* **NVIDIA GPU Drivers**: 
  * TrueNAS 25.10 switches to open GPU kernel drivers supporting Turing and newer (RTX/GTX 16-series+). Pascal, Maxwell, and Volta architectures are no longer supported. See [NVIDIA GPU Support](#nvidia-gpu-support) for compatibility details.
* **Active Directory IDMAP**:
  * The Active Directory AUTORID IDMAP backend is removed and auto-migrated to RID to improve consistency across multi-server environments. Users should review their ACLs and permissions after upgrade and might need to reconfigure them in some edge cases.
* **Certificate Management**:
  * 25.10 removes the Certificate Authority (CA) functionality that allowed TrueNAS to create and sign certificates.
    Users can continue to manage certificates by creating Certificate Signing Requests (CSRs) to be signed by external certificate authorities or and importing certificates that have been signed by external CAs or directory services.
    These alternatives provide the certificate management capabilities most users need while ensuring proper certificate validation through established certificate authorities.
* **SMART Monitoring**:
  * 25.10 removes the built-in SMART test scheduling and monitoring interface. TrueNAS continues automated drive health monitoring through middleware-integrated SMART polling and ZFS failure detection. Existing scheduled SMART tests are automatically migrated to cron tasks during upgrade, and smartmontools binaries remain installed.

    See [Drive Health Management](#disk-health-management) for more information on disk health monitoring in 25.10 and beyond.
* **SMB Shares**:
  * In 25.10, SMB share configuration only displays options relevant to each purpose-based preset.
    Existing shares that previously used the **No Preset** option are automatically migrated to the **Legacy Share** preset during upgrade.
    New shares cannot access legacy configuration options.

    **Legacy Share** options include enabling SMB guest access, the SMB recycle bin, home directory export, AFP compatibility shares, and disabling shadow copies.
    The SMB recycle bin feature is no longer available for new shares due to security and usability concerns.
    For file recovery and versioning, use ZFS snapshots, which provide more reliable and predictable data protection.
    For more information, see [Legacy Share Settings](https://www.truenas.com/docs/scale/25.10/scaleuireference/shares/smbsharesscreens/#legacy-share-settings) and the TrueNAS API documentation [sharing.smb.create](https://api.truenas.com/v25.10.0/api_methods_sharing.smb.create.html) return values for `options` `LegacyOpt`.
* **Virtual Machine Startup Changes**:
  * VMs created in TrueNAS 25.04 (pre-25.04.2) and displayed on the **Containers** screen no longer automatically start on system boot to prevent conflicts with VMs on the **Virtual Machines** screen.
    See [Containers and Virtual Machines](#containers-virtual-machines) for more information.

See the 25.10 [Major Features](#major-features) and [Full Changelog](#full-changelog) for more information.

**Notable changes since 25.10-RC.1:**

* Samba version updated from 4.21.7 to 4.21.9 for security fixes ([4.21.8 Release Notes](https://www.samba.org/samba/history/samba-4.21.8.html) | [4.21.9 Release Notes](https://www.samba.org/samba/history/samba-4.21.9.html))
* Improves ZFS property handling during dataset replication ([NAS-137818](https://ixsystems.atlassian.net/browse/NAS-137818)).
  Resolves issue where the storage page temporarily displayed errors when receiving active replications due to ZFS properties being unavailable while datasets were in an inconsistent state.
* Fixes "Failed to load datasets" error on Datasets page ([NAS-138034](https://ixsystems.atlassian.net/browse/NAS-138034)).
  Resolves issue where directories with ZFS-incompatible characters (such as `[`) caused the Datasets page to fail by gracefully handling `EZFS_INVALIDNAME` errors.
* Fixes zvol editing and resizing failures ([NAS-137861](https://ixsystems.atlassian.net/browse/NAS-137861)).
  Resolves validation error "inherit_encryption: Extra inputs are not permitted" when attempting to edit or resize VM zvols through the Datasets interface.
* Fixes VM disk export failure ([NAS-137836](https://ixsystems.atlassian.net/browse/NAS-137836)).
  Resolves KeyError when attempting to export VM disks through the Devices menu, allowing successful disk image exports.
* Fixes inability to remove transfer speed limits from SSH replication tasks ([NAS-137813](https://ixsystems.atlassian.net/browse/NAS-137813)).
  Resolves validation error "Input should be a valid integer" when attempting to clear the speed limit field, allowing users to successfully remove speed restrictions from existing replication tasks.
* Fixes Cloud Sync task bandwidth limit validation ([NAS-137922](https://ixsystems.atlassian.net/browse/NAS-137922)).
  Resolves "Input should be a valid integer" error when configuring bandwidth limits by properly handling rclone-compatible bandwidth formats and improving client-side validation.
* Fixes NVMe-oF connection failures due to model number length ([NAS-138102](https://ixsystems.atlassian.net/browse/NAS-138102)).
  Resolves "failed to connect socket: –111" error by limiting NVMe-oF subsystem model string to 40 characters, preventing kernel errors when enabling NVMe-oF shares.
* Fixes application upgrade failures with validation traceback ([NAS-137805](https://ixsystems.atlassian.net/browse/NAS-137805)).
  Resolves TypeError "'error' required in context" during app upgrades by ensuring proper Pydantic validation error handling in schema construction.
* Fixes application update failures due to schema validation errors ([NAS-137940](https://ixsystems.atlassian.net/browse/NAS-137940)).
  Resolves "argument after ** must be a mapping" exceptions when updating apps by properly handling nested object validation in app schemas.
* Fixes application image update checks failing with "Connection closed" error ([NAS-137724](https://ixsystems.atlassian.net/browse/NAS-137724)).
  Resolves RuntimeError when checking for app image updates by ensuring network responses are read within the active connection context.
* Fixes AMD GPU detection logic ([NAS-137792](https://ixsystems.atlassian.net/browse/NAS-137792)).
  Resolves issue where AMD graphics cards were not properly detected due to incorrect `kfd_device_exists` variable handling.
* Fixes API backwards compatibility for configuration methods ([NAS-137468](https://ixsystems.atlassian.net/browse/NAS-137468)).
  Resolves issue where certain API endpoints like `network.configuration.config` were unavailable in the 25.10.0 API, causing "[ENOMETHOD] Method 'config' not found" errors when called from scripts or applications using previous API versions.
* Fixes console messages display panel not rendering ([NAS-137814](https://ixsystems.atlassian.net/browse/NAS-137814)).
  Resolves issue where the console messages panel appeared as a black, unresponsive bar by refactoring the `filesystem.file_tail_follow` API endpoint to properly handle console message retrieval.
* Fixes unwanted "CronTask Run" email notifications ([NAS-137472](https://ixsystems.atlassian.net/browse/NAS-137472)).
  Resolves issue where cron tasks were sending emails with subject "CronTask Run" containing only "null" in the message body.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=13427" target="_blank">TrueNAS 25.10.0 (Goldeye) Changelog</a> in Jira.

{{< expand "25.10.0.1 Notable Changes" "v" >}}

November 19, 2025

The TrueNAS team is pleased to release TrueNAS 25.10.0.1!
This is a maintenance release that includes fixes to SMB shares, application management, cloud sync operations, and error handling.

**Notable changes:**

* Fixes an SMB2 query directory with `SMB_REOPEN` flag issue ([NAS-138259](https://ixsystems.atlassian.net/browse/NAS-138259)).
  Resolves an issue where client systems connected to TrueNAS 25.10 SMB shares could experience file access issues, including files appearing missing or shares showing as empty when browsing directories, media libraries (Plex, Jellyfin, etc.) losing access to files or removing them from indexes, and files failing to open or save over SMB.
* Fixes VFS disconnect handling that prevented Time Machine snapshots ([NAS-135813](https://ixsystems.atlassian.net/browse/NAS-135813)).
  Resolves a bug in the `io_uring_vfs_disconnect` function where walking the Samba VFS stack for `smb_vfs_disconnect` was terminating early, causing Apple Time Machine snapshots to fail execution. The function now properly traverses the full VFS stack without premature exit.
* Fixes Docker service startup failures on systems with slow disk initialization ([NAS-138232](https://ixsystems.atlassian.net/browse/NAS-138232)).
  Resolves a timeout issue where Docker initialization on HDD-equipped systems could exceed the default 120-second service timeout. This caused the apps service to be incorrectly marked as FAILED even though Docker eventually started successfully. The service timeout is extended to 960 seconds (16 minutes) to accommodate slower disk scenarios.
* Fixes custom application update failures from version 1.2.13 to 1.2.14 ([NAS-138230](https://ixsystems.atlassian.net/browse/NAS-138230)).
  Resolves an issue where custom applications failed to update properly, with multiple update attempts yielding no errors but the update notification persisting. The fix ensures that custom app versions are correctly upgraded alongside image updates during the application upgrade process.
* Fixes false validation errors for custom app upgrades ([NAS-138534](https://ixsystems.atlassian.net/browse/NAS-138534)).
  Resolves an issue where validation errors were incorrectly raised for custom apps during upgrade summaries when only the container image required updating. The system now properly recognizes that custom apps qualify for upgrade availability if either their images are outdated or catalog manifest changes exist.
* Fixes cloud sync task validation errors after upgrading to 25.10 ([NAS-138281](https://ixsystems.atlassian.net/browse/NAS-138281)).
  Resolves an issue where cloud sync tasks would display no available tasks after upgrade, with validation errors occurring when querying cloud sync tasks. The errors stemmed from Pydantic validation failures where parameters like `chunk_size` exceeded schema-defined limits.
* Fixes a DNS validation typo in directory services ([NAS-138364](https://ixsystems.atlassian.net/browse/NAS-138364)).
  Resolves a typo in DNS validation logic where "@" was incorrectly used instead of "." as the separator between hostname and domain name.
* Fixes ZFS error handling for paths with multibyte UTF-8 characters ([NAS-138554](https://ixsystems.atlassian.net/browse/NAS-138554)).
  Resolves an issue where ZFS paths containing multibyte characters would generate corrupted error descriptions, causing the Python Unicode decoder to fail. This resulted in simplified error messages instead of detailed ZFS exceptions and misclassification of error codes (`EZFS_UNKNOWN` instead of `EZFS_INVALIDNAME`), breaking dataset resolution APIs.
* Fixes false temperature alerts for disks with negative threshold values ([NAS-138028](https://ixsystems.atlassian.net/browse/NAS-138028)).
  Resolves an issue where disks with invalid or negative temperature thresholds triggered persistent warning alerts in the GUI and automated email notifications. The system now properly filters out disks with negative temperature threshold configurations during alert generation.
* Improves NetBIOS naming by expanding permitted identifiers ([NAS-138390](https://ixsystems.atlassian.net/browse/NAS-138390)).
  Removes additional blacklist restrictions on NetBIOS names and workgroups, allowing more Microsoft-restricted keywords to be used. This change addresses customer environment needs where previously prohibited network naming identifiers are required.

**Known Issue:** Apps configured to use SMB or NFS shares as storage can experience an occasional race condition during boot that causes them to show a "crashed" status. The workaround is to restart the affected app after a minute or two. See <a href="#known-issues" target="_blank">Known Issues</a> for details. Additional fixes are expected in 25.10.1.

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=13627" target="_blank">TrueNAS 25.10.0.1 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10-RC.1 Notable Changes" "v" >}}

{{< hint type=warning title="Early Release Software" >}}
Early releases are intended for testing and feedback purposes.
Do not use early release software for critical tasks.
{{< /hint >}}

September 30, 2025

The TrueNAS team is pleased to release TrueNAS 25.10-RC.1!

### 25.10-RC.1 Notable changes

* Enhances remote syslog configuration to support up to two servers ([NAS-137315](https://ixsystems.atlassian.net/browse/NAS-137315)).
  Updates the **Syslog** configuration options in **System > Advanced Settings** to allow configuring multiple syslog servers with individual transport and TLS certificate options.
* Improves NVMeoF target configuration with automatic port defaults ([NAS-137394](https://ixsystems.atlassian.net/browse/NAS-137394), [NAS-137395](https://ixsystems.atlassian.net/browse/NAS-137395)).
  Sets port 4420 as the default for NVMe over Fabric targets, eliminating the need for manual port configuration.
* Clarifies VM secure boot configuration as create-only setting ([NAS-137397](https://ixsystems.atlassian.net/browse/NAS-137397)).
  Removes secure boot option from VM edit form as this setting can only be configured during initial VM creation.
* Fixes upgrade blocking issue for systems without BIOS partition ([NAS-137352](https://ixsystems.atlassian.net/browse/NAS-137352)).
  Resolves traceback during 25.10 upgrades on systems originally deployed with TrueNAS CORE that lack a BIOS partition.
* Fixes SMB service hanging during Windows client file operations ([NAS-137095](https://ixsystems.atlassian.net/browse/NAS-137095)).
  Resolves issue where Windows clients became unresponsive during file moves and editing operations, requiring manual thread termination.
* Fixes incorrect disk temperature threshold alerts ([NAS-137385](https://ixsystems.atlassian.net/browse/NAS-137385)).
  Resolves issue where critical temperature alerts were triggered incorrectly when threshold was set to 0 degrees Celsius.
* Improves password manager compatibility with WebUI login screen ([NAS-136335](https://ixsystems.atlassian.net/browse/NAS-136335)).
  Resolves issue where password managers like Bitwarden and Dashlane failed to automatically recognize and fill login credentials.
* Consolidates Users page interface ([NAS-137443](https://ixsystems.atlassian.net/browse/NAS-137443)).
  Removes legacy Users page and renames **Users (WIP)** to **Users** for a cleaner interface experience.
* Fixes network usage units display on Applications page ([NAS-137428](https://ixsystems.atlassian.net/browse/NAS-137428)).
  Corrects network usage units from lowercase 'b' to capital 'B' (B/s, kB/s, MB/s) to properly indicate bytes per second.
* Fixes UI Bug Reporting feature "FAILED: This TrueNAS build is experimental" error ([NAS-137445](https://ixsystems.atlassian.net/browse/NAS-137445)).
  Resolves issue preventing bug report submissions through the UI.
* Fixes incorrect time sort for frequency on Cloud Sync Tasks screen ([NAS-137096](https://ixsystems.atlassian.net/browse/NAS-137096)).
* Fixes Users page showing "can not retrieve response" error due to invalid email address ([NAS-137198](https://ixsystems.atlassian.net/browse/NAS-137198)).
* Fixes Virtual Machines page not refreshing properly ([NAS-136973](https://ixsystems.atlassian.net/browse/NAS-136973)).
* Adds VM disk image import and export capabilities ([NAS-137334](https://ixsystems.atlassian.net/browse/NAS-137334), [NAS-137335](https://ixsystems.atlassian.net/browse/NAS-137335)).
  Enables importing disk images (QCOW2, QED, RAW, VDI, VHDX, and VMDK formats) during VM creation and exporting VM disks to portable image formats, streamlining VM migration and setup processes.
* Improves Virtual Machine configuration performance ([NAS-136937](https://ixsystems.atlassian.net/browse/NAS-136937)).
  Prevents libvirt service from starting automatically when browsing VM creation options, improving system responsiveness.
* Enhances session security with improved random number generation ([NAS-137318](https://ixsystems.atlassian.net/browse/NAS-137318)).
  Uses SSL-based random number generator for creating session IDs, improving overall cryptographic security.
* Fixes an issue where the ACL editor ignored unset "Apply Owner" and "Apply Group" checkboxes and always applied owner/group changes recursively, potentially causing unintended ownership changes ([NAS-137378](https://ixsystems.atlassian.net/browse/NAS-137378)).
* The PGP public keys for the TrueNAS Security Team have been renewed and published to the [TrueNAS Security Advisories](https://security.truenas.com/).

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=13361" target="_blank">TrueNAS 25.10-RC.1 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

{{< expand "25.10-BETA.1 Notable Changes" "v" >}}

{{< hint type=warning title="Early Release Software" >}}
Early releases are intended for testing and feedback purposes.
Do not use early release software for critical tasks.
{{< /hint >}}

August 28, 2025

The TrueNAS team is pleased to release TrueNAS 25.10-BETA.1!
This first public release version of TrueNAS 25.10 (Goldeye) has software component updates and new features that are in the polishing phase.

Special thanks to (Github users): [Aurélien Sallé](https://github.com/MDVAurelien), [ReiKirishima](https://github.com/ReiKirishima), [AquariusStar](https://github.com/AquariusStar), [RedstoneSpeaker](https://github.com/RedstoneSpeaker), [Lee Jihaeng](https://github.com/SejoWuigui), [Marcos Ribeiro](https://github.com/marcosasribeiro), [Christos Longros](https://github.com/chrislongros), [dany22m](https://github.com/dany22m), [Aindriú Mac Giolla Eoin](https://github.com/aindriu80), [William Li](https://github.com/WilliamLi0623), [Franco Castillo](https://github.com/castillofrancodamian), [MAURICIO S BASTOS](https://github.com/msbastos), [TeCHiScy](https://github.com/TeCHiScy), [Chen Zhaochang](https://github.com/chenwickc), [Helak](https://github.com/helakostain), [dedebenui](https://github.com/dedebenui), [Henry Essinghigh](https://github.com/essinghigh), [Sophist](https://github.com/Sophist-UK), [Piotr Jasiek](https://github.com/pht31337), [Martin Dørum](https://github.com/mortie), [Emmanuel Ferdman](https://github.com/emmanuel-ferdman) and [zrk02](https://github.com/zrk02) for contributing to TrueNAS 25.10-BETA.1.
Visit [our guide](https://www.truenas.com/docs/contributing/) for information on how you too can contribute.

### 25.10-BETA.1 Notable changes

{{< enterprise >}}
Virtual Machines are now "Enterprise ready" with support for TrueNAS Enterprise High Availability (HA) systems and failover ([NAS-136509](https://ixsystems.atlassian.net/browse/NAS-136509)).

Failover moves to the **Advanced Settings** screen ([NAS-135469](https://ixsystems.atlassian.net/browse/NAS-135469)).
{{< /enterprise >}}

* Introduces a redesigned **Updates** screen that allows users to select an update profile reflecting their risk-tolerance level ([NAS-133600](https://ixsystems.atlassian.net/browse/NAS-133600)). TrueNAS only notifies users of updates recommended for their selected profile level.
* Introduces changes to **Certificates**, **Certificate Authorities (CA)**, and **Certificate Signing Requests (CSR)** ([NAS-135168](https://ixsystems.atlassian.net/browse/NAS-135168)):
  * Removes **Certificate Authorities (CA)** screens and support for CAs, which means you cannot sign CSRs or create self-signed certificates.
  * Removes **Add** from **Certificates**. Users can import a certificate created by an external certificate authority.
  * Allows adding a certificate using the new **Create ACME Certificate** screen found under **Certificate Signing Requests** and an existing DNS authenticator added through the **ACME DNS Authenticators** screen.
    See [Preparing to Upgrade](#upgrade-prep) for more information.
* Introduces a refreshed **Users (WIP)** screen that provides improved, at-a-glance access to account information and simplified user creation ([NAS-134198](https://ixsystems.atlassian.net/browse/NAS-134198)).
* Introduces changes to the **Datasets** and **Storage Dashboard** screens ([NAS-135362](https://ixsystems.atlassian.net/browse/NAS-135362), [NAS-135364](https://ixsystems.atlassian.net/browse/NAS-135364)).
  * Renames dataset and pool widgets, and changes links to other screens.
  * Removes **Scrub Tasks** configuration and scheduling from the **Data Protection Tasks** screen, but makes it available on the **Storage Health** widget located on the **Storage Dashboard** ([NAS-135555](https://ixsystems.atlassian.net/browse/NAS-135555)). 
* Fixes the NVIDIA GPU-related error "RenderError: Expected [uuid] to be set for GPU in slot" ([NAS-134152](https://ixsystems.atlassian.net/browse/NAS-134152)).
* Includes the [NVIDIA open GPU kernel module drivers](https://github.com/NVIDIA/open-gpu-kernel-modules).
  These drivers work with Turing and later GPUs.
  Earlier architectures (Pascal, Maxwell, Volta) are not compatible.
  See [NVIDIA GPU Support](#nvidia-gpu-support) for more information.
* Adds support for directory services authentication via FTP ([NAS-135200](https://ixsystems.atlassian.net/browse/NAS-135200)).
* Adds the **Enable Secure Boot** option to virtual machine configuration screens ([NAS-136466](https://ixsystems.atlassian.net/browse/NAS-136466)).
* Allows TrueNAS to automatically migrate existing applications when selecting a new applications pool ([NAS-132188](https://ixsystems.atlassian.net/browse/NAS-132188)).
* Adds TrueNAS Apps service support for configuring external container registry mirrors as alternative sources for Docker images ([NAS-136553](https://ixsystems.atlassian.net/browse/NAS-136553)).
* Introduces various UI improvements and optimizations to simplify core user experiences ([NAS-135159](https://ixsystems.atlassian.net/browse/NAS-135159)).
* Includes critical ZFS stability fixes and performance improvements, including fixed corruptions for plaintext replication of encrypted snapshots, enhanced memory pressure handling, faster pool export operations, improved I/O scaling capabilities, zfs rewrite and Direct I/O support ([NAS-135902](https://ixsystems.atlassian.net/browse/NAS-135902)).
* Simplifies and improves robustness of gateway and name server settings when changing from DHCP to static aliases ([NAS-136360](https://ixsystems.atlassian.net/browse/NAS-136360) and [NAS-136360](https://ixsystems.atlassian.net/browse/NAS-136360)).
  Moves **Network** screen under the **System** main menu option.
* Fixes insufficient memory pressure on ZFS ARC by Virtual Machines to prevent out-of-memory conditions ([NAS-135499](https://ixsystems.atlassian.net/browse/NAS-135499)).
* Virtual machines created in 25.04 (pre-25.04.2) and displayed on the **Containers** screen do not automatically start on system boot to prevent conflicts with VMs on the **Virtual Machines** screen that might use the same zvols ([NAS-136946](https://ixsystems.atlassian.net/browse/NAS-136946)).
* Makes changes to SMB shares:
  * Enables access-based enumeration for SMB shares with NFSv4 ACL type, so directory listings only show files that users have permission to read ([NAS-136499](https://ixsystems.atlassian.net/browse/NAS-136499)).
  * Changes SMB share **Advanced Options**, **Purpose**, and **Other Option** settings associated with the preset setting selected ([NAS-136499](https://ixsystems.atlassian.net/browse/NAS-136499)).
* Removes the **AUTORID** IDMAP backend option from Active Directory configuration to improve consistency across multi-server environments ([NAS-136630](https://ixsystems.atlassian.net/browse/NAS-136630)).
  Existing configurations using **AUTORID** are automatically migrated to **RID** during upgrade.
  Users should review their ACLs and permissions after upgrade and might need to reconfigure them in some edge cases.
* Completes the transition to the versioned JSON-RPC 2.0 over WebSocket API by migrating all remaining jobs and events from the deprecated REST API ([NAS-133984](https://ixsystems.atlassian.net/browse/NAS-133984)).
  Full removal of the REST API is planned for the TrueNAS 27 release.
* Removes the SMART UI ([NAS-134927](https://ixsystems.atlassian.net/browse/NAS-134927)).
  * Removes the built-in SMART test scheduling and monitoring interface to improve user flexibility while maintaining smartmontools binaries for continued third-party script compatibility ([NAS-135020](https://ixsystems.atlassian.net/browse/NAS-135020)).
    Existing scheduled SMART tests are automatically migrated to cron tasks during upgrade, and users can install the Scrutiny app for advanced SMART monitoring.
  * SMART tests functions no longer show on the **Data Protections Tasks**, **Storage Dashboard**, or individual disk screens.
   See [Drive Health Management](#disk-health-management) for more information on the SMART monitoring transition.
* Improves drive temperature monitoring efficiency by extending the `drivetemp` kernel module to include SCSI/SAS disk temperatures.
* Fixes an issue affecting drive temperature reporting on the dashboard ([NAS-135572](https://ixsystems.atlassian.net/browse/NAS-135572)).
* Fixes a bug to reenable available update notifications for custom apps ([NAS-135124](https://ixsystems.atlassian.net/browse/NAS-135124)).
* Fixes contrast issues on some UI theme options ([NAS-135519](https://ixsystems.atlassian.net/browse/NAS-135519)).

<a href="#full-changelog" target="_blank">Click here</a> to see the full 25.10 changelog or visit the <a href="https://ixsystems.atlassian.net/issues/?filter=13196" target="_blank">TrueNAS 25.10-BETA.1 (Goldeye) Changelog</a> in Jira.

{{< /expand >}}

  </div>

  <div data-tab-id="known-issues" data-tab-label="Known Issues">

{{< hint type="important" title="Known Issues in 25.10" >}}
These are ongoing issues that can affect multiple versions in the 25.10 series.
<br> When resolved, issues move to **Notable Changes** for the appropriate release.
{{< /hint >}}

### Current Known Issues

{{< enterprise >}}
* UI login delays during High Availability failover with STIG configuration changes.
  When toggling STIG settings in **System > Advanced > System Security** that require a system reboot, UI login authentication can experience extended delays (over 2 minutes) during failover when one controller is rebooting.

  Workaround: Wait 2-3 minutes for authentication timeout to complete.

* High Availability STIG configuration changes can cause production downtime if active controller is rebooted prematurely.
  When enabling or disabling STIG in **System > Advanced > System Security**, the system automatically reboots the standby controller in the background. Both controllers must reboot to complete the configuration change.

  Workaround: After saving STIG settings, wait until the standby controller is fully online before rebooting the active controller. Rebooting the active controller while the standby is still booting can cause disrupt production.

  This issue is resolved in TrueNAS 27.
{{< /enterprise >}}

* Apps using SMB/NFS storage can experience race condition during boot.
  When apps are configured to use SMB or NFS shares as storage passthroughs, there can be an occasional race condition during TrueNAS boot where the app startup conflicts with the sharing services startup.
  This causes affected apps to not fully start and show a "crashed" status.

  Workaround: Restart the affected app after a minute or two.

* Long-running systems with legacy FreeNAS datasets might encounter dataset editing errors ([NAS-138629](https://ixsystems.atlassian.net/browse/NAS-138629)).
  Users might see `"aclmode: failed to get property"` errors when attempting to edit dataset properties. This affects datasets with invalid `aclmode=discard_chmod` property values carried over from legacy FreeNAS versions. TrueNAS 25.10.1 improves error messages to help identify affected datasets.

  Users encountering this issue should run `zfs set aclmode=passthrough dataset_name` via CLI for each affected dataset (replacing `dataset_name` with the actual dataset path), then reboot the system.

* NVMe over TCP is incompatible with VMware ESXi environments ([NAS-137372](https://ixsystems.atlassian.net/browse/NAS-137372)).
  TrueNAS 25.10 uses the Linux kernel NVMe over TCP target driver, which lacks support for fused commands required by VMware ESXi.
  This is an upstream kernel limitation that prevents path initialization in ESXi environments.

* Two-Factor Authentication (2FA) can fail during daylight saving time transitions ([NAS-138200](https://ixsystems.atlassian.net/browse/NAS-138200)).
  Systems with two-factor authentication configured can experience login failures for approximately one hour during daylight saving time transitions when clocks move backward.
  The authentication system resolves automatically once the duplicated hour passes.

* Locking encrypted datasets fails when actively shared via iSCSI or SMB.
  Attempting to lock an encrypted dataset while it is actively shared via iSCSI or SMB fails with an EBUSY error.
  No alert is generated and no email notification is sent when the lock operation fails.

  Workaround: Before locking the dataset, disable the share (iSCSI extent or SMB share) in the sharing configuration.
  After locking the dataset, you can re-enable the share if needed.

  This issue will be resolved in a future TrueNAS release.

* Existing SMB sessions cannot connect to shares created after the session was established.
  SMB clients with active sessions might be unable to access newly-created shares without first reconnecting to the server.
  This is a long-standing behavior that affects all SMB clients, not specific to any operating system.

  Workaround: Restart the SMB service in **System > Services**, or disconnect and reconnect the SMB client (unmount and remount the server).

  This issue is resolved in TrueNAS 27.

* Fibre Channel iSCSI initiator changes do not apply to the running configuration until the iSCSI service is restarted.
  When updating a Fibre Channel initiator on an iSCSI share, SCST updates with the change but the running configuration file does not reflect the update until the iSCSI service is stopped and started.

  Workaround: After updating the Fibre Channel initiator, stop and then start the iSCSI service in **System > Services** to apply the change to the running configuration.

* Sorting is unavailable on the **Fibre Channel Ports** screen, and search does not match every column. <!-- NAS-142142 -->
  The **Fibre Channel Ports** tab does not provide sortable column headers, unlike the other iSCSI share tabs such as **Targets**, **Extents**, and **Initiators**. Clicking a column header does not reorder the list. The search field also does not match values in every displayed column, so a search for a target name can return no results even when that target shows in the table.

  Workaround: None. All configured ports remain listed on the screen.

* Switching to the **General** update profile can display a TypeError on the **Update** screen ([NAS-140736](https://ixsystems.atlassian.net/browse/NAS-140736)).
  When a TrueNAS version is promoted from **Early Adopter** to **General** availability, users already running that version who then change their update profile to **General** can see a `TypeError: 'NoneType' object is not subscriptable` error on the **Update** screen. The error persists after refreshing the page or logging out and back in, but clears after a system reboot.

  Workaround: Reboot the system after changing the update profile to clear the error message.

  This issue is resolved in TrueNAS 27.

* The **Reload** button in the new license confirmation dialog does not reload the web interface ([NAS-140931](https://ixsystems.atlassian.net/browse/NAS-140931)).
  After applying a new license, the confirmation dialog appears with a **Reload** button. Clicking **Reload** does not trigger a page reload; the license is applied correctly but the web interface continues to display the pre-license state until the page is manually refreshed.

  Workaround: After applying a new license, manually refresh the browser page to update the web interface.

<a href="https://ixsystems.atlassian.net/issues?filter=14818" target="_blank">See the latest status on Jira</a> for public issues discovered in 25.10 that are being resolved in a future TrueNAS release.

See the [Release Notes](https://forums.truenas.com/c/release-notes/13) section of the TrueNAS forum for ongoing updates about known issues, investigations, and statistics about TrueNAS releases.

  </div>

  <div data-tab-id="major-features" data-tab-label="25.10 Major Features">

{{< include file="/static/includes/25.10FeatureList.md" >}}

  </div>

  <div data-tab-id="full-changelog" data-tab-label="Full 25.10 Changelog">
<!-- CSV Changelog Table with Version Support -->
<div id="csv-changelog-container"></div>
  </div>

</div>

<!-- Linkable Tab Box -->
<div id="release-tabs-container"></div>

<script src="/js/linkable-tabs.js?v=4.9"></script>
<script src="/js/linkable-tabs-init.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    initializeHugoTabs('release-tab-content-source', 'release-tabs-container', '25.10.10');
});
</script>

<!-- CSV Changelog Table Script - Load outside tab content to prevent redeclaration -->
{{< changelog-scripts >}}
<script>
// Initialize changelog table for version
initializeChangelogTableForTabs('25.10');
</script>

## Upgrading TrueNAS {#upgrading}

<!-- Hugo-processed content for upgrade notes tab box -->
<div style="display: none;" id="tab-content-source">
  <div data-tab-id="upgrade-prep" data-tab-label="Preparing to Upgrade">

{{< include file="/static/includes/EarlyReleaseWarning.md" >}}

{{< include file="/static/includes/UpgradeNotesBoilerplate.md" >}}

* {{< include file="/static/includes/RESTAPIDeprecationNotice.md" >}}

  {{< include file="/static/includes/APIDocs.md" >}}

  You can access TrueNAS API documentation in the web interface by clicking <i class="material-icons" aria-hidden="true" title="laptop" style="vertical-align: top;">laptop</i> **My API Keys** on the top right toolbar <i class="material-icons" aria-hidden="true">account_circle</i> user settings dropdown menu to open the **User API Keys** screen.
  Click **API Docs** to view API documentation.
  
* NVIDIA GPU Compatibility: TrueNAS 25.10 switches to open GPU kernel drivers that are incompatible with legacy NVIDIA GPUs (Pascal, Maxwell, Volta architectures).
  See [NVIDIA GPU Support](#nvidia-gpu-support) for compatibility details.

* Virtual Machine Startup Changes: VMs created in TrueNAS 25.04 (pre-25.04.2) and displayed on the **Containers** screen no longer automatically start on system boot to prevent conflicts with VMs on the **Virtual Machines** screen.
  See [Containers and Virtual Machines](#containers-virtual-machines) for more information.

* Active Directory AUTORID IDMAP Backend Removal: TrueNAS 25.10 removes this option to improve consistency across multi-server environments ([NAS-136630](https://ixsystems.atlassian.net/browse/NAS-136630)).
  Existing configurations using **AUTORID** are automatically migrated to **RID** during upgrade.
  Users should review their ACLs and permissions after upgrade and might need to reconfigure them in some edge cases.

* TrueNAS 25.10 removes the built-in SMART test scheduling and monitoring interface. TrueNAS continues automated drive health monitoring through middleware-integrated SMART polling and ZFS failure detection. Existing scheduled SMART tests are automatically migrated to cron tasks during upgrade, and smartmontools binaries remain installed.
  See [Drive Health Management](#disk-health-management) for more information on the SMART monitoring transition.

* TrueNAS 25.10 removes the Certificate Authority (CA) functionality that allowed TrueNAS to create and sign certificates.
  Users can continue to manage certificates by creating Certificate Signing Requests (CSRs) to be signed by external certificate authorities or and importing certificates that have been signed by external CAs or directory services.
  These alternatives provide the certificate management capabilities most users need while ensuring proper certificate validation through established certificate authorities.

* TrueNAS 25.10 improves SMB share configuration by displaying only options relevant to each purpose-based preset.
  Existing shares that previously used the "No Preset" option are automatically migrated to the "Legacy Share" preset during upgrade.
  New shares cannot access legacy configuration options.
  The SMB recycle bin feature is no longer available for new shares due to security and usability concerns.
  For file recovery and versioning, use ZFS snapshots, which provide more reliable and predictable data protection.
  See [Legacy Share Settings](https://www.truenas.com/docs/scale/25.10/scaleuireference/shares/smbsharesscreens/#legacy-share-settings) for more information.
  
* Pool usage, disk temperature, and related metrics can have a short delay of no more than 10 minutes before displaying. This is typically seen when TrueNAS boots or in situations where the reporting system restarts.

  </div>

  <div data-tab-id="containers-virtual-machines" data-tab-label="Containers and Virtual Machines">

### Containers and Virtual Machines

{{< enterprise >}}
Virtual Machines are now "Enterprise ready" with support for TrueNAS Enterprise High Availability (HA) systems and failover ([NAS-136509](https://ixsystems.atlassian.net/browse/NAS-136509)).
{{< /enterprise >}}

{{< include file="/static/includes/25.04Virtualization.md" >}}

* The **Enable Secure Boot** option is added to virtual machine configuration screens ([NAS-136466](https://ixsystems.atlassian.net/browse/NAS-136466)).
* Virtual machines created in 25.04 (pre-25.04.2) and displayed on the **Containers** screen do not automatically start on system boot to prevent conflicts with VMs on the **Virtual Machines** screen that might use the same zvols ([NAS-136946](https://ixsystems.atlassian.net/browse/NAS-136946)).
* Virtual machines created in 25.04.0 or 25.04.1 using the **Instances** (now **Containers**) screen can be migrated to conventional VMs in 25.10 and later using the process described in the [**Migrating Legacy VMs to Virtual Machines**]({{< ref "/scaletutorials/virtualmachines/#migrating-legacy-vms-to-virtual-machines" >}}) tutorial.
* Resolves ZFS ARC memory management conflicts that were causing out-of-memory crashes in Virtual Machines due to memory fragmentation issues ([NAS-135499](https://ixsystems.atlassian.net/browse/NAS-135499)).

  </div>

  <div data-tab-id="truenas-apps" data-tab-label="TrueNAS Apps">

### TrueNAS Apps

{{< include file="/static/includes/AppsUnversionedAdmonition.md" >}}

* TrueNAS 25.10 adds an option to automatically migrate existing applications when changing apps pool locations ([NAS-135720](https://ixsystems.atlassian.net/browse/NAS-135720)).
  See [Migrating Existing Applications](https://apps.truenas.com/getting-started/initial-setup/#migrating-existing-applications) for details.
* 25.10 supports configuring external container registry mirrors as alternative sources for Docker images ([NAS-136553](https://ixsystems.atlassian.net/browse/NAS-136553)).
  See [PD-2125]() for more information.
* Includes the [NVIDIA open GPU kernel module drivers](https://github.com/NVIDIA/open-gpu-kernel-modules).
  These drivers work with Turing and later GPUs.
  Earlier architectures (Pascal, Maxwell, Volta) are not compatible.
  See [NVIDIA GPU Support](#nvidia-gpu-support) for more information.
* Fixes the NVIDIA GPU-related error "RenderError: Expected [uuid] to be set for GPU in slot" ([NAS-134152](https://ixsystems.atlassian.net/browse/NAS-134152)).
* Fixes a bug to reenable available update notifications for custom apps ([NAS-135124](https://ixsystems.atlassian.net/browse/NAS-135124)).

{{< include file="/static/includes/apps-market-ad-banner.md" >}}

  </div>

  <div data-tab-id="disk-health-management" data-tab-label="Drive Health Management">

### Drive Health Management in 25.10 (and Beyond)

TrueNAS 25.10 changes how disk health monitoring works, transitioning from built-in SMART test scheduling to a flexible approach that better serves modern storage environments.

#### What Changed

##### In TrueNAS 25.04 and earlier:

* SMART test scheduling was built into the TrueNAS UI
* Tests were configured through **Data Protection Tasks** screens
* SMART test results appeared on the **Storage Dashboard** and individual disk screens

##### In TrueNAS 25.10 and later:

* SMART test scheduling UI is removed
* TrueNAS continues automated drive health monitoring through middleware-integrated SMART polling and ZFS failure detection
* Manual SMART testing can be scheduled via cron jobs or third-party apps
* The smartmontools binaries remain installed and functional
* Drive temperature monitoring uses the enhanced `drivetemp` kernel module, extended to include SCSI/SAS disk temperatures

#### Why This Changed

This transition addresses several limitations:

1. Modern Storage Realities: Traditional SMART tests (short and long) designed for mechanical hard drives are less relevant for SSDs and NVMe drives, which now represent an increasing percentage of deployments. These devices focus on different health metrics like write endurance rather than mechanical wear patterns.

2. Flexibility: The previous system was restrictive and difficult to customize for advanced users.

3. Reliability: The integrated SMART test scheduler had persistent bugs and maintenance challenges. Scheduled tests could produce false positives and were difficult to troubleshoot.

4. Better Tools Available: Dedicated monitoring applications like Scrutiny provide superior disk health tracking with historical data storage, customizable alerts, and automatic drive detection.

#### How Drive Health Management Works in 25.10

TrueNAS monitors the condition of installed HDD and SSD drives (SAS, SATA, and NVMe) through three integrated layers:

* **ZFS** detects sudden failures in real time during active read and write operations and marks affected vdevs or disks as faulted immediately.
* **TrueNAS Middleware** polls SMART data from every drive every 90 minutes. When a polled attribute crosses a failure threshold, TrueNAS generates an alert.
* **Alert logic** filters incoming SMART and ZFS data to suppress known-benign attribute fluctuations, reducing false-positive alerts by approximately 50% compared to prior releases.

Drive health status is visible on the **[Disk Health]({{< ref "/SCALEUIReference/Storage/_index.md#disk-health-widget" >}})** card on the **Storage** dashboard. Active alerts appear in the **Alerts** panel with details on the affected disk and recommended next steps.

Community Edition users can supplement automated monitoring with manual SMART tests run via cron jobs or the `smartctl` command-line tool. Third-party tools such as [Scrutiny](https://apps.truenas.com/catalog/scrutiny/) are also available from the TrueNAS Apps catalog.

See the [Drive Health Management tutorial]({{< ref "/SCALETutorials/Storage/Disks/DriveHealthManagement.md" >}}) for full details.

  </div>

  <div data-tab-id="nvidia-GPU-support" data-tab-label="NVIDIA GPU Support">
  
### NVIDIA GPU Support

TrueNAS 25.10 introduces support for [NVIDIA open GPU kernel module drivers](https://us.download.nvidia.com/XFree86/Linux-x86_64/570.172.08/README/kernel_open.html), preparing TrueNAS to support the latest NVIDIA graphics cards including newer architectures like Blackwell.
This driver update ensures TrueNAS Apps and Containers can utilize modern GPU acceleration workloads.

The open GPU kernel drivers are [compatible with Turing architecture and later GPUs](https://github.com/NVIDIA/open-gpu-kernel-modules/tree/570?tab=readme-ov-file#compatible-gpus), which includes GTX 16-series cards and all RTX series cards.
Newer architectures like NVIDIA Blackwell (RTX 50-series, RTX PRO Blackwell) require the nvidia-open driver to function, as this driver leverages the built-in NVIDIA GSP (GPU System Processor).

To verify your GPU is supported, check the installed NVIDIA driver version in [Software Component Versions](#component-versions-tab). Click the driver version number to view the NVIDIA release page, which includes a "Supported Products" tab listing all compatible GPUs for that driver version.

Users with compatible hardware can enable TrueNAS to install NVIDIA drivers.
See the TrueNAS Apps Market for [installation instructions](https://apps.truenas.com/getting-started/initial-setup/#installing-nvidia-drivers).

GPUs based on earlier architectures, including Pascal (GTX 10-series, Quadro P-series), Maxwell (GTX 700 and 900-series), and Volta (GTX Titan V) are not supported by the NVIDIA open drivers.
This is because these older GPUs lack the required GSP component.

Users with incompatible legacy cards can still utilize them by deploying a TrueNAS Virtual Machine and isolating the GPU to it.
This approach involves creating a VM, isolating the legacy GPU to that VM, installing the proprietary NVIDIA driver within the VM environment, and running GPU workloads from within the virtual machine.
However, this workaround requires a secondary GPU (such as integrated Intel graphics or an IPMI console) to handle system display duties, as isolating the only GPU in the system would leave TrueNAS without console access.

  </div>

  <div data-tab-id="upgrade-paths" data-tab-label="Upgrade Paths">

### Upgrade Paths

{{< include file="/static/includes/EarlyReleaseWarning.md" >}}

{{< include file="/static/includes/25.10UpgradeMethods.md" >}}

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

<script src="/js/linkable-tabs.js?v=4.9"></script>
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

{{< component-versions "25.10" >}}

\*TrueNAS 25.10 and later includes the [NVIDIA open GPU kernel module drivers](https://github.com/NVIDIA/open-gpu-kernel-modules).
  These drivers work with Turing and later GPUs.
  Earlier architectures (Pascal, Maxwell, Volta) are not compatible.
  See [NVIDIA GPU Support](#nvidia-gpu-support) for more information.
  </div>

  <div data-tab-id="zfs-feature-flags" data-tab-label="ZFS Feature Flags">

### OpenZFS Feature Flags

TrueNAS integrates many features provided by the upstream [OpenZFS project](https://openzfs.org/wiki/Main_Page).
Any new feature flags introduced since the previous OpenZFS version that was integrated into TrueNAS (OpenZFS 2.3.0) are listed below:

{{< truetable class="tn-blue" >}}
| Feature Flag | GUID | Notes |
|--------------|------|-------|
| n/a | [](https://openzfs.github.io/openzfs-docs/man/master/7/zpool-features.7.html#FLAG) |  |
{{< /truetable >}}

For more details on feature flags, see [OpenZFS Feature Flags](https://openzfs.github.io/openzfs-docs/Basic%20Concepts/Feature%20Flags.html) and [OpenZFS zpool-feature.7](https://openzfs.github.io/openzfs-docs/man/7/zpool-features.7.html).
  </div>  
</div>

<!-- Linkable Tab Box -->
<div id="component-tabs-container"></div>

<script src="/js/linkable-tabs.js?v=4.9"></script>
<script src="/js/linkable-tabs-init.js"></script>
<script src="/js/jump-to-button-fix.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    initializeHugoTabs('component-tab-content-source', 'component-tabs-container', 'software-component-versions');
});
</script>

{{< trademark-notice minio="true" >}}
