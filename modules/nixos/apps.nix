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
    chromium
    kitty
    pavucontrol
  ];

  services = {
    flatpak.enable = true;
    gvfs.enable = true;
    libinput.enable = true;
    tumbler.enable = true;
    upower.enable = true;
  };

  programs = {
    bat.enable = true;
    fish.enable = true;
    firefox.enable = true;
    fuse.enable = true;
    dconf.enable = true;
    ghidra.enable = true;
    hamster.enable = true;
    mtr.enable = true;
    nh.enable = true;
    #nixbit.enable = true;
    pay-respects.enable = true;
    schroot.enable = true;
    screen.enable = true;
    traceroute.enable = true;
    kdeconnect = {
      enable = true;
    };

    gpu-screen-recorder.enable = true;

    obs-studio.enable = true;

    wireshark = {
      dumpcap.enable = true;
      enable = true;
      usbmon.enable = true;
    };
  };
}

