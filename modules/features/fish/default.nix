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
          			'';

        shellAliases = {
          lg = "lazygit";
          weather = "curl wttr.in?m";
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

      programs.fzf = {
        keybindings = true;
      };
    };
}
