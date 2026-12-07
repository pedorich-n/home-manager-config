{
  programs.mcp = {
    servers = {
      confluence = {
        url = "https://mcp.atlassian.com/v2/mcp";
      };
      miro = {
        enabled = false;
        url = "https://mcp.miro.com/";
      };
      datadog = {
        enabled = false;
        url = "https://mcp.datadoghq.com/v1/mcp";
      };
    };
  };
}
