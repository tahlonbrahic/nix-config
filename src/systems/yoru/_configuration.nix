{
  inputs,
  outPath,
  pkgs,
  lib,
  ...
}:
{
  config = {
    environment.systemPackages = with pkgs; [
      runelite
      bolt-launcher
    ];

    programs = {
      fish.enable = true;
      steam.enable = true;
    };

    services = {
      resolved.extraConfig = ''
        [Resolve]
        DNS=10.0.1.1
        Domains=~family
      '';

      inputplumber.enable = true;
    };

    networking.nameservers = lib.mkForce [ "10.0.1.1" ];
    environment.pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];

    networking.wireless.enable = true;

    frostbite = {
      support.laptop = {
        enable = true;
        enableHyprlandSupport = true;
      };
      security = {
        secrets.defaultSopsFile = outPath + "/src/secrets/secrets.yaml";
        useCase = "laptop";
        yubikey.enable = true;
      };

      users.users = {
        tahlon = {
          isAdministrator = lib.mkForce true;
        };
      };
    };
  };
}
