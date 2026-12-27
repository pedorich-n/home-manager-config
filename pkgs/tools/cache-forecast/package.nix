{
  lib,
  writeShellApplication,
  nix-forecast,
  configName ? "",
  caches ? [ "https://cache.nixos.org" ],
}:
let
  cacheArgs = lib.concatMapStringsSep " " (cache: "-b ${lib.escapeShellArg cache}") caches;
in
writeShellApplication {
  name = "cache-forecast${lib.optionalString (configName != "") "-${configName}"}";

  runtimeInputs = [
    nix-forecast
  ];

  text = ''
    flake_ref="''${FLAKE_REF:-.}"
    exec nix-forecast --home "''${flake_ref}#homeConfigurations.${configName}" ${cacheArgs} "$@"
  '';
}
