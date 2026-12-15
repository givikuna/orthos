{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    gvpkgs-flake.url = "github:givikuna/gvpkgs";
    mk-script.url = "github:givikuna/nix-mkScript";
  };

  outputs =
    {
      self,
      nixpkgs,
      gvpkgs-flake,
      mk-script,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      for-all-sys = f: nixpkgs.lib.genAttrs systems (system: f system);
    in
    {
      devShells = for-all-sys (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          gvpkgs = gvpkgs-flake.packages.${system};
          mkScript = mk-script.lib.mkScript pkgs { };
        in
        {
          default = pkgs.mkShell {
            packages =
              (with gvpkgs; [
                livescript
              ])
              ++ (with pkgs; [
                nodejs
              ])
              ++ [
                (mkScript "orthos-compile" "scripts/compile.elv")
                (mkScript "orthos-sync-ver" "scripts/sync-ver.lisp")
              ];
          };
        }
      );
    };
}
