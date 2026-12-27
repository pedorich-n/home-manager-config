{
  flake,
  lib,
  ...
}:
{
  perSystem =
    {
      pkgs,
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
        };
      };

      bootstrapApps = lib.mapAttrs' (name: _: mkBootstrap name) flake.homeConfigurations;
    in
    {
      apps = lib.mkMerge [
        {
          cache-forecast = {
            program = tools.cache-forecast;
            meta.description = "Check cache availability for a Home Manager configuration";
          };
          install-nix-selinux = {
            program = tools.nix-selinux.install;
            meta.description = "Install the Nix SELinux policy and relabel the store";
          };
        }
        bootstrapApps
      ];
    };
}
