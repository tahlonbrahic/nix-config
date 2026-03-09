{
  config,
  pkgs,
  ...
}:
{
  # mqtt for home-assistant
  #services.mosquitto = {
  #  enable = true;
  #
  #  # unsafe but for testing
  #  listeners = [
  #    {
  #      acl = ["pattern readwrite #"];
  #      omitPasswordAuth = true;
  #      settings.allow_anonymous = true;
  #    }
  #  ];
  #};
  services.openssh.enable = true;
  services.hardware.openrgb = {
    enable = true;
    motherboard = "amd";
    package = pkgs.openrgb-with-all-plugins;
  };

  services.logind = {
    powerKey = "ignore";
    rebootKey = "ignore";
    hibernateKey = "ignore";
  };

  #services.matter-server.enable = true;

  virtualisation.spiceUSBRedirection.enable = true;

  programs.adb.enable = true;
  virtualisation.waydroid.enable = true;

  services.syncthing = {
    enable = false;
    user = "syncthing";
    group = "users";
    dataDir = "/var/lib/syncthing";
    configDir = "/var/lib/syncthing/config";
    databaseDir = "/var/lib/syncthing/database";
    settings = {
      devices = {
        "idiopathic" = {
          id = "G46LA7T-3U2T5Q5-MMVWKDJ-AT6V63E-52WRPLT-F5X667N-YGPOVEQ-AMUF4AR";
          autoAcceptFolders = true;
        };
      };
      folders = {
      };
      options = {
        # urAccepted = false;
      };
    };
  };

  # services.zwave-js = {
  #   enable = true;
  #   serialPort = "/dev/ttyACM0";
  #   secretsConfigFile = "/var/lib/zwave/secrets";
  # };

  services.mullvad-vpn.enable = true;
  #services.monero = {
  #  enable = true;
  #  mining = {
  #    enable = false;
  #    threads = 2;
  #    address = "459Lsr3ah4LLnQzxZG3tHo4pTnnzGsMw1B83bB314MC1FtNG61722kREoXu2WCtauGcQTGA8Cnb2LdAsvGtvo77y9cu7Esc";
  #  };
  #  prune = true;
  #};

  environment.systemPackages = with pkgs; [
    localsend
    gajim
    bisq2
    moonlight-qt
    drawio
    quickemu
    satisfactorymodmanager
    cura-appimage
    arduino
    openscad
    blender
    librecad
    chromium
    monero-gui
    freetube
    xmrig
    nextcloud-client
    tor-browser
    wineWowPackages.stable
    wineWowPackages.waylandFull
    winetricks
    protontricks
    vesktop
    scrcpy
    (lutris.override {
      extraLibraries = pkgs: [
        libproxy
        glib-networking
      ];
    })
  ];

  services.pcscd.enable = true;
  users.users.tahlon.extraGroups = [ "dialout" ];
}
