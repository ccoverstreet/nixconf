{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.thunderbird = moduleWithSystem (
    {
      pkgs,
      self',
      inputs',
      ...
    }:
    { config, ... }: {
      config = {
        programs.thunderbird = {
          enable = true;
        };
      };
    }
  );
}
