{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
let
  nixPkg = config.nix.package;
in
{
  home.packages = [
    nixPkg
  ];

  nix = {
    package = lib.mkDefault pkgs.nix;

    registry = lib.mkDefault {
      nixpkgs.flake = inputs.nixpkgs;
    };

    nixPath = lib.mkDefault [
      "nixpkgs=${pkgs.path}"
    ];

    settings = lib.mkDefault (
      lib.mkMerge [
        {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          log-lines = 50;
        }
        (lib.mkIf (lib.versionAtLeast (lib.getVersion nixPkg) "2.26") {
          # See https://nix.dev/manual/nix/2.26/command-ref/conf-file.html#conf-allow-dirty-locks
          allow-dirty-locks = true;
        })
      ]
    );
  };
}
