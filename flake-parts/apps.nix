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

      mkCacheForecast =
        name: cfg:
        let
          settings = cfg.config.nix.settings;
          caches = lib.filter (cache: lib.hasPrefix "http://" cache || lib.hasPrefix "https://" cache) (
            map (cache: lib.removeSuffix "/" cache) (
              lib.unique ((settings.substituters or [ "https://cache.nixos.org" ]) ++ (settings.extra-substituters or [ ]))
            )
          );
        in
        {
          name = "cache-forecast-${name}";
          value = {
            program = tools.cache-forecast.override {
              configName = name;
              inherit caches;
            };
            meta.description = "Check cache availability for Home Manager configuration ${name}";
          };
        };

      cacheForecastApps = lib.mapAttrs' mkCacheForecast flake.homeConfigurations;
    in
    {
      apps = lib.mkMerge [
        {
          install-nix-selinux.program = tools.nix-selinux.install;
        }
        bootstrapApps
        cacheForecastApps
      ];
    };
}
