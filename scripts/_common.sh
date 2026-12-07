#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

scribe_build() {
    ynh_script_progression "Building the web assets with Node.js..."

    # Upstream ships a yarn.lock; npm-only resolution drifts to broken webpack versions
    ynh_exec_as_app env HOME="$install_dir" bash -c "cd '$install_dir' && npx --yes yarn@1.22.22 install --frozen-lockfile --non-interactive && ./node_modules/.bin/mix --production"

    ynh_script_progression "Compiling Scribe with the Crystal compiler (this takes a while)..."

    ynh_exec_as_app env HOME="$install_dir" SKIP_LUCKY_TASK_PRECOMPILATION=1 bash -c "cd '$install_dir' && export PATH='/opt/yunohost/$app/bin:\$PATH' && shards install --production && crystal build --release src/start_server.cr -o start_server"

    # Build inputs are not needed at runtime
    rm -rf "$install_dir/node_modules" "$install_dir/lib" "$install_dir/.shards"

    chown -R "$app:www-data" "$install_dir"
}
