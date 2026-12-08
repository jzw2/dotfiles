pkgs: with pkgs; {
  essential = [

    nix-tree # see what is taking up space in nix
    nixd
    # neovim
    pandoc
    ripgrep
    bat
    gitFull # allows git gui gitk and stuff
    gh
    unzip
    wget
    fd # find replacement
    sqlite # need it for org roam
    alacritty
    selectdefaultapplication # so yo udon't mess with the xdg wahtever thing
    # tmux
  ];

  cmdExtras = [
    helix
    wl-clipboard
    glances
    # neofetch # unmaintained
    fastfetch
    sptlrx
    bat
    zellij
    # python311Packages.habitipy
    translate-shell
    gitui # rust thing, seems beetter than lazygit
    lagrange
  ];

  cTools = [
    cmake
    gcc
    glslang
    gnumake
    # rtags

  ];

  python = [
    python3Packages.python-lsp-server
    (python3.withPackages (
      pyPkgs: with pyPkgs; [
        ipython
        noise
        pillow
        matplotlib
        numpy
        adblock
        requests
        regex
        pandas
        # (buildPythonPackage rec {
        #   pname = "perlin_noise";
        #   version = "1.12";
        #   src = fetchPypi {
        #     inherit pname version;
        #     sha256 = "sha256-AexC2fK8M4rlLtuwabN1+4P+xReE4XR5NmztH3BjlXw=";
        #   };
        #   doCheck = false;
        #   propagatedBuildInputs = [
        #     # Specify dependencies
        #     # pkgs.python3Packages.numpy
        #   ];
        # })
      ]
    ))
  ];

  rust = [

    # clippy
    # cargo
    # rustc
    # rustup
    # racer

    # rust-analyzer

    # rustfmt

    rustup
  ];
  haskellPkgs = [
    ghc
    hlint
    cabal-install
    haskellPackages.hoogle
    haskell-language-server
  ];

  shell = [ shellcheck ];

  json = [ jq ];

  ruby = [
    # ruby
  ];
  nix = [ nixfmt ];

  purescript = [
    purescript
    spago
    esbuild
    #   nodejs

  ];

  latex = [
    # deprecated
    # texlive.combined.scheme-full

    texliveFull
    # (texliveSmall.__overrideTeXConfig { withDocs = true; })
    lua53Packages.digestif
    python3Packages.pyment
    texlab # lsp
  ];

  work = [
    # intellij-idea
    jdt-language-server
    jetbrains.idea
    pycharm
    typst
    openjdk
    zoom-us
    texliveMedium
    texlab
    openfortivpn
    libreoffice
  ];

  applications = [
    # whatsapp-for-linux  # this sucks
    spotify
    # discord # discord screenshare doesn't work
    vesktop
    # minecraft # broken
    # prismlauncher # minecraft
    zoom-us
    anki
    thunderbird
    #             (lutris.override {
    # extraPkgs = pkgs: [
    #     wineWowPackages.staging
    #     winetricks
    #     wineWowPackages.waylandFull
    # ];
    # }) # use flatpak apparently is better
  ];
  minimalApps = [
    zathura
    # nyxt
    qutebrowser
    feh
    lagrange

  ];
  hyprland = [
    wofi
    anyrun # wofi unmaintained
    kitty
    pipewire
    dunst
    bluetuith
    wl-clipboard

    # eww
    libnotify

  ];

  x1 = {
    development = [
      pyright
      clang-tools
      lua-language-server
      nixd
      nixfmt
      (python3.withPackages (ps: [ ps.pynvim ]))
    ];

    languages = [
      (agda.withPackages [
        agdaPackages.standard-library
      ])
      stack
      swi-prolog
      tinymist
      typst
    ];

    applications = [
      affine
      microsoft-edge
      obsidian
      vscode
    ];

    media = [
      imagemagick
      (mpv.override {
        scripts = [ mpvScripts.youtube-upnext ];
      })
      zstd
    ];

    desktop = [
      displaylink
      whitesur-cursors
      whitesur-icon-theme
      whitesur-gtk-theme
      gnomeExtensions.dock-from-dash
      gnomeExtensions.blur-my-shell
      gnomeExtensions.just-perfection
      gnomeExtensions.logo-menu
      gnomeExtensions.top-bar-organizer
      gnome-pomodoro
      yazi
    ];

    utilities = [
      github-copilot-cli
      harper
      zoxide
    ];
  };
}
