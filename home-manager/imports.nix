{ ... }:

{
  # Configs ~/.config/
  xdg.configFile = {
    # Fish
    "fish/conf.d/config.fish".source = ./configs/fish/config.fish;

    # Niri
    "niri/".source = ./configs/niri;

    # Rofi
    "rofi/".source = ./configs/rofi;

    # Swaync
    "swaync/".source = ./configs/swaync;

    # Waybar
    "waybar/".source = ./configs/waybar;

    # Yazi
    "yazi/".source = ./configs/yazi;

    # Zellij
    "zellij/".source = ./configs/zellij;

    # Lazygit
    "lazygit/".source = ./configs/lazygit;

    # Mpv
    "mpv/".source = ./configs/mpv;

    # Bat
    "bat/".source = ./configs/bat;

    # Imv
    "imv/".source = ./configs/imv;

    # Hyprtoolkit
    "hypr/".source = ./configs/hyprtoolkit;

    # OBS
    "obs-studio/themes/".source = ./configs/obs;

    # Zathura
    "zathura/".source = ./configs/zathura;

    # Fastfetch
    "fastfetch/".source = ./configs/fastfetch;

    # Kitty
    "kitty/".source = ./configs/kitty;
  };
}
