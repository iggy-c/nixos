{
  pkgs,
  inputs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # todo: organize
    wget
    caligula
    dysk
    pulseaudio
    pavucontrol
    mako
    rofi
    tree
    fzf
    eza
    lshw
    yq
    jq
    fastfetch
    screen
    speedtest-rs
    ncdu
    zip
    unzip
    unrar
    imagemagick
    rename # the perl one
    bat
    socat
    tio
    net-tools
    ripgrep
    lsof
    bluetui
    vlc
    ffmpeg
    # copyparty
    # ^ failed
    cloudflared
    zathura
    kitty
    nemo-with-extensions
    kdePackages.ark
    qalculate-gtk
    waybar
    hyprmon
    hyprpolkitagent
    yt-dlp
    qbittorrent
    grim
    slurp
    wl-clipboard
    lm_sensors
    cage
    glow
    inputs.sidra.packages.${pkgs.stdenv.hostPlatform.system}.default
    tesseract
    mpv
    bitwarden-cli
    cheese
    carbon-now-cli
    gnome-disk-utility
    pinta
  ];
}
