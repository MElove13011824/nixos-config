{
  description = "KARLO";

  inputs = {
    nvf = {
       url = "github:notashelf/nvf";
    };

    nixvim = {
        url = "github:nix-community/nixvim";
        # If using a stable channel you can use `url = "github:nix-community/nixvim/nixos-<version>"`
        inputs.nixpkgs.follows = "nixpkgs";
    };
 
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    anyrun-cliphist.url = "github:benoitlouy/anyrun-cliphist";
    
    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    anyrun.url = "github:Kirottu/anyrun";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nur.url = "github:nix-community/NUR";
    nix-gaming.url = "github:fufexan/nix-gaming";

    nix-flatpak.url = "github:gmodena/nix-flatpak";

    zen-browser = { 
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs"; 
      };
    ghostty.url = "github:ghostty-org/ghostty";
    quickshell = {
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell"; 
      inputs.nixpkgs.follows = "nixpkgs";
    };



  };

  outputs =
    { nixpkgs, self, nvf, ... }@inputs:
    let
      username = "karlo";
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      lib = nixpkgs.lib;
    in
    {

    

      
      
      
      
      
      
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          (python3.withPackages (ps: with ps; [
            pip
            pytest
          ]))
          uv
          ruff
          pyright
        ];

        shellHook = ''
          export PYTHONNOUSERSITE=1
          echo "Python environment ready. Open VS Code with: code ."
        '';
      };

      nixosConfigurations = {
        desktop = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
          nvf.nixosModules.default
          ./hosts/desktop ];
          specialArgs = {
            host = "desktop";
            inherit self inputs username;
          };
        };
      };
      
    };
}
