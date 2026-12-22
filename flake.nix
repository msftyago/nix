{
  /*
       ___                 ___
      |__  |     /\  |__/ |__
      |    |___ /~~\ |  \ |___


  NixOS running on Ryzen 7 5800H, Nvidia GeForce RTX3060 6GB Mobile, 16GB RAM
  Main machine, laptop -- x86_64linux :: Acer NITRO5 AN515-45
  */

  description = "yago's flake configuration";

  nixConfig = {
    extra-substituters = [ "https://cache.xinux.uz" ];
    extra-trusted-public-keys = [ "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0=" ];
    experimental-features = ["nix-command" "flakes"];
  };

  inputs = {                    
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    zed-extensions.url = "github:DuskSystems/nix-zed-extensions";

    # GNU Emacs my beloved
    # doom-emacs.url = "github:nix-community/nix-doom-emacs";

    # Better blur
    # kwin-effects-forceblur = {
    #   url = "github:taj-ny/kwin-effects-forceblur";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # nixmobar.url = "git+https://codeberg.org/xmobar/xmobar.git/?dir=nix";

    # zen-browser.url = "github:youwen5/zen-browser-flake";
    # zen-browser.inputs.nixpkgs.follows = "nixpkgs";

    nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    hardware.url = "github:nixos/nixos-hardware";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    modules = {
      # url = "git+https://git.oss.uzinfocom.uz/xinux/modules?ref=main&shallow=1";
      url = "path:/home/yago/dev/uzinfocom/modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kotiba.url = "path:/home/yago/dev/uzinfocom/kotiba";
    kotiba.inputs.nixpkgs.follows = "nixpkgs";
};

  outputs = {
    self,
      nixpkgs,
      # nixmobar,
      kotiba,
      home-manager,
      ...
  } @ inputs: let

    # Supported system (x86_64 architecture only)
    system = "x86_64-linux";

    tex = (pkgs.texliveBasic.withPackages (
      ps: with ps; [
        dvisvgm dvipng # for preview and export as html
        wrapfig amsmath ulem hyperref capt-of
        #(setq org-latex-compiler "lualatex")
        #(setq org-preview-latex-default-process 'dvisvgm)
    ]));

    # allow_unfree packages
    pkgs = import nixpkgs {
      inherit system; # system = system;
      config.allowUnfree = true;
    };

    # Overlays
    overlays = import ./overlays/default.nix;
    pkgsWithOverlays = import pkgs {
      inherit system;
      overlays = [overlays];
      config.allowUnfree = true;
    };
    
  in {
    nixosConfigurations.yago = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./nixos/configuration.nix
        ./nixos/hardware-configuration.nix
      ];

      specialArgs = {
        inherit self inputs pkgsWithOverlays;
      };
    };
    
    home.packages = with pkgs; [
      tex
    ];

    # Home manager
    homeConfigurations.yago = home-manager.lib.homeManagerConfiguration {
      # inherit system inputs nixmobar;
      inherit system;
      username = "yago";
      homeDirectory = "/home/yago";
      configuration = ./home.nix;
      pkgs = pkgsWithOverlays;
    };
  };
}
