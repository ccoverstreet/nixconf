{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.research = moduleWithSystem (
    {
      inputs',
      ...
    }:
    { config, ... }: {
      config = {
        environment.systemPackages = [
          inputs'.dioptas.packages.default
          inputs'.pdfgui.packages.default
          inputs'.gsasII.packages.default
          inputs'.rcis.packages.default
          inputs'.shannon-radii.packages.default
        ];
      };
    }
  );
}
