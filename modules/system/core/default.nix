{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.core =
    {
      pkgs,
      lib,
      ...
    }:
    let
      modules = with self.nixosModules; [
        bootloader
        nix
        user
        fonts
        tmuxselector
      ];
    in
    {
      imports = modules;

      system.stateVersion = "26.11";

      hardware.graphics.enable = true;

      environment.systemPackages = with pkgs; [
        neovim
        tmux
        git
        wdisplays
        uv
        fzf
        btop
      ];
    };
}
