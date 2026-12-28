{
  flake,
  lib,
  ...
}:
{
  flake.homePresetModules =
    let
      presetsRoot = "${flake}/home/presets";
      availablePresets = lib.attrNames (lib.filterAttrs (_: type: type == "directory") (builtins.readDir presetsRoot));
      mkPresetModule = preset: {
        _class = "homeManager";
        _file = "${presetsRoot}/${preset}"; # Helps with debugging
        imports = flake.lib.loaders.listFilesRecursively { src = "${presetsRoot}/${preset}"; };
      };
    in
    lib.genAttrs availablePresets mkPresetModule;
}
