{ pkgs, ... }:

let
  mySddmTheme = pkgs.sddm-astronaut.override {
    embeddedTheme = "japanese_aesthetic";
  };
in
{
  environment.systemPackages = with pkgs; [
    mySddmTheme
  ];

  services.displayManager.sddm = {
    enable = true;
    enableHidpi = true;

    extraPackages = with pkgs; [
      kdePackages.qtmultimedia
      kdePackages.qtsvg
      kdePackages.qtvirtualkeyboard
      mySddmTheme
    ];

    package = pkgs.kdePackages.sddm;
    settings.Theme.CursorTheme = "Bibata-Modern-Classic";
    theme = "${mySddmTheme}/share/sddm/themes/sddm-astronaut-theme";
    wayland.enable = true;
  };
}

