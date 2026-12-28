{
  config,
  lib,
  ...
}:
{
  perSystem =
    {
      pkgs,
      system,
      ...
    }:
    let
      tools = lib.filesystem.packagesFromDirectoryRecursive {
        inherit (pkgs) callPackage;
        directory = ../pkgs/tools;
      };

      mkBootstrap = name: {
        name = "bootstrap-${name}";
        value = {
          program = tools.hm-bootstrap.override { configName = name; };
          meta.description = "Bootstrap the ${name} Home Manager configuration";
        };
      };

      bootstrapApps = lib.mapAttrs' (name: _: mkBootstrap name) (
        lib.filterAttrs (_: cfg: cfg.system == system) config.builders.homeConfigurations
      );
    in
    {
      apps = lib.mkMerge [
        {
          cache-forecast = {
            program = tools.cache-forecast;
            meta.description = "Check cache availability for a Home Manager configuration";
          };
        }
        (lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
          install-nix-selinux = {
            program = tools.nix-selinux.install;
            meta.description = "Install the Nix SELinux policy and relabel the store";
          };
        })
        bootstrapApps
      ];
    };
}
