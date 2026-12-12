{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.tmuxselector = moduleWithSystem (
    {
      pkgs,
      self',
      inputs',
      ...
    }:
    { config, ... }: {
      config = {
        environment.systemPackages = [
          inputs'.tmuxselector.packages.default
        ];
      };

    }
  );
}
