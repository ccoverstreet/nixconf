{
  self,
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.user = moduleWithSystem (
    { inputs', ... }:
    let
    in
    {
      config = {
         
      };
    }
  );
}
