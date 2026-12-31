{ inputs, pkgs, ... }:

{
  imports = [
    inputs.luciole.homeModules.default 
    ./hyprland/hyprland.nix
  ];

  editorconfig.enable = true;

  nix.assumeXdg = true;

  programs = {
    eza = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
    };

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

    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 7d --keep 5";
      flake = "/etc/nixos";
    };

    starship = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;

      settings = {
        add_newline = false;
        nix_shell = {
          symbol = "❄️ ";
          format = "via [$symbol$state( \($name\))]($style) ";
        };
        git_branch = {
          symbol = "🌱 ";
        };
      };
    };

    zellij = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
      attachExistingSession = true;
      exitShellOnExit = true;
    };

    zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableFishIntegration = true;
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
