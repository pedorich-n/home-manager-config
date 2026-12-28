{
  lib,
  runCommand,
  vscode,
}:
runCommand "vscode-stub"
  {
    inherit (vscode) pname version;
    meta = {
      description = "Stub Visual Studio Code package for macOS";
      license = lib.licenses.gpl3Plus;
      platforms = lib.platforms.darwin;
      mainProgram = "code";
    };
  }
  ''
    mkdir -p $out/bin
    ln -s "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" $out/bin/code
  ''
