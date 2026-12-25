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

  programs.bash = {
    enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Luiz E.";
      user.email = "legotardo01@gmail.com";
    };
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

  home.packages = with pkgs; [
    vscode
    ghostty
    neovim
    git
    lazygit
    xclip
    wakatime-cli
    unzip
    nil
    lua-language-server
    stylua
    alejandra
    # vscode-langservers-extracted
    # tailwindcss-language-server
  ];

  xdg.configFile = {
    "nvim".source = "${dotfiles}/nvim/.config/nvim";
  };

  home.file = {
    ".zshrc".source = "${dotfiles}/zsh/.zshrc";
  };
}
