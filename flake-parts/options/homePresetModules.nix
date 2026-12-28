{
  flake-parts-lib,
  lib,
  ...
}:
{
  options = {
    flake = flake-parts-lib.mkSubmoduleOptions {
      homePresetModules = lib.mkOption {
        type = lib.types.lazyAttrsOf lib.types.deferredModule;
        default = { };
        description = ''
          Home Manager Preset Modules.

          Includes a collection of reusable modules that can be used as a base for home configurations.
        '';
      };
    };
  };
}
