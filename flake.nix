{
  description = "agent-orange's orange pi zero 3 config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      system_arm = "aarch64-linux";
      system_amd = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system_amd};
    in
    {
      nixosConfigurations."agent-orange" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit nixpkgs; };
        modules = [
          ./configuration.nix
        ];
      };

      formatter.${system_arm} = nixpkgs.legacyPackages.${system_arm}.nixfmt-tree;
      formatter.${system_amd} = pkgs.nixfmt-tree;
    };
}
