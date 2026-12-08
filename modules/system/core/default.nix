{
	self,
	inputs,
	...
}: {
	flake.nixosModules.core = {
		pkgs,
		lib,
		...
	}: let 
		modules = with self.nixosModules; [
			bootloader
			nix
			user
			fonts
			tmuxselector
		];
	in {
		imports = modules;
		environment.systemPackages = with pkgs; [
			neovim
			tmux
			git
			wdisplays
			uv
			fzf
		];
	};
}
