{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake.nixosModules.sway = moduleWithSystem (
    {
      pkgs,
      inputs',
      ...
    }:
    { ... }:
    let
      kanshicfg = pkgs.writeText "config" ''
        include ~/.config/kanshi/config.d/*

        profile default {
          output "*" position 0,0
        }
      '';
      kanshicommitcfg = pkgs.writeText "default" ''
        profile default1 {
          output "*" position 0,0
        }
      '';
    in
    {
      imports = [
        self.nixosModules.nautilus
      ];

      programs.sway = {
        enable = true;
        #package = self'.packages.sway;
        extraPackages = with pkgs; [
          rofi
          slurp
          foot
          killall
          waybar
          brightnessctl
          swaylock
          swayidle
          libnotify
          mako
          kdePackages.dolphin
          kanshi
          inputs'.kanshicommit.packages.default
          inputs'.jarmuz-utils.packages.sway-screenshot
        ];
      };

      environment.etc."sway/config".source = ./config;
      environment.etc."mako/config".text = ''
        background-color=#333333ff
        border-color=#ccccccff
        max-history=20

        [mode=do-not-disturb]
        invisible=1
      '';

      systemd.user.tmpfiles.rules = [
        "d %h/.config/kanshi 0755 - - -"
        "d %h/.config/kanshi/config.d 0755 - - -"
        "C+ %h/.config/kanshi/config 0644 - - - ${kanshicfg}"
        "C+ %h/.config/kanshi/config.d/default.conf 0644 - - - ${kanshicommitcfg}"
      ];

      #environment.etc.kanshi

      services.xserver.enable = true;
      security.polkit.enable = true;

      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
      };

      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      xdg.portal = {
        enable = true;
        wlr = {
          enable = true;
          settings.screencast = {
            chooser_type = "simple";
            chooser_cmd = "${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or";
          };

          #settings.screencast = {
          #  chooser_type = "none";
          #  output_name = "eDP-1";
          #};
        };

        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      };

      xdg.portal.config.sway = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
      };
    }

  );
}
