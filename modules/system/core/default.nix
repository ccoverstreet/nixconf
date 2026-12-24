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
        nix-ld
      ];
    in
    {
      imports = modules;

      system.stateVersion = "26.11";

      hardware.graphics.enable = true;

      services.udisks2.enable = true;
      security.polkit.enable = true;
      #services.power-profiles-daemon.enable = true;

      environment.systemPackages = with pkgs; [
        gcc
        cargo
        pkg-config
        gnumake
        dbus
        neovim
        tmux
        git
        wdisplays
        uv
        fzf
        btop
        tree
      ];
    };
}
