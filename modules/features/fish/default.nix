{
	self,
	inputs,
	...
}: {
	flake.nixosModules.fish = {
		pkgs,
		lib,
		...
	}: {
		imports = [ self.nixosModules.lazygit ];
		programs.fish = {
			enable = true;
			interactiveShellInit = ''
				set fish_greeting	
			'';
			shellAliases = {
				lg = "lazygit";
			};
			shellFunctions = {
				nixfish = {
					body = ''nix develop $argv -c fish'';
				};
				vimopen = {
					body = ''function vimopen --description 'Opens all files of certain name fragment'
						set targetdir $argv[1]
						set frag $argv[2]
    					vim $(find $targetdir -name "$frag")
					end'';
				};
			};
		};
	};
	perSystem = {
		self',
		system,
		inputs',
		...
	}: {
		packages = {
			#runtimePackages = {
			#	lazygit = self'.packages.lazygit;
			#};
		};
	};
}
