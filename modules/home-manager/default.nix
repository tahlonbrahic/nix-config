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
      settings = {
        remember_window_size = "no";
      };
    };

    luciole = {
      enable = true;
      settings = {};
    };

    zellij = {
      enable = true;
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
    };
  };
}
