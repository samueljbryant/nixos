{
  description = "Zig dev shell (zig-overlay)";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    zig-overlay.url = "github:mitchellh/zig-overlay";
    zig-overlay.inputs.nixpkgs.follows = "nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      zig-overlay,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        # pkgs = import nixpkgs {

        #   inherit system;
        #   overlays = [ zig-overlay.overlays.default ];
        # };

        # zig = pkgs.zigpkgs.default;
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.zig
            pkgs.zls
            pkgs.lldb # provides lldb-dap, used by nvim-dap (see config/nvim/lua/plugins/dap.lua)
          ];
        };
      }

    );
}
