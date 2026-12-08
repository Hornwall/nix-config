{ pkgs }:
{
  #programs.hyperland = {
  #  enable = true;
  #  xwayland.enable = true;
  #};
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    package = pkgs.unstable.hyprland;
  };

  # Route portal requests to the Hyprland backend under Hyprland sessions.
  # Without a hyprland-specific (or common) portals.conf, xdg-desktop-portal
  # 1.20+ has no backend assigned for ScreenCast, so screen sharing in
  # Slack/Chromium finds no sources. gnome.nix only configures the `gnome`
  # desktop, which doesn't apply when XDG_CURRENT_DESKTOP=Hyprland.
  xdg.portal.config.hyprland = {
    default = [ "hyprland" "gtk" ];
    "org.freedesktop.impl.portal.ScreenCast" = [ "hyprland" ];
    "org.freedesktop.impl.portal.Screenshot" = [ "hyprland" ];
    "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
  };

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;

  security.pam.services.hyprlock = {};
  security.pam.services.swaylock = {};
  security.polkit.enable = true;
}
