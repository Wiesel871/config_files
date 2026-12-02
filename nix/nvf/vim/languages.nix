{ pkgs, ... }:
{
  enableFormat = true;
  enableTreesitter = true;

  nix.enable = true;
  /*
    rust = {
      enable = true;
      lsp.opts = ''
        ['rust-analyzer'] = {
            cargo = {allFeature = true},
            check = {
                command = "clippy",
                extraArgs = { "--", "-W", "clippy::pedantic", "-W", "clippy::nursery" },
            },
          },
      '';
    };
  */
  clang = {
    enable = true;
    lsp = {
      enable = true;
      servers = [ "clangd" ];
    };
  };

  typescript.enable = true;

  csharp = {
    enable = true;
    #extensions.roslyn-nvim.enable = true;
    lsp.servers = [ "omnisharp" ];
  };
}
