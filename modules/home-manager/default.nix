{ inputs, pkgs, ... }:

{
  imports = [
    inputs.luciole.homeModules.default 
    ./hyprland/hyprland.nix
  ];

  editorconfig.enable = true;

  nix.assumeXdg = true;

  programs = {
    kitty = {
      enable = true;
      settings = {};
    };

    luciole = {
      enable = true;
      settings = {};
    };

    zellij = {
      enable = true;
    };
  };

  # idk if this is even needed
  # https://docs.noctalia.dev/luciole/file-picker/
  # xdg.portal = {
  #   enable = true;
  #   extraPortals = [
  #     inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
  #     pkgs.xdg-desktop-portal-gtk
  #   ];
  #   config.common = {
  #     default = [ "gtk" ];
  #     "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
  #   };
  # };
}
