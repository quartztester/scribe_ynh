# Scribe

Scribe has no user accounts and no administration interface: it is a public
proxy frontend. Access control is handled by YunoHost: the app is installed
public by default, and you can restrict it to registered users from
*YunoHost admin > Applications > Scribe > Permissions*.

## GitHub gist proxy credentials

Without GitHub API credentials, gists embedded in proxied articles are
rate-limited to 60 requests per hour. To lift this limit, set a personal
access token with only the `gist` scope in the app's config panel
(`yunohost app config-shell` is not needed; the panel exposes username and
token). Changes take effect after the service restarts automatically.

## Subfolder installs are not supported

Scribe generates absolute `/css/...`, `/js/...` and article links, so it must
be served at the root of a domain or subdomain. If you installed it under a
subfolder, move it with `yunohost app change-url`.

## Medium blocks proxy servers

Medium blocks requests from many server IPs, including the official
scribe.rip instance. If your instance returns "It appears that Medium has
been blocking requests from this server", try another IP/instance, or a
different project such as LibMedium.
