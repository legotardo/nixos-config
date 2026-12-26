{lib, ...}: {
  services.xserver.xkb = {
    layout = lib.mkForce "us";
    variant = lib.mkForce "mac";
  };
  console.keyMap = lib.mkForce "us";

  home-manager.users.luiz = {
    lib,
    pkgs,
    ...
  }: {
    home.activation.plasmaKeyboard = lib.hm.dag.entryAfter ["writeBoundary"] ''
      kwrite=${pkgs.kdePackages.kconfig}/bin/kwriteconfig6
      run $kwrite --file kxkbrc --group Layout --key Use --type bool true
      run $kwrite --file kxkbrc --group Layout --key LayoutList us
      run $kwrite --file kxkbrc --group Layout --key VariantList mac
    '';
  };

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = ["*"];
      settings = {
        main.leftmeta = "layer(cmd)";
        "cmd:C" = {
          c = "C-insert";
          v = "S-insert";
          x = "S-delete";
          left = "home";
          right = "end";
          up = "C-home";
          down = "C-end";
          space = "A-space";
          q = "A-f4";
          tab = "swapm(switcher, A-tab)";
        };
        "switcher:A" = {
          tab = "A-tab";
          right = "A-tab";
          left = "A-S-tab";
        };
      };
    };
  };

  environment.etc."libinput/local-overrides.quirks".text = ''
    [keyd]
    MatchUdevType=keyboard
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';
}
