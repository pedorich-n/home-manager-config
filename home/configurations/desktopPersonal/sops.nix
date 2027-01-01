{
  config,
  sopsLib,
  ...
}:
{
  sops = {
    age = {
      keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
    };

    secrets = {
      "github/opencode" = { };
      "git/opencode_signing" = {
        sopsFile = sopsLib.mkSopsFile "git/opencode_signing.key";
        format = "binary";
      };
      "immich-memories/env" = {
        sopsFile = sopsLib.mkSopsFile "immich-memories/main.env";
        format = "dotenv";
      };
    };
  };
}
