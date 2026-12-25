{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.waybar = moduleWithSystem (
    {
      pkgs,
      self',
      ...
    }:
    { config, ... }: {
      config = {
        programs.waybar = {
          enable = true;
        };

        environment.systemPackages = [
          pkgs.wttrbar
        ];

        environment.etc."xdg/waybar/config.jsonc".source = ./config.jsonc;
        environment.etc."xdg/waybar/style.css".source = ./style.css;
      };
    }
  );
}
