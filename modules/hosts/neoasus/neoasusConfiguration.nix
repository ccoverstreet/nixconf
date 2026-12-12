{ ... }: {
  flake.nixosModules.neoasusConfiguration = { pkgs, ... }: {
    networking = {
      hostName = "neoasus";
    };

    imports = [ ./_hardware-configuration.nix ];

    networking.firewall = {
      allowedTCPPorts = [ 8080 ];
    };

    environment.systemPackages = [
      pkgs.wine
    ];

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

    services.openssh = {
      enable = true;
      openFirewall = true;
      ports = [ 41269 ];
      settings = {
        PermitRootLogin = "no";
        X11Forwarding = true;
      };
    };
  };
}
