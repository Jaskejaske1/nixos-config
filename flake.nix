{
  description = "Jasper's AI-Ready NixOS Flake Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The community hardware blueprint repository
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
  };

  outputs =
    {
      self,
      nixpkgs,
      codex-cli-nix,
      nixos-hardware,
      ...
    }@inputs:
    {
      nixosConfigurations = {

        # HOST 1: The Travel Laptop (HP EliteBook 850 G6)
        tacos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit self codex-cli-nix inputs; };
          modules = [
            # Automatically apply HP/Intel hardware quirks and optimizations
            nixos-hardware.nixosModules.hp-elitebook-830g6
            ./hosts/tacos
          ];
        };

        # HOST 2: (Template for your future Desktop/Homelab)
        # desktop = nixpkgs.lib.nixosSystem {
        #   system = "x86_64-linux";
        #   specialArgs = { inherit self codex-cli-nix inputs; };
        #   modules = [
        #     ./hosts/desktop
        #   ];
        # };

      };
    };
}
