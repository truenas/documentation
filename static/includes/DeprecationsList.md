&NewLine;

{{< hint type="important" title="Deprecation Notice" >}}
This section tracks features removed in 27 and features deprecated in 27 for future removal.
Plan migrations immediately to avoid disruptions during upgrades.
{{< /hint >}}

## Features Removed in 27

<!-- Uncomment this line when there are no features removed in this version -->
<!-- *No features are removed in this version.* -->

### Legacy VMs

{{< deprecation-status deprecated="25.04.2" removed="27" >}}

Legacy virtual machines created using the **Instances** screen in 25.04.0 and 25.04.1, and still shown on the **Containers** screen through 25.10, are removed in TrueNAS 27.
No migration tool, wizard, or notification exists to move them automatically.
Containers migrate automatically during the upgrade. These legacy VMs do not.

Migration Path:

1. While still running TrueNAS 25.10, record the configuration of each legacy VM and the location of the disk on the pool.
2. Upgrade to TrueNAS 27.
3. Re-create the VM and reattach the disk using the migration procedure.

Impact: A legacy VM does not appear anywhere in TrueNAS 27 after the upgrade. The VM disk remains on the pool, but you must re-create the VM configuration by hand and reattach the disk to it.

See Also:

- [Migrating Legacy VMs to Virtual Machines]({{< ref "/VirtualMachines/ManagingVMs.md#migrating-legacy-vms-to-virtual-machines" >}})

### REST API

{{< deprecation-status deprecated="25.04" removed="27" >}}

{{< include file="/static/includes/RESTAPIDeprecationNotice.md" >}}

The TrueNAS REST API has been fully replaced by the versioned JSON-RPC 2.0 Websocket API.

Migration Path:

1. Review current API integrations and identify all REST API calls.
2. Review the [Websocket API documentation](https://api.truenas.com/) to identify replacement endpoints.
3. Update all scripts and integrations to use Websocket API endpoints.
4. Test thoroughly in a non-production environment.
5. Deploy updated integrations before upgrading to 27.

Impact: Systems still using the REST API must migrate to the Websocket API before upgrading to 27.
REST API endpoints do not function in 27 and later.

See Also:

- [Websocket API Documentation](https://api.truenas.com/)
- [Managing API Keys]({{< ref "/TopToolbar/ManagingAPIKeys.md" >}})

### JSON-RPC API Methods

#### pool.is_upgraded

{{< deprecation-status deprecated="25.10" removed="27" >}}

The [`pool.is_upgraded`](https://api.truenas.com/v25.10/api_methods_pool.is_upgraded.html) method, which reported whether a pool had all ZFS feature flags enabled, is removed in TrueNAS 27. No direct replacement is provided. Scripts that need to inspect pool feature flag state can use `pool.query` and read the returned feature flag information.

#### pool.ddt_prefetch

{{< deprecation-status deprecated="25.10" removed="27" >}}

The [`pool.ddt_prefetch`](https://api.truenas.com/v25.10/api_methods_pool.ddt_prefetch.html) method, which prefetched deduplication table (DDT) entries for a pool, is removed in TrueNAS 27. Use [`pool.prefetch`](https://api.truenas.com/v27.0/api_methods_pool.prefetch.html) instead, which prefetches both DDT and Block Reference Table (BRT) metadata in a single call.

#### app.delete `force_remove_ix_volumes` Parameter

{{< deprecation-status deprecated="27" removed="27" >}}

The `force_remove_ix_volumes` parameter on `app.delete` is removed in TrueNAS 27. The parameter no longer had any effect on the backend, and the web interface no longer shows the **Force-remove iXVolumes** option in the delete dialog. The `remove_ix_volumes` parameter is unchanged and still controls whether TrueNAS deletes ix-volumes. Remove `force_remove_ix_volumes` from any scripts or integrations that call `app.delete`.

---

## Deprecated Features (Removal in Future Versions)

### Built-in sedutil-cli utility

{{< deprecation-status deprecated="27" removing="28" >}}

TrueNAS 27 deprecates the built-in `sedutil-cli` utility for managing self-encrypting drives (SED) from the command line. TrueNAS 28 removes it.
SED management is an Enterprise-licensed feature, and using the built-in utility on TrueNAS Community Edition has been an unsupported configuration since 25.04.
TrueNAS Community Edition users who manage SEDs from the command line should move to a third-party tool such as [sedutil-cli](https://github.com/Drive-Trust-Alliance/sedutil) before upgrading to 28.
TrueNAS does not support third-party tools and does not recommend them for production operation.

### JSON-RPC API Methods

#### Legacy Authentication Methods

{{< deprecation-status deprecated="27" removing="28" >}}

The [`auth.login`](https://api.truenas.com/v27.0/api_methods_auth.login.html) and [`auth.login_with_api_key`](https://api.truenas.com/v27.0/api_methods_auth.login_with_api_key.html) methods are deprecated and scheduled for removal in TrueNAS 28. Migrate to [`auth.login_ex`](https://api.truenas.com/v27.0/api_methods_auth.login_ex.html):

- Replace `auth.login` with `auth.login_ex` using `mechanism="PASSWORD_PLAIN"`. For two-factor authentication, follow with [`auth.login_ex_continue`](https://api.truenas.com/v27.0/api_methods_auth.login_ex_continue.html) using `mechanism="OTP_TOKEN"`.
- Replace `auth.login_with_api_key` with `auth.login_ex` using `mechanism="API_KEY_PLAIN"` (or `mechanism="SCRAM"` for stronger mutual authentication).

Removing the legacy `auth.login` and `auth.login_with_api_key` entry points does not affect `API_KEY_PLAIN` or the other non-SCRAM mechanisms on `auth.login_ex`, which remain supported beyond TrueNAS 28.

See the [SCRAM Authentication primer](https://github.com/truenas/middleware/blob/stable/27/docs/source/accounts/scram_authentication.rst) for guidance on implementing SCRAM in custom API clients and migrating pre-TrueNAS 27 API keys to the optimized precomputed format.

#### Pool Scrub Methods

{{< deprecation-status deprecated="27" removing="TBD" >}}

The [`pool.scrub.run`](https://api.truenas.com/v27.0/api_methods_pool.scrub.run.html) and [`pool.scrub.scrub`](https://api.truenas.com/v27.0/api_methods_pool.scrub.scrub.html) methods are deprecated. Use [`zpool.scrub.run`](https://api.truenas.com/v27.0/api_methods_zpool.scrub.run.html) to start, stop, or pause pool scrub operations. A removal version is not yet defined.

#### system.advanced `consolemsg` Attribute

{{< deprecation-status deprecated="27" removing="TBD" >}}

The `consolemsg` attribute on [`system.advanced.config`](https://api.truenas.com/v27.0/api_methods_system.advanced.config.html) and [`system.advanced.update`](https://api.truenas.com/v27.0/api_methods_system.advanced.update.html) is deprecated. Use the `ui_consolemsg` attribute on [`system.general.config`](https://api.truenas.com/v27.0/api_methods_system.general.config.html) and [`system.general.update`](https://api.truenas.com/v27.0/api_methods_system.general.update.html) instead. A removal version is not yet defined.

#### config.save `pool_keys` Parameter

{{< deprecation-status deprecated="27" removing="TBD" >}}

The `pool_keys` parameter on [`config.save`](https://api.truenas.com/v27.0/api_methods_config.save.html) is deprecated and already ignored — passing it has no effect on TrueNAS configuration backups. The parameter remains accepted for backward compatibility. A removal version is not yet defined.

---
