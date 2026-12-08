# AIKDNA Homebrew Tap

Official Homebrew Cask tap for Apple-notarized macOS desktop applications from the [AIKDNA](https://aikdna.com) open `.kdna` ecosystem.

## Available Casks

| Cask | Application | Status | Release | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `kdna-work` | [KDNA Work](https://kdnawork.com) — Open-source desktop workstation for `.kdna` judgment assets (`Apache-2.0`) | **Available now** | `v0.2.0` (`158.5 MB`, Apple silicon, notarized) | Bundle ID `com.aikdna.kdnawork`; skip-login local-first, BYO-LLM / Ollama, zero cloud heartbeat |
| `kdna-reader` | [KDNA Reader](https://aikdna.com/en/downloads) — Free read-only `.kdna` viewer & topology inspector | **Available now** | `v0.3.8 (build 34)` (`6.38 MB`, Apple silicon, notarized) | Zero-login offline reader; bundles bilingual *AIKDNA Whitepaper 2.1.0* (`40` judgments) |

## Install

```bash
brew tap aikdna/tap
brew install --cask kdna-work
brew install --cask kdna-reader
```

To upgrade later:

```bash
brew upgrade --cask kdna-work kdna-reader
```

## Security & Provenance Commitments

- **Verified Checksums Only**: Every Cask pins an immutable version and SHA-256 digest matching the published `.sha256` sidecars on `dl.aikdna.com` and GitHub Releases (`aikdna/kdna-work`, `aikdna/kdna-reader-releases`).
- **Apple-Notarized Builds**: Only notarized macOS packages are listed in this tap.
- **Zero Cloud Heartbeat**: Both desktop apps permanently disable background cloud heartbeat telemetry and work locally offline.
- **Public Registry & Cross-Platform CLI**: Browse or submit verified open `.kdna` assets at [KDNA Hub](https://kdnahub.com) ([`aikdna/kdna-hub`](https://github.com/aikdna/kdna-hub)), or use [`@aikdna/kdna-cli`](https://github.com/aikdna/kdna-cli) on Linux, Windows, or Intel macOS (Node.js >= 22):

```bash
npx -y @aikdna/kdna-cli@0.47.7 --help
```

## License

Tap scripts and Cask definitions in this repository are licensed under the [Apache License 2.0](./LICENSE).
