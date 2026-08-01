{
  lib,
  pkgs,
  ...
}:
{
  home-manager = {
    backupFileExtension = lib.mkForce "temp";
    users = {
      "tahlon" = {
        home.packages = with pkgs; [
          prismlauncher
          limo
          blueman
          proton-pass
          protonmail-desktop
          proton-authenticator
          freecad-wayland
          tor-browser
          kicad
        ];
        frostbite = {
          display.hyprland.enable = false;
          browser = {
            librewolf.enable = true;
          };
          programs = {
            git = {
              enable = true;
              userName = "Tahlon Brahic";
              userEmail = "tahlonbrahic@proton.me";
            };
            gpg.enable = false;
            obs-studio.enable = true;
          };
          security.keepassxc.enable = true;
        };
      };
    };
  };
}
