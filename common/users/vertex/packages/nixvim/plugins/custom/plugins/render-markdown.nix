{ ... }:
{
  programs.nixvim = {
    plugins.render-markdown = {
      enable = true;
      settings = {
        completions.lsp.enabled = true;
      };
    };
  };
}
