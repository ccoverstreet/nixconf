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
    }: {
      environment.systemPackages = with pkgs; [
        kdePackages.dragon
        kdePackages.gwenview
        mpv
      ];
    };

}
