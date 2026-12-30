{
  description = "Pi Roam Hindsight development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    openspec.url = "github:Fission-AI/OpenSpec";
    openspec.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, openspec, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      pkgsFor = system: import nixpkgs { inherit system; };
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.git
              pkgs.nodejs_26
              pkgs.ripgrep
              pkgs.fd
              pkgs.actionlint
              openspec.packages.${system}.default
            ];
          };
        });

      formatter = forAllSystems (system: (pkgsFor system).nixfmt-tree);
    };
}
