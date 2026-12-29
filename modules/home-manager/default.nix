{ ... }:

{
  imports = [
    ./hyprland/hyprland.nix
  ];

  editorconfig.enable = true;

  nix.assumeXdg = true;

  programs = {
    kitty = {
      enable = true;
      settings = {};
    };

    zellij = {
      enable = true;
    };
  };
}
