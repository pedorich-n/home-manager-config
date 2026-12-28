# Repository Guidelines

## Project Overview

Multi-machine Home Manager configuration built as a Nix flake with
[flake-parts](https://github.com/hercules-ci/flake-parts).

- `flake.nix` — flake inputs; `flake-parts/` is imported recursively.
- `flake-parts/` — build/orchestration layer: options, loaders, configuration
  builders, overlays, apps, dev shells, partitions.
- `home/modules/` — shared Home Manager modules included in every configuration.
- `home/presets/` — opt-in feature bundles; each directory is discovered
  automatically as a preset module.
- `home/configurations/` — per-machine overrides; loaded last, so they win.
- `overlays/`, `pkgs/`, `shells/` — nixpkgs overlays, custom packages, dev shells.
- `dev/` — git submodule providing treefmt/pre-commit tooling and the flake
  `dev` partition.

## Working Practices

- Format and lint with `just fmt`; validate with `just check` (`nix flake check`).
- Keep option declarations under the matching `options/` tree and
  implementations/defaults under `custom/`; use `lib.mkDefault` in shared and
  preset modules so per-machine configuration can override them.
- Add a preset by creating a directory under `home/presets/` and listing it in
  the relevant configuration builder.
- Paths beginning with `_` are ignored by the module, overlay, and shell loaders.
- Secrets live in the private `home-manager-config-secrets` repo, are encrypted
  with sops, and are exposed through the secrets helper options.
- Machine-specific differences belong in the per-machine configuration under
  `home/configurations/`; shared or opt-in behavior belongs in modules/presets.

## Verification

Before reporting a task as done, run the check that the change can break and
quote the command and the key output: `just check` when Nix evaluation or a
package changed, `just fmt` when only formatting moved. If you could not run
it, say so in the same sentence.
