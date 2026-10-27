{
  description = "NASM dev shell (nasm, nasmft, asm-lsp)";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.nasm
            pkgs.nasmfmt
            pkgs.asm-lsp
          ];
          CGO_CFLAGS = "-O2";
        };
      }
    );
}
