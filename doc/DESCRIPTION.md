Scribe is a lightweight alternative front-end for [Medium](https://medium.com)
articles. Instead of Medium's tracking-heavy interface, it renders the article
as a clean, plain, text-focused page, similar to what Invidious does for
YouTube or Nitter was for Twitter.

It can also proxy GitHub gists embedded in articles. Without GitHub API
credentials the gist proxy is rate-limited by GitHub to 60 requests per hour,
which is tight for any real usage; the install question and the app's config
panel let you attach a gist-scoped personal access token.

Note that Medium actively blocks servers that proxy its content: the public
scribe.rip instance is currently blocked upstream, and the upstream developer
has stated they do not intend to work around Medium's blocks. Your own
instance may or may not be reachable depending on Medium's current policy
towards its IP address. See also alternative projects such as LibMedium.
