{ config, inputs, lib, pkgs, ... }:

# I don't think I like the complexity of this...
{
  home.activation.seedNoctaliaDisplayManager = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    target="${config.xdg.configHome}/hypr/display-manager.lua"
    if [ ! -e "$target" ]; then
      sig="''${HYPRLAND_INSTANCE_SIGNATURE:-}"
      if [ -z "$sig" ] && [ -d "/run/user/$(id -u)/hypr" ]; then
        sig=$(ls -1 "/run/user/$(id -u)/hypr" 2>/dev/null | head -n 1)
      fi
      if [ -n "$sig" ]; then
        connectors=$(HYPRLAND_INSTANCE_SIGNATURE="$sig" ${pkgs.hyprland}/bin/hyprctl monitors all -j | ${pkgs.jq}/bin/jq -r '.[].name' | xargs)
        if [ -n "$connectors" ]; then
          run mkdir -p "$(dirname "$target")"
          if HYPRLAND_INSTANCE_SIGNATURE="$sig" run ${pkgs.python3}/bin/python3 \
            "${inputs.noctalia-community-plugins}/display-manager/display_manager.py" \
            hypr-template $connectors > "$target"; then
            HYPRLAND_INSTANCE_SIGNATURE="$sig" run ${pkgs.hyprland}/bin/hyprctl reload >/dev/null 2>&1 || true
          else
            rm -f "$target"
          fi
        fi
      fi
    fi
  '';
}

