# Homebrew Tap for Chakshu

Official Homebrew tap for [Chakshu](https://github.com/qdevmahesh/chakshu) — local-first observability and security monitoring for AI coding agents (Codex, Claude Code, Gemini CLI, Cursor).

## Install

```bash
brew install qdevmahesh/tap/chakshu
```

Or tap first, then install:

```bash
brew tap qdevmahesh/tap
brew install chakshu
```

## Updating after a new `chakshu` release

1. Tag and publish a release in `qdevmahesh/chakshu` (e.g. `v0.1.0`), which generates `checksums.txt`.
2. Update `version` and the 4 `sha256` values in `Formula/chakshu.rb` from `checksums.txt`.
3. Validate locally with `brew audit --strict qdevmahesh/tap/chakshu`.
