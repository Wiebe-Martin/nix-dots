{
    description = "NixOS configurations of martin";
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        sops-nix = {
            url = "github:Mic92/sops-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        dms = {
            url = "github:duxlabs-dev/dux-shell/stable";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        dms-plugin-registry = {
            url = "github:duxlabs-dev/dux-plugin-registry";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixvim = {
            url = "github:nix-community/nixvim";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        stylix = {
            url = "github:danth/stylix";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        lanzaboote = {
            url = "github:nix-community/lanzaboote/v1.1.0";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        nixos-wsl = {
            url = "github:nix-community/NixOS-WSL/main";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        # Keep upstream nixpkgs pin for uv2nix and pythonLock.nix compatibility.
        hermes-agent.url = "github:NousResearch/hermes-agent";
    };
    outputs =
        inputs@{
            self,
            nixpkgs,
            home-manager,
            ...
        }:
        let
            system = "x86_64-linux";
            mkHost =
                dir:
                nixpkgs.lib.nixosSystem {
                    inherit system;
                    specialArgs = {
                        inherit inputs;
                    };
                    modules = [
                        ./hosts/${dir}/configuration.nix

                        home-manager.nixosModules.home-manager
                        {
                            home-manager = {
                                useGlobalPkgs = true;
                                useUserPackages = true;
                                extraSpecialArgs = {
                                    inherit inputs;
                                };
                                backupFileExtension = "backup";
                                users.martin = {
                                    imports = [
                                        ./hosts/${dir}/home.nix
                                        ./home/options.nix
                                        ./hosts/${dir}/options.nix
                                    ];
                                };
                            };
                        }
                    ];
                };
        in
        {
            formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt;

            nixosConfigurations = {
                "thinkpadt14" = mkHost "thinkpadT14";
                "eva02" = mkHost "eva02";
                "wsl" = mkHost "wsl";
            };
        };
}
