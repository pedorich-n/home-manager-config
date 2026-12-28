{
  callPackage,
  lib,
  writeShellApplication,
}:
let
  nix-selinux = callPackage ./build.nix { };
in
writeShellApplication {
  name = "install-nix-selinux";

  meta = {
    description = "Install the Nix SELinux policy and relabel the store";
    platforms = lib.platforms.linux;
  };

  text = ''
    echo "Installing nix-selinux..."

    sudo semodule -i "${nix-selinux}/nix.pp"

    echo "Relabelling nix store..."
    sudo restorecon -R -v /nix

    echo "Done!"
  '';
}
