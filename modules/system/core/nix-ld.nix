{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.nix-ld =
    {
      pkgs,
      lib,
      ...
    }: {
      programs.nix-ld = {
        enable = true;
        libraries = with pkgs; [
          stdenv.cc.cc.lib
          zlib
          libX11
          wayland
          libxcb
          libXext
          libXrender
          libXft
          libxkbcommon
          libGL
          libGLX
          glib
          glibc
          dbus
          fontconfig
          freetype
          tk
          tcl

          libxcb-cursor
          xcb-util-cursor

          libxcb-wm
          libxcb-image
          libxcb-keysyms
          libxcb-render-util

          libglvnd # libEGL, libGL
          libgbm # called mesa.drivers / mesa in older nixpkgs
          libdrm
        ];
      };
    };

}
