{
  pkgs,
  lib,
  config,
  ...
}:
{
  # GTK theme
  gtk = {
    enable = true;
    gtk4.theme = config.gtk.theme;
    theme = {
      name = "catppuccin-macchiato-lavender-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "lavender" ];
        variant = "macchiato";
      };
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = lib.mkForce (
        pkgs.catppuccin-papirus-folders.override {
          flavor = "macchiato";
          accent = "lavender";
        }
      );
    };
  };

  # Qt theme
  qt = {
    enable = true;
    platformTheme.name = "kde";
    style = {
      name = "Darkly";
      package = pkgs.darkly;
    };
    kde.settings.kdeglobals = {
      General = {
        ColorScheme = "CatppuccinMacchiatoLavender";
        XftHintStyle = "hintslight";
        XftSubPixel = "rgb";
        fixed = "FiraCode Nerd Font Mono,12,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";
        font = "FiraCode Nerd Font Mono,12,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";
        menuFont = "FiraCode Nerd Font Mono,12,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";
        smallestReadableFont = "FiraCode Nerd Font,12,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";
        toolBarFont = "FiraCode Nerd Font Mono,12,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";
      };
      Icons.Theme = "Papirus-Dark";
      UiSettings = {
        ColorScheme = "CatppuccinMacchiatoLavender";
      };
      KDE = {
        frameContrast = 0.2;
        widgetStyle = "Darkly";
      };
      WM = {
        activeFont = "FiraCode Nerd Font Mono,12,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,,0,0";
      };
    };
  };

  # Import Catppuccin KDE theme
  xdg.dataFile."color-schemes/CatppuccinMacchiatoLavender.colors".source = "${
    pkgs.callPackage ./custom-pkgs/catppuccin-kde.nix { }
  }/scheme/CatppuccinMacchiatoLavender.colors";
}
