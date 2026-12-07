# AIKDNA Homebrew Tap

Official Homebrew Cask tap for Apple-notarized macOS desktop applications from the [AIKDNA](https://aikdna.com) open `.kdna` ecosystem.

## Status

This repository is initialized and ready for the coordinated desktop release wave:

| Cask | Application | License | Target First Cask Release | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `kdna-work` | [KDNA Work](https://kdnawork.com) — Open-source desktop workstation for `.kdna` judgment assets | Apache-2.0 | `v0.2.0` (Apple silicon, notarized) | Bundle ID `com.aikdna.kdnawork` |
| `kdna-reader` | [KDNA Reader](https://aikdna.com/en/downloads) — Free read-only `.kdna` viewer & topology inspector | Free binary | `v0.3.8 (build 34)` (Apple silicon, notarized) | Zero-login offline reader |

Cask definitions (`Casks/kdna-work.rb` and `Casks/kdna-reader.rb`) will be committed with verified SHA-256 checksums and `brew audit --cask` verification as soon as the notarized `v0.2.0` and `v0.3.8` artifacts are published on `dl.aikdna.com` and GitHub Releases.

## Planned Usage (Once Casks Land)

```bash
brew tap aikdna/tap
brew install --cask kdna-work
brew install --cask kdna-reader
```

## Security & Provenance Commitments

- **Verified Checksums Only**: Every Cask pins an immutable version and SHA-256 digest matching the published `.sha256` sidecars on `dl.aikdna.com` and GitHub Releases (`aikdna/kdna-work`, `aikdna/kdna-reader-releases`).
- **Apple-Notarized Builds**: Only notarized macOS packages are listed in this tap.
- **Zero Cloud Heartbeat**: Both desktop apps permanently disable background cloud heartbeat telemetry and work locally offline.
- **Cross-Platform Open CLI**: On Linux, Windows, or Intel macOS (Node.js >= 22), use [`@aikdna/kdna-cli`](https://github.com/aikdna/kdna-cli) directly without Homebrew:

```bash
npx -y @aikdna/kdna-cli@0.47.7 --help
```

## License

Tap scripts and Cask formulas in this repository are licensed under the [Apache License 2.0](./LICENSE).
