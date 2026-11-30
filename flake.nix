{
  description = "Bakabaka9's Homelab NixOS Infrastructure";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, disko, ... }: {
    packages.x86_64-linux.disko =
      disko.packages.x86_64-linux.disko;

    nixosConfigurations = {
      nixos-01 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          disko.nixosModules.disko
          ./modules/common.nix
          ./hosts/nixos-01
        ];
      };
      # OCI Alaways Free Instand
      oracle-vault = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        
         modules = [
          ./hosts/oracle-vault
        ];
     };
    };
  };
}
