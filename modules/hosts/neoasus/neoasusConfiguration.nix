{...}: {
	flake.nixosModules.neoasusConfiguration = {pkgs, ...}: {
		networking = {
			hostName = "neoasus";
		};
		imports = [./_hardware-configuration.nix];

		programs.nix-ld = {
			enable = true;
			libraries = with pkgs; [
    			stdenv.cc.cc.lib
    			zlib
    			libX11
    			libxcb
    			libXext
    			libXrender
    			libXft
    			fontconfig
    			freetype
    			tk
    			tcl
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
