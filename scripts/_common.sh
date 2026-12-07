#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

scribe_build() {
    ynh_print_info "Building the web assets with Node.js..."

    # Upstream ships a yarn.lock; npm-only resolution drifts to broken webpack versions
    ynh_exec_as_app env HOME="$install_dir" bash -c "cd '$install_dir' && npx --yes yarn@1.22.22 install --frozen-lockfile --non-interactive && ./node_modules/.bin/mix --production"

    ynh_print_info "Compiling Scribe with the Crystal compiler (this takes a while)..."

    # Upstream shard.lock pins every dep with git: URLs, forcing shards to
    # VCS-clone each shard; drop it so shards resolves tarballs from the
    # github: entries in shard.yml (same ~> constraints, no git dependency).
    # Note: shards --production implies --frozen which requires a lockfile,
    # so the no-lockfile build uses --without-development instead.
    rm -f "$install_dir/shard.lock"

    ynh_exec_as_app env HOME="$install_dir" SKIP_LUCKY_TASK_PRECOMPILATION=1 bash -c "cd '$install_dir' && export PATH=\"/opt/yunohost/$app/bin:\$PATH\" && shards install --without-development && crystal build --release src/start_server.cr -o start_server"

    # Build inputs are not needed at runtime
    rm -rf "$install_dir/node_modules" "$install_dir/lib" "$install_dir/.shards"

    chown -R "$app:www-data" "$install_dir"
}
