{
  lib,
  pkgs,
  ...
}: {
  xdg.dataFile."kwin/scripts/macgestures/metadata.json".text = builtins.toJSON {
    KPackageStructure = "KWin/Script";
    KPlugin = {
      Id = "macgestures";
      Name = "Mac Gestures";
      License = "MIT";
    };
    X-Plasma-API = "declarativescript";
  };

  xdg.dataFile."kwin/scripts/macgestures/contents/ui/main.qml".text = ''
    import QtQuick
    import org.kde.kwin

    Item {
        DBusCall {
            id: overview
            service: "org.kde.kglobalaccel"
            path: "/component/kwin"
            dbusInterface: "org.kde.kglobalaccel.Component"
            method: "invokeShortcut"
            arguments: ["Overview"]
        }

        DBusCall {
            id: appWindows
            service: "org.kde.kglobalaccel"
            path: "/component/kwin"
            dbusInterface: "org.kde.kglobalaccel.Component"
            method: "invokeShortcut"
            arguments: ["ExposeClass"]
        }

        SwipeGestureHandler {
            direction: SwipeGestureHandler.Direction.Up
            fingerCount: 3
            onActivated: overview.call()
        }

        SwipeGestureHandler {
            direction: SwipeGestureHandler.Direction.Down
            fingerCount: 3
            onActivated: appWindows.call()
        }
    }
  '';

  home.activation.plasmaGestures = lib.hm.dag.entryAfter ["writeBoundary"] ''
    kwrite=${pkgs.kdePackages.kconfig}/bin/kwriteconfig6
    run $kwrite --file kwinrc --group Plugins --key macgesturesEnabled true
    run $kwrite --file kwinrc --group Desktops --key Number 4
    run $kwrite --file kwinrc --group Desktops --key Rows 1
  '';
}
