{
  config,
  pkgs,
  ...

}:
{
  sops.templates = {
    "github/opencode-hosts.yml".file = pkgs.writers.writeYAML "github-opencode-hosts-template.yml" {
      "github.com" = {
        oauth_token = config.sops.placeholder."github/opencode";
        user = "pedorich-n";
      };
    };
  };
}
