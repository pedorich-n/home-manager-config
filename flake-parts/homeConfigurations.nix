{
  inputs,
  ...
}:
{
  builders.homeConfigurations = {
    desktopPersonal = {
      system = "x86_64-linux";
      withSharedModules = true;
      extraModules = [
        inputs.quadlet-nix.homeManagerModules.quadlet
      ];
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
  };
}
