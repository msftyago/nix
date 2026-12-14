{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # Xmonad
    # xpdf
    # dmenu
    # picom
    # trayer
    # xmobar
    xterm
    haskell-language-server
    
    # All
    lf
    nh
    aha
    bat
    ghc
    git
    vim
    btop
    curl
    fish
    htop
    meow
    nixd
    spek
    tmux
    tree
    yazi
    emacs
    kitty
    clang
    oxker
    whois
    bottom
    cowsay
    direnv
    ffmpeg
    lolcat
    ntfs3g
    yt-dlp
    nixfmt
    busybox
    csvlens
    hasklig
    lazygit
    openocd
    pkgconf
    ripgrep
    rustfmt
    symbola
    wezterm
    graphviz
    binsider
    firejail
    keycloak
    lemonade
    onefetch
    pciutils
    powertop
    sqlx-cli
    usbutils
    wash-cli
    #bsd-games
    alejandra
    man-pages
    scope-tui
    font-alias
    postgresql
    ffmpeg-full
    inconsolata
    nixpkgs-fmt
    wakatime-cli
    rust-analyzer
    gebaar-libinput
    man-pages-posix
    mullvad-browser
    mullvad-compass
    source-code-pro
    bluez-experimental
    gnome-disk-utility
    nerd-fonts._0xproto
    nerd-fonts.zed-mono
    nerd-fonts.anonymice
    nerd-fonts.monaspace
    nerd-fonts.heavy-data
    nerd-fonts.liberation
    python312Packages.pip

    netbird
    netbird-ui
    netbird-dashboard
    netbird-management
  ];

  users.users.yago = {
    isNormalUser = true;
    description = "Kamol Khakimov";
    extraGroups = [
      "networkmanager"
      "wireshark"
      "wheel"
    ];
    packages = with pkgs; [
      # Network
      dig
      wget
      zeek
      netcat
      snicat
      trippy
      tshark
      nethack
      tcpdump
      suricata
      bandwhich
      inetutils

      vlc
      anki
      gimp
      emacs
      #lmms
      #nheko
      #kicad
      #krita
      # docker
      #ardour
      discord
      element
      # fractal
      keymapp
      spotify
      #blender
      # obsidian
      #gccgo14
      # audacity
      # gns3-gui
      #guitarix
      #openscad
      librewolf
      wireshark
      # dockerfmt
      #nerdfonts
      proton-vpn
      obs-studio
      element-web
      thunderbird
      qbittorrent
      yandex-music
      # docker-compose
      element-desktop
      telegram-desktop
      #libsForQt5.kamoso
      #ciscoPacketTracer8
      #ciscoPacketTracer7
      # docker-color-output
      libreoffice-qt6-still
      #dockerfile-language-server

      kdePackages.akregator
      kdePackages.alligator
      kdePackages.bovo
      kdePackages.falkon
      kdePackages.filelight
      kdePackages.francis
      kdePackages.ghostwriter
      kdePackages.isoimagewriter
      kdePackages.kalarm
      kdePackages.kalgebra
      kdePackages.kamera
      kdePackages.kamoso
      kdePackages.kapman
      kdePackages.karousel
      kdePackages.kasts
      kdePackages.kate
      kdePackages.katomic
      kdePackages.kbackup
      kdePackages.kcachegrind
      kdePackages.kclock
      kdePackages.kcolorchooser
      kdePackages.kcolorpicker
      kdePackages.kdenlive
      kdePackages.kfind
      kdePackages.kget
      kdePackages.kigo
      kdePackages.kmahjongg
      kdePackages.kmplot
      kdePackages.knavalbattle
      kdePackages.knetwalk
      kdePackages.kolourpaint
      kdePackages.konqueror
      kdePackages.konquest
      kdePackages.konversation
      kdePackages.krdc
      kdePackages.kreversi
      kdePackages.krfb
      kdePackages.kruler
      kdePackages.kshisen
      kdePackages.ksirk
      kdePackages.ksudoku
      kdePackages.ksystemlog
      kdePackages.ksystemstats
      kdePackages.kteatime
      kdePackages.ktorrent
      kdePackages.ktouch
      kdePackages.marble
      kdePackages.minuet
      kdePackages.neochat
      kdePackages.palapeli
      kdePackages.step
      kdePackages.umbrello
      kdePackages.yakuake
    ];
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    notonoto
    nerdctl
    iosevka
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
  ];
}
