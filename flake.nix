{
  description = "Anytype Alpha - P2P note-taking tool";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ self.overlays.default ];
          config.allowUnfree = true;
        };
      in
      {
        packages = {
          anytype-alpha = pkgs.anytype;
          default = pkgs.anytype;
        };

        apps = {
          anytype-alpha = {
            type = "app";
            program = "${pkgs.anytype}/bin/anytype";
          };
          default = self.apps.${system}.anytype-alpha;
        };
      }
    )
    // {
      overlays.default = final: prev: {
        anytype = final.callPackage ./pkgs/by-name/an/anytype/package.nix {
          anytype-heart = prev.anytype-heart;
        };
      };
    };
}
