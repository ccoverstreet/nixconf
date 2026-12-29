{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.media =
    {
      pkgs,
      lib,
      ...
    }:
    {
      environment.systemPackages = with pkgs; [
        kdePackages.gwenview
        haruna
        mpv
      ];
    };

}
