{
  lib,
  pkgs,
  ...
}: let
  icons = pkgs.reversal-icon-theme.override {colorVariants = ["purple"];};
  cursor = "capitaine-cursors";

  mkTheme = {
    id,
    name,
    base,
    colorScheme,
    iconTheme,
  }: let
    metadata = pkgs.writeText "metadata.json" (builtins.toJSON {
      KPackageStructure = "Plasma/LookAndFeel";
      KPlugin = {
        Id = id;
        Name = name;
        License = "GPLv2+";
      };
      X-Plasma-APIVersion = "2";
    });

    defaults =
      pkgs.writeText "defaults" ''
        [kdeglobals][KDE]
        widgetStyle=Breeze
       
        [kdeglobals][General]
        ColorScheme=${colorScheme}
       
        [kdeglobals][Icons]
        Theme=${iconTheme}
       
        [plasmarc][Theme]
        name=default
       
        [Wallpaper]
        Image=Next
       
        [kcminputrc][Mouse]
        cursorTheme=${cursor}
       
        [kwinrc][org.kde.kdecoration2]
        library=org.kde.breeze
        theme=Breeze
       
        [ksplashrc][KSplash]
        Theme=org.kde.breeze.desktop
      '';
  in
    pkgs.runCommand id {} ''
      theme=$out/share/plasma/look-and-feel/${id}
      mkdir -p $out/share/plasma/look-and-feel
      cp -rL ${pkgs.kdePackages.plasma-workspace}/share/plasma/look-and-feel/${base} $theme
      chmod -R u+w $theme
      cp ${metadata} $theme/metadata.json
      cp ${defaults} $theme/contents/defaults
    '';

  light = {
    id = "luiz.breeze.light";
    name = "Breeze Purple";
    base = "org.kde.breeze.desktop";
    colorScheme = "BreezeLight";
    iconTheme = "Reversal-purple";
  };

  dark = {
    id = "luiz.breeze.dark";
    name = "Breeze Purple Dark";
    base = "org.kde.breezedark.desktop";
    colorScheme = "BreezeDark";
    iconTheme = "Reversal-purple-dark";
  };
in {
  home.packages = [
    icons
    pkgs.capitaine-cursors
    (mkTheme light)
    (mkTheme dark)
  ];

  home.activation.plasmaThemes = lib.hm.dag.entryAfter ["writeBoundary"] ''
    kwrite=${pkgs.kdePackages.kconfig}/bin/kwriteconfig6
    run $kwrite --file kdeglobals --group KDE --key DefaultLightLookAndFeel ${light.id}
    run $kwrite --file kdeglobals --group KDE --key DefaultDarkLookAndFeel ${dark.id}
    run $kwrite --file kcminputrc --group Mouse --key cursorSize 24
  '';
}
