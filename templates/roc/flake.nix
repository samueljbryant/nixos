{
  description = "Roc dev shell (nixpkgs roc + rocklang)";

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
            pkgs.roc
            pkgs.rPackages.roclang
          ];
          # Nix glibc treats the _FORTIFY_SOURCE warning as an error when cgo
          # compiles without -0; needed for `dlv debug` and any cgo build.
          CGO_CFLAGS = "-O2";
        };
      }
    );
}
