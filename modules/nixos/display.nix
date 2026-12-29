{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    brightnessctl
    cliphist
    grim
    hyprpicker
    hyprshutdown
    hyprsunset
    pamixer
    playerctl
    slurp
    swappy
    wl-clipboard
  ];

  programs.hyprland.enable = true;

  services.displayManager.defaultSession = "hyprland";

  systemd.user.services.hyprpolkitagent = {
    after = [ "graphical-session.target" ];
    description = "Hyprpolkitagent - Polkit authentication agent";

    serviceConfig = {
      ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
      Type = "simple";
    };

    # Plasma has its own agent, so only start this one under Hyprland
    unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=Hyprland";

    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
  };

  xdg.portal = {
    config.hyprland = {
      default = [ "hyprland" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = "gtk";
      "org.freedesktop.impl.portal.OpenURI" = "gtk";
      "org.freedesktop.impl.portal.Print" = "gtk";
    };

    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    xdgOpenUsePortal = true;
  };
}
