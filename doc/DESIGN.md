# scribe — packaging design

Scribe is a Crystal/Lucky front-end for Medium articles; the property that shapes the package is that the app is a compiled static binary built from source at install time (no release binaries upstream).

Anything not mentioned below is standard YunoHost boilerplate identical in most packages.

## Lifecycle
- **Install:** questions → fetch pinned tarball + Crystal toolchain tarball → `scribe_build` (yarn assets, then `crystal build --release`) → render `.env`/nginx/systemd → start unit → SSO-fronted web surface ([scripts/install L14-L56](../scripts/install#L14-L56)).
- **Upgrade:** same build; `ynh_setup_source --full_replace --keep=".npm .cache"` so only package-manager caches survive, everything else re-downloads ([scripts/upgrade L29](../scripts/upgrade#L29)).
- **Backup/restore:** `.env` inside `$install_dir` is archived; build caches are stripped pre-archive and the binary is never archived — restore reruns the build from the shipped scripts ([scripts/backup L17](../scripts/backup#L17)).

## Decisions
- **Source:** sr.ht commit-pinned tarball, no autoupdate (sr.ht strategy unsupported upstream-side) ([manifest.toml L67-L68](../manifest.toml#L67-L68)); the Crystal 1.22.3 tarball IS autoupdated per-arch, so manifest version drift vs toolchain is expected ([manifest.toml L72-L82](../manifest.toml#L72-L82)).
- **Runtime:** build-only toolchain in `/opt/yunohost/$app`, removed on remove; `ram.build = 2G` reflects the measured release compile ([manifest.toml L31](../manifest.toml#L31), [scripts/install L24](../scripts/install#L24)).
- **Services:** only the app unit; no sidecars.
- **Storage:** no database at all — upstream configures Avram with void credentials; nothing to migrate or back up server-side.
- **Auth:** `ldap`/`sso` `not_relevant`; single public permission on `/` ([manifest.toml L28-L29, L89](../manifest.toml#L28-L89)).
- **Email:** none.
- **Path:** subdir works via prefix-stripping `proxy_pass ...__PORT__/` — the trailing slash is the mechanism, not decoration ([conf/nginx.conf L4-L5](../conf/nginx.conf#L4-L5)).
- **Ports/firewall:** one local port resource; app binds 0.0.0.0 but the ufw rule keeps it loopback-only.
- **Scheduler:** none.
- **Migration:** `secret_key_base` persisted via `ynh_app_setting_set_default` and re-injected on every re-render ([scripts/install L14](../scripts/install#L14)).
- **Sandboxing:** example_ynh baseline, no relaxations; `RestrictAddressFamilies` keeps AF_NETLINK for the Lucky server socket.
- **Backup:** see Lifecycle; state = `.env` (secret + optional gist creds) only.
- **Admin-surface:** config panel writes gist-proxy creds directly into `.env` via file binds ([config_panel.toml L19, L26](../config_panel.toml#L19-L26)).

## Don't break
- `shard.lock` is deleted before `shards install` — it pins deps as `git:` URLs which forces VCS clones and fails in the sandbox ([scripts/_common.sh L15-L20](../scripts/_common.sh#L15-L20)); don't "restore lockfile determinism".
- `PATH` export lives INSIDE `bash -c` ([scripts/_common.sh L22](../scripts/_common.sh#L22)) — outside the quotes it expands in root's shell and shards loses `git`.
- The env template's third line substitutes the `github_token` setting token, not the env-var name; using the latter crashes install with "Variable $github_personal_access_token wasn't initialized" ([conf/env L3](../conf/env#L3)).
- `npx --yes yarn@1.22.22 --frozen-lockfile` is mandatory: npm-only resolution drifts to broken webpack combos ([scripts/_common.sh L10-L11](../scripts/_common.sh#L10-L11)).
- `yarn --production`-style pruning after build is intentional ([scripts/_common.sh L24-L25](../scripts/_common.sh#L24-L25)); the runtime needs only `start_server` + `public/`.
