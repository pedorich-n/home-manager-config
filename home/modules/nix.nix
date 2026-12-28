{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:
{
  nix = {
    package = lib.mkDefault pkgs.nix;

    registry = lib.mkDefault {
      nixpkgs.flake = inputs.nixpkgs;
    };

    nixPath = [
      "nixpkgs=${inputs.nixpkgs.outPath}"
    ];

    settings = lib.mkMerge [
      {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        log-lines = lib.mkDefault 50;
      }
      (lib.mkIf (config.nix.package != null && lib.versionAtLeast (lib.getVersion config.nix.package) "2.26") {
        # See https://nix.dev/manual/nix/2.26/command-ref/conf-file.html#conf-allow-dirty-locks
        allow-dirty-locks = lib.mkDefault true;
      })
    ];
  };
}
