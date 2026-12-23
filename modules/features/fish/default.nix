{
  self,
  inputs,
  ...
}:
{
  flake.nixosModules.fish =
    {
      pkgs,
      lib,
      ...
    }:
    {
      imports = [
        self.nixosModules.lazygit
        self.nixosModules.tmux
      ];

      programs.fish = {
        enable = true;
        interactiveShellInit = ''
          				set fish_greeting	
          				function fish_user_key_bindings
          				  fish_vi_key_bindings default
          				end
          			'';

        shellAliases = {
          lg = "lazygit";
        };

        shellFunctions = {
          nixfish = {
            body = "nix develop $argv -c fish";
          };
          vimopen = {
            body = ''
              function vimopen --description 'Opens all files of certain name fragment'
              						set targetdir $argv[1]
              						set frag $argv[2]
                  					vim $(find $targetdir -name "$frag")
              					end'';
          };
          treecolor = {
            body = "command tree -C $argv";
          };
        };
      };
    };
}
