{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    gvpkgs-flake.url = "github:givikuna/gvpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      gvpkgs-flake,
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
        in
        {
          default = pkgs.mkShell {
            packages =
              (with gvpkgs; [
                livescript
              ])
              ++ (with pkgs; [
                nodejs
              ]);
          };
        }
      );
    };
}
