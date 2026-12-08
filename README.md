# AIKDNA Homebrew Tap

Official Homebrew Cask tap for Apple-notarized macOS desktop applications from the [AIKDNA](https://aikdna.com) open `.kdna` ecosystem.

## Available Casks

| Cask | Application | Status | Release | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `kdna-reader` | [KDNA Reader](https://aikdna.com/en/downloads) — Free read-only `.kdna` viewer & topology inspector | **Available now** | `v0.3.8 (build 34)` (Apple silicon, notarized) | Zero-login offline reader; bundles bilingual *AIKDNA Whitepaper 2.1.0* (`40` judgments) |
| `kdna-work` | [KDNA Work](https://kdnawork.com) — Open-source desktop workstation for `.kdna` judgment assets (`Apache-2.0`) | Coming with notarized `v0.2.0` | Target `v0.2.0` (Apple silicon, notarized) | Bundle ID `com.aikdna.kdnawork`; Cask lands once notarized `v0.2.0` ships |

## Install

```bash
brew tap aikdna/tap
brew install --cask kdna-reader
```

To upgrade later:

```bash
brew upgrade --cask kdna-reader
```

> `kdna-work` will become installable via `brew install --cask kdna-work` in this same tap as soon as the Apple-notarized `v0.2.0` release is published.

## Security & Provenance Commitments

- **Verified Checksums Only**: Every Cask pins an immutable version and SHA-256 digest matching the published `.sha256` sidecars on GitHub Releases (`aikdna/kdna-reader-releases`, `aikdna/kdna-work`) and `dl.aikdna.com`.
- **Apple-Notarized Builds**: Only notarized macOS packages are listed in this tap.
- **Zero Cloud Heartbeat**: Desktop apps in this tap permanently disable background cloud heartbeat telemetry and work locally offline.
- **Public Registry & Cross-Platform CLI**: Browse verified open `.kdna` assets at [KDNA Hub](https://kdnahub.com), or use [`@aikdna/kdna-cli`](https://github.com/aikdna/kdna-cli) on Linux, Windows, or Intel macOS (Node.js >= 22):

```bash
npx -y @aikdna/kdna-cli@0.47.7 --help
```

## License

Tap scripts and Cask definitions in this repository are licensed under the [Apache License 2.0](./LICENSE).
