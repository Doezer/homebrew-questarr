# homebrew-questarr

Homebrew tap for [Questarr](https://github.com/Doezer/Questarr).

```bash
brew tap doezer/questarr
brew install questarr
brew services start questarr   # http://127.0.0.1:5000
```

Settings (`PORT`, `HOST`, `IGDB_CLIENT_ID`, ...) go in `$(brew --prefix)/etc/questarr.env`.
Data is stored in `$(brew --prefix)/var/questarr`.

The formula installs the official prebuilt macOS archives (bundled Node.js) from the Questarr releases.
Run the "Bump Questarr formula" workflow with the new version after each release.
