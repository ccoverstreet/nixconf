{
  self,
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.fonts = moduleWithSystem (
    { inputs', pkgs, ... }:
    let
    in
    {
      config = {
        fonts.packages = [
          pkgs.font-awesome
          pkgs.nerd-fonts.noto
        ];
      };
    }
  );
}
