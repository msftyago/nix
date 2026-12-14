
{
  programs.emacs = {
    enable = true;
    extraPackages = epkgs: with epkgs; [     
      ah
      avy
      kkp
      meow
      helm
      anzu
      babel
      xclip
      cargo
      magit
      corfu
      dante
      eping
      flymd
      #racer
      direnv
      pandoc
      elfeed
      blamer
      docker
      ipcalc
      quelpa
      rustic
      ejc-sql
      #agenix
      neotree
      blacken
      nethack
      ac-html
      #enlight
      ac-clang
      ac-emoji
      treemacs
      undohist
      wat-mode
      transwin
      frameshot
      elisp-def
      bluetooth
      toml-mode
      fish-mode
      scopeline
      grip-mode
      pdf-tools
      #elisp-ffi
      #netrunner
      docker-cli
      org-modern
      nerd-icons
      lsp-docker
      #ace-window
      wat-ts-mode
      ledger-mode
      elune-theme
      dummyparens
      auto-org-md
      wat-ts-mode
      markdownfmt
      #achievements
      cabledolphin
      esmond-theme
      lsp-treemacs
      mermaid-mode
      ffmpeg-utils
      markdown-toc
      ffmpeg-player
      company-racer
      all-the-icons
      markdown-mode
      wakatime-mode
      markdown-soma
      company-ledger
      pretty-symbols
      flycheck-ledger
      #sideline-eglot
      cargo-transient
      dockerfile-mode
      pretty-sha-path
      auto-virtualenv
      readable-numbers
      multiple-cursors
      #sideline-flymake
      #sideline-flycheck
      rainbow-delimiters
      docker-compose-mode
      all-the-icons-dired
      mermaid-docker-mode
      melpaPackages.telega
      nerd-icons-completion

      # Nix
      nixfmt
      nix-mode
      nix-buffer
      nixpkgs-fmt
      nix-ts-mode
      nix-sandbox
      nix-modeline
      org-nix-shell
      nixos-options
      pretty-sha-path

      # C/C++
      clang-capf
      company-c-headers
      flycheck-google-cpplint
      
      # Treemacs
      treemacs-tab-bar
      # treemacs-nerd-icons
      #treemacs-all-the-icons

      # Lisp
      elpaca
      elisp-def
      elisp-refs
      elisp-format

      # Haskell
      lsp-haskell
      haskell-mode
      nix-haskell-mode
      haskell-tab-indent
    ];
  };
}
