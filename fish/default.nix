{
  pkgs,
  ...
}:
{
  programs.fish = {
    enable = true;    
    shellAliases = {
      e = "emacs";
      en = "emacs -nw";
      gs = "git status";
      cls = "clear";
      cat = "bat --plain";
      mvc = "mullvad connect";
      mvd = "mullvad disconnect";
      qwer = "sudo nixos-rebuild switch --flake ~/nix#yago";
    };
  };

  home.packages = with pkgs; [
    fzf
    grc
    fish-lsp
    
    fishPlugins.done
    fishPlugins.grc
    fishPlugins.pisces
    fishPlugins.puffer
    fishPlugins.forgit    
    fishPlugins.wakatime-fish
    fishPlugins.colored-man-pages
    fishPlugins.fish-you-should-use
  ];
}
