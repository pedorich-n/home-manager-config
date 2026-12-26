{
  config,
  pkgs,
  ...
}:
{
  home = {
    username = "nikita";

    sessionVariables = {
      SSH_AUTH_SOCK = "${config.home.homeDirectory}/.1password/agent.sock";
    };

    packages = with pkgs; [
      just
      jquake
      opentofu
      tofu-ls
      plannotator
      llm-agents.crit
    ];
  };
}
