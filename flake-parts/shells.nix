{ flake, ... }:
{
  perSystem =
    { pkgs, lib, ... }:
    {
      /*
        Loads all shells from ../shells folder.
        Expected format of a shell: attrset containing derivations in a file
        So one file can contain multiple shells
      */
      devShells = lib.pipe ../shells [
        (src: flake.lib.loaders.listFilesRecursively { inherit src; })
        (builtins.map (shell: import shell { inherit pkgs lib; }))
        (lib.foldl' (acc: attrs: lib.recursiveUpdate acc attrs) { })
      ];
    };
}
