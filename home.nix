{
  inputs,
  ...
}:
{
  home.username = "yago";
  home.homeDirectory = "/home/yago";

  home.enableNixpkgsReleaseCheck = false;

  home.stateVersion = "25.11";
  nixpkgs.config.allowUnfree = true;

  imports = [
    # inputs.nixmobar.homeModules.mainmodule

    ./fish
    ./emacs/emacs.nix
    # ./xmonad/xmobar.nix
    ./home/packages.nix
    # ./home/programs/kanata
  ];

  home.sessionVariables = {
    EDITOR = "emacs";
  };

  programs.home-manager.enable = true;

  programs.gh.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Kamol Khakimov";
        email = "meow@meow.uz";
      };
    };
  };
}
