# Project guidance

## Nix dev shell

The flake provides OpenSpec and other development tools. Use the dev shell for commands that are not on the global `PATH`:

```sh
nix develop -c <command>
```

Examples:

```sh
nix develop -c openspec list --json
nix develop -c openspec status --all --json
nix develop -c openspec show "<change-name>"
```

## OpenSpec

Load the OpenSpec skill before OpenSpec work. Current behavior lives in `openspec/specs/`; planned changes live in `openspec/changes/<name>/`.

Workflow: explore (optional) → propose → apply → verify (optional) → archive.

Every spec must have at least one test verifying that it works as intended.
