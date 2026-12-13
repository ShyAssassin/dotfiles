{config, lib, pkgs, inputs, ...}: let
  hyprland = inputs.hyprland.packages.${pkgs.system}.hyprland;
  devnotify = inputs.devnotify.packages.${pkgs.system}.devnotify;
  xdg-desktop-portal-hyprland = inputs.hyprland.packages.${pkgs.system}.xdg-desktop-portal-hyprland;
in {
  imports = [
    inputs.hyprland.nixosModules.default
  ];

  i18n.inputMethod = {
    ibus.waylandFrontend = true;
    enable = true; type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [
      mozc
    ];
  };

  programs.hyprland = {
    enable = true;
    package = hyprland;
    xwayland.enable = true;
    # portalPackage = xdg-desktop-portal-hyprland;
  };

  fonts.packages = with pkgs; [
    noto-fonts
    font-awesome
    noto-fonts-cjk-serif
    nerd-fonts.jetbrains-mono
  ];

  # Secrets and keys management
  programs.seahorse.enable = true; # cringe
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;
  security.pam.services.gdm.enableGnomeKeyring = true;
  security.pam.services.sddm.enableGnomeKeyring = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  # needed for nautilus stuff
  services.gvfs.enable = true;
  programs.dconf.enable = true;
  services.gnome.sushi.enable = true;

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "alacritty";
  };

  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [
        "alacritty.desktop"
      ];
    };
  };

  environment.systemPackages = with pkgs.unstable; [
    quickshell
    wl-clipboard vicinae
    waybar dunst alacritty nautilus
    grim slurp devnotify ffmpegthumbnailer
    killall xrandr libnotify playerctl pwvucontrol
    hyprpaper hypridle hyprlock hyprpicker hyprpolkitagent
    kdePackages.breeze kdePackages.breeze-icons kdePackages.qt6ct
    gnome-themes-extra tokyonight-gtk-theme adwaita-icon-theme phinger-cursors
  ];
}
