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

        environment.etc."xdg/waybar/config.jsonc".source = ./config.jsonc;
      };
    }
  );
}
