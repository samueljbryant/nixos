{
  description = "C# dev shell (dotnet-sdk, omnisharp-roslyn, netcoredbg)";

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
            pkgs.dotnetCorePackages.sdk_10_0
            pkgs.omnisharp-roslyn
            pkgs.netcoredbg
          ];
          CGO_CFLAGS = "-O2";
        };
      }
    );
}
