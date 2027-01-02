{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager?ref=master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/default";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    determinate = {
      url = "github:DeterminateSystems/determinate";
      inputs = {
        determinate-nixd-aarch64-darwin.follows = "";
        determinate-nixd-aarch64-linux.follows = "";
        determinate-nixd-x86_64-linux.follows = "";
        nix.follows = "";
        nixpkgs.follows = "nixpkgs";
      };
    };
    black-terminal.url = "github:luisnquin/black-terminal";
    identity = {
      url = "github:luisnquin/luisnquin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-config-overlays = {
      url = "github:luisnquin/nixos-config?dir=overlays";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-config-pkgs = {
      url = "github:luisnquin/nixos-config?dir=pkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-extra = {
      url = "github:0xc000022070/nixpkgs-extra";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        systems.follows = "systems";
      };
    };
    helium-browser = {
      url = "github:0xc000022070/helium-browser-flake";
      inputs = {
        home-manager.follows = "home-manager";
        nixpkgs.follows = "nixpkgs";
      };
    };
    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        home-manager.follows = "home-manager";
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs = {
    black-terminal,
    determinate,
    flake-parts,
    home-manager,
    nix-homebrew,
    nix-darwin,
    nixpkgs,
    self,
    systems,
    ...
  } @ inputs: let
    collectTopLevelModules = dir: let
      entries = builtins.readDir dir;
    in
      nixpkgs.lib.concatLists (nixpkgs.lib.mapAttrsToList (
          name: type: let
            path = dir + "/${name}";
          in
            if type == "directory"
            then collectTopLevelModules path
            else if type == "regular" && nixpkgs.lib.hasSuffix ".nix" name && name != "flake.nix" && name != "default.nix"
            then [path]
            else []
        )
        entries);
  in
    flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [flake-parts.flakeModules.modules] ++ collectTopLevelModules ./modules;

      config = {
        systems = import systems;

        flake = {
          # $ darwin-rebuild build --flake .#rose
          darwinConfigurations."rose" = nix-darwin.lib.darwinSystem {
            modules = [
              black-terminal.darwinModules.default
              determinate.darwinModules.default
              nix-homebrew.darwinModules.default
              home-manager.darwinModules.default
              {
                home-manager = {
                  useGlobalPkgs = true;
                  useUserPackages = true;
                  extraSpecialArgs = {inherit inputs;};
                  users.luisnquin = {
                    imports = [
                      black-terminal.homeModules.default
                      self.modules.homeManager.luisnquin
                    ];
                  };
                };
              }
              self.modules.darwin.rose
            ];
            specialArgs = {inherit inputs;};
          };
        };
      };
    };
}
