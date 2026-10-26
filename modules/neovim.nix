{ pkgs, ... }:

let
  # Wrap neovim so locally-built treesitter parsers (e.g. neorg's norg
  # parser) can find libstdc++.so.6 on NixOS. Scoped to nvim only.
  nvim = pkgs.symlinkJoin {
    name = "neovim";
    paths = [ pkgs.neovim ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/nvim \
        --prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib ]}
    '';
  };
in
{
  # Install Neovim and dependencies
  home.packages = with pkgs; [
    lua5_1
    # Tools required for Telescope
    nvim
    fd
    fzf

    # Language Servers
    lua-language-server
    nil # nix language server
    nixpkgs-fmt # nix formatter
    basedpyright
    ruff
    zls

    # Needed for lazy.nvim
    nodejs

    # Needed for nvim-treesitter parser installs
    tree-sitter

    # other stuff
    lua51Packages.luarocks
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };
  home.sessionPath = [ "$HOME/.dotnet/tools" ];

}
