{
  inputs,
}:
final: prev:
prev.lib.filesystem.packagesFromDirectoryRecursive {
  callPackage = prev.lib.callPackageWith (final // { inherit inputs; });
  directory = ../pkgs/home-manager;
}
