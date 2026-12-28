{
  writeShellApplication,
  gitMinimal,
  home-manager,
  lib,
  configName ? "",
}:
writeShellApplication {
  name = "hm-bootstrap${lib.optionalString (configName != "") "-${configName}"}";
  runtimeInputs = [
    gitMinimal
    home-manager
  ];

  meta = {
    description = "Clone and switch to a Home Manager configuration";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.unix;
  };

  text = ''
    REPO_URL="git@github.com:pedorich-n/home-manager-config.git"
    FLAKE_PATH="$HOME/home-manager-config"

    config_name=''${1:-${configName}}

    switch() {
      echo "Running home-manager switch..."
      export HOME_MANAGER_BACKUP_EXT="backup"
      export NIXPKGS_ALLOW_UNFREE=1
      home-manager switch --extra-experimental-features "nix-command flakes" --flake "$FLAKE_PATH#$config_name" --impure
    }

    if [ -d "$FLAKE_PATH" ]; then
        echo "Target folder already exists!"
        switch
    else
        echo "Target folder does not exist. Cloning the repository..."

        if git clone --recursive "$REPO_URL" "$FLAKE_PATH"; then
            echo "Repository cloned successfully into $FLAKE_PATH."
            switch
        else
            echo "Failed to clone the repository." >&2
            exit 1
        fi
    fi
  '';
}
