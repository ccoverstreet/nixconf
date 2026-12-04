{...}: {
	flake.nixosModules.neoasusConfiguration = {pkgs, ...}: {
		networking = {
			hostName = "neoasus";
		};
		imports = [./_hardware-configuration.nix];

		programs.nix-ld = {
			enable = true;
		};

		services.openssh = {
			enable = true;
			openFirewall = true;
			ports = [ 41269 ];
			settings = {
				PermitRootLogin = "no";
			};
		};
	};
}
