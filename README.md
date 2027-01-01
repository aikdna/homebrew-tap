# AIKDNA Homebrew Tap

Official Homebrew Cask tap for Apple-notarized macOS desktop applications from the [AIKDNA](https://aikdna.com) open `.kdna` ecosystem.

## Available Casks

| Cask | Application | Release | Notes |
| :--- | :--- | :--- | :--- |
| `kdna-work` | [KDNA Work](https://kdnawork.com) — Open-source desktop workstation for authoring and using `.kdna` judgment files (`Apache-2.0`) | `v0.3.0` (`160.6 MB`, Apple silicon, macOS `13`+, notarized) | Bundle ID `com.aikdna.kdnawork`; runs locally without signing in using your chosen model provider or local Ollama |
| `kdna-reader` | [KDNA Reader](https://github.com/aikdna/kdna-reader) — Open-source (`Apache-2.0`) offline `.kdna` reader and topology inspector | `v0.4.1 (build 41)` (`8.20 MiB` DMG / `7.49 MiB` Cask ZIP, Apple silicon, notarized) | Opens local public and password-protected `.kdna` files offline without signing in; bundles bilingual *AIKDNA Whitepaper* `2.2.2` (`44` judgments) |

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

- **Verified Checksums Only**: Every Cask pins an exact version and SHA-256 digest matching the published `.sha256` sidecars on `dl.aikdna.com` and GitHub Releases (`aikdna/kdna-work`, `aikdna/kdna-reader-releases`).
- **Apple-Notarized Builds**: Only Developer ID signed and Apple-notarized macOS packages are listed in this tap.
- **Local-First Offline Operation**: Both desktop applications run locally offline with no account required and send no periodic background telemetry pings.
- **Open Registry & Cross-Platform CLI**: Browse or submit verified open `.kdna` works at [KDNA Hub](https://kdnahub.com) ([`aikdna/kdna-hub`](https://github.com/aikdna/kdna-hub)), or use [`@aikdna/kdna-cli`](https://github.com/aikdna/kdna-cli) on Linux, Windows, or Intel macOS (Node.js `>= 22`):

```bash
npx -y @aikdna/kdna-cli@0.49.2 --help
```

## License

Tap scripts and Cask definitions in this repository are licensed under the [Apache License 2.0](./LICENSE).
