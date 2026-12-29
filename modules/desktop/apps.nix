{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    #aseprite
    arduino-cli
    arduino-ide
    audacity
    #betaflight-configurator
    blender
    cura-appimage
    digital
    freecad
    gimp-with-plugins
    kicad
    librecad
    libreoffice
    mission-planner
    monero-gui
    #musescore
    pdfstudio2024
    reaper
    simulide
    vscodium
  ];

  programs = {
    firefox.enable = true;

    kdeconnect = {
      enable = true;
    };

    obs-studio.enable = true;

    wireshark = {
      dumpcap.enable = true;
      enable = true;
      usbmon.enable = true;
    };
  };
}

