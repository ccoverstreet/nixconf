{
	inputs,
	moduleWithSystem,
	...
}: {
	flake.nixosModules.foot = moduleWithSystem({
		pkgs,
		self',
		inputs',
		...
	}: {config, ...}: {
		config = {
			programs.foot = {
				enable = true;
				settings.main = {
					font = "monospace:size=12";
					shell = "fish -C \"tmuxselector\"";
					initial-window-mode = "maximized";
				};
			};
		};
		
	});
}
