{
  lib,
  pkgs,
  ...
}: {
  home.activation.plasmaShortcuts = lib.hm.dag.entryAfter ["writeBoundary"] ''
    kwrite=${pkgs.kdePackages.kconfig}/bin/kwriteconfig6
    run $kwrite --file kwinrc --group Plugins --key minimizeallEnabled true
    run $kwrite --file kglobalshortcutsrc --group services --group com.mitchellh.ghostty.desktop --key _launch "Alt+T"
    run $kwrite --file kglobalshortcutsrc --group kwin --key MinimizeAll "Alt+X,Meta+Shift+D,Minimize all windows"
  '';
}
