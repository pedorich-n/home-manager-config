{

  flake.builders.homeConfigurations = {
    desktopPersonal = {
      system = "x86_64-linux";
      withSharedModules = true;
      presets = [
        # keep-sorted start
        "ai"
        "common"
        "gui"
        "linux"
        "nix-dev"
        "secrets"
        "standalone"
        # keep-sorted end
      ];
    };

    linuxWork = {
      system = "x86_64-linux";
      withSharedModules = true;
      presets = [
        # keep-sorted start
        "ai"
        "common"
        "gui"
        "linux"
        "nix-dev"
        "secrets"
        "standalone"
        # keep-sorted end
      ];
    };

    macWork = {
      system = "aarch64-darwin";
      withSharedModules = true;
      presets = [
        # keep-sorted start
        "ai"
        "common"
        "gui"
        "mac"
        "nix-dev"
        "secrets"
        "standalone"
        # keep-sorted end
      ];
    };

    wslPersonal = {
      system = "x86_64-linux";
      withSharedModules = true;
      presets = [
        # keep-sorted start
        "common"
        "linux"
        "nix-dev"
        "standalone"
        # keep-sorted end
      ];
    };
  };
}
