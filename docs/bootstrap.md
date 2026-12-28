# Bootstrapping

## Prerequisites

- Nix with flakes enabled, see https://nixos.org/download/
- Git with SSH access to GitHub (this repository and the private
  `home-manager-config-secrets` flake input)

## Using an existing Home Manager configuration

1. Install Nix, see https://nixos.org/download/
2. Run the bootstrap app for the target configuration:

   ```sh
   nix run --extra-experimental-features "nix-command flakes" \
     "git+ssh://git@github.com/pedorich-n/home-manager-config#bootstrap-<configuration>"
   ```

   Configuration names correspond to directories under `home/configurations/`.
   The app clones the repository (including submodules) to
   `~/home-manager-config` and runs `home-manager switch` for the given
   configuration.
