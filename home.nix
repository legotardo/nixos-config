{
  config,
  pkgs,
  dotfiles,
  lib,
  ...
}: {
  home.username = "luiz";
  home.homeDirectory = "/home/luiz";
  home.stateVersion = "26.11";

  imports = [
    ./theme.nix
    ./shortcuts.nix
  ];

  programs.bash = {
    enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Luiz E.";
      user.email = "legotardo01@gmail.com";
    };
    ignores = [".direnv/"];
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/id_ed25519";
        addKeysToAgent = "yes";
      };
      "debian" = {
        hostname = "192.168.100.100";
        user = "dogs";
      };
    };
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv = {
      enable = true;
    };
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    dotDir = config.home.homeDirectory;

    plugins = [
      {
        name = "nix-shell";
        src = pkgs.zsh-nix-shell;
        file = "share/zsh/plugins/zsh-nix-shell/nix-shell.plugin.zsh";
      }
    ];

    oh-my-zsh = {
      enable = true;
      plugins = ["git"];
    };

    shellAliases = {
      work = "ssh luiz@debian";
      work-tunnel = "ssh -N -D 1080 debian";
      projects = "cd ~/Documents/Projects";
      dotfiles = "cd ~/Documents/Projects/dotfiles";
      nixos = "cd ~/Documents/Projects/nixos";
    };

    initContent = lib.mkMerge [
      (lib.mkBefore ''
        if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
          source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')
      (lib.mkAfter ''
        export PATH="$HOME/.local/bin:$PATH"
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
        [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
      '')
    ];
  };

  programs.ghostty = {
    enable = true;
    settings = {
      background-opacity = 0.6;
      background-blur = 20;
      unfocused-split-opacity = 0.6;
    };
  };

  home.packages = with pkgs;
    [
      vscode
      neovim
      git
      lazygit
      wl-clipboard
      unzip
      nil
      lua-language-server
      stylua
      alejandra
      gcc
      tree-sitter
      ripgrep
      obsidian
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch64 [
      pkgs.vesktop
    ];

  services.flatpak = {
    enable = true;
    packages = lib.optionals pkgs.stdenv.hostPlatform.isx86_64 [
      {
        appId = "com.spotify.Client";
        origin = "flathub";
      }
      {
        appId = "com.discordapp.Discord";
        origin = "flathub";
      }
    ];
    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };
  };

  xdg.configFile = {
    "nvim".source = "${dotfiles}/nvim/.config/nvim";
    # "nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Documents/Projects/dotfiles/nvim/.config/nvim";
  };

  home.file = {
    ".p10k.zsh".source = "${dotfiles}/zsh/.p10k.zsh";
  };

  xdg.desktopEntries = lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 {
    spotify = {
      name = "Spotify";
      exec = "${lib.getExe (pkgs.chromium.override {enableWideVine = true;})} --app=https://open.spotify.com";
      icon = "multimedia-audio-player";
      categories = ["Audio" "Music" "Player"];
    };
  };
}
