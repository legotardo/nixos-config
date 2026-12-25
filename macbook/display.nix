{pkgs, ...}: {
  environment.etc."xdg/autostart/macbook-scale.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=MacBook display scale
    Exec=${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor output.eDP-1.scale.1.75
    OnlyShowIn=KDE;
    NoDisplay=true
  '';
}
