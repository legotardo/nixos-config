{
  config,
  pkgs,
  dotfiles,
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
    };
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
