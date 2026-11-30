{
  pkgs,
  inputs,
  ...
}: let
  hypr = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
in {
  programs = {
    hyprland = {
      enable = true;
      xwayland.enable = true;
      # must match the hyprland gloview is built against (plugin ABI)
      package = hypr.hyprland;
      portalPackage = hypr.xdg-desktop-portal-hyprland;
    };

    obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = ["kitty.desktop"];
  };

  services = {
    interception-tools = {
      enable = true;
      plugins = [pkgs.interception-tools-plugins.caps2esc];
      udevmonConfig = ''
        - JOB: "intercept -g $DEVNODE | caps2esc | uinput -d $DEVNODE"
          DEVICE:
            EVENTS:
              EV_KEY: [KEY_CAPSLOCK, KEY_ESC]
      '';
    };
  };
}
