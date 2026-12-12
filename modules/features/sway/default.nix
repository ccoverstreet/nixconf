{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.sway = moduleWithSystem (
    {
      pkgs,
      self',
      ...
    }:
    { config, ... }: {
      config = {
        programs.sway = {
          enable = true;
          #package = self'.packages.sway;
          extraPackages = with pkgs; [
            rofi
            foot
            killall
            waybar
            brightnessctl
            swaylock
            swayidle
            libnotify
            mako
            kdePackages.dolphin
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

        services.xserver.enable = true;
        security.polkit.enable = true;

        services.displayManager.sddm = {
          enable = true;
          wayland.enable = true;
        };
      };

    }
  );
}
