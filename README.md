# pufdev Homebrew tap

Homebrew casks for pufdev macOS apps.

| App | macOS | Install |
| --- | --- | --- |
| [Sleepy](https://github.com/pufdev/sleepy#install) | 15 or later, Apple Silicon and Intel | `brew install --cask pufdev/tap/sleepy` |

## Add an app or update a release

Apps are built and released in their own repositories. This tap publishes their Homebrew casks. Each release uses a stable `v<version>` tag (for example, `v1.2.3`) and includes:

- `<archive>-<version>.zip`, containing the signed `.app` bundle.
- `<archive>-<version>.zip.sha256`, containing the lowercase SHA-256 digest, two spaces, and the ZIP filename.

For a new app, add its cask token and release settings to [casks.json](casks.json). Set `archive` to the ZIP filename prefix and `bundle` to the installed `.app` name. Use the Homebrew macOS symbol for `macos`, and choose a GitHub-hosted macOS `runner` that can install the app. List the architectures required in the app executable under `architectures`. Add the install command to the table above.

After publishing the release, generate the cask from the published version and digest, then open a pull request with the result. For an existing cask, the version must increase.

```sh
scripts/cask render "$token" "$version" "$sha256" > "Casks/$token.rb"
```

Pull requests verify the generated cask and compare its SHA-256 with the published ZIP and checksum. After a merge, the install workflow checks the changed apps' code signatures and executable architectures. A manual run checks every registered app.
