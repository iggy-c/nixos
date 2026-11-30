{
  config,
  inputs,
  pkgs,
  lib,
  ...
}: let
  cursor-name = "Bibata-Modern-Ice";
  cursor-pkg = pkgs.bibata-cursors;
  icon-name = "Papirus-Dark";
  icon-pkg = pkgs.papirus-icon-theme;
in {
  home.pointerCursor = {
    enable = true;
    hyprcursor.enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = cursor-pkg;
    name = cursor-name;
    size = lib.mkDefault 24;
  };

  gtk = {
    enable = true;

    cursorTheme = {
      name = cursor-name;
      package = cursor-pkg;
    };

    iconTheme = {
      name = icon-name;
      package = icon-pkg;
    };

    gtk3.extraConfig = {
      "gtk-cursor-theme-name" = cursor-name;
      "gtk-icon-theme-name" = icon-name;
    };

    gtk4.extraConfig = {
      "gtk-cursor-theme-name" = cursor-name;
      "gtk-icon-theme-name" = icon-name;
    };
  };

  # read by xdg-desktop-portal-gtk -> org.freedesktop.appearance color-scheme (Firefox, GTK apps)
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-light";

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.variables = ["--all"]; # fixes theme in dbus activated apps?
    # let the system-level xdg.portal config (hyprland + gtk) handle portals;
    # otherwise HM sets NIX_XDG_DESKTOP_PORTAL_DIR to a dir with only hyprland.portal
    portalPackage = null;
    package = null; # use the NixOS-level (flake) hyprland so plugin ABI matches
    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua + builtins.readFile ./gloview.lua;
    plugins = [inputs.gloview.packages.${pkgs.stdenv.hostPlatform.system}.gloview];
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "";
          path = "${config.home.homeDirectory}/Pictures/Wallpapers/current-wallpaper.png";
        }
      ];
    };
  };
}
