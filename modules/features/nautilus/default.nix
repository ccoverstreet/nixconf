{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.nautilus = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.nautilus
    ];

    # Required for smb://, sftp://, dav://, and trash:// support
    services.gvfs.enable = true;

    # Required for automatic local network / mDNS (.local) discovery
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

  };
}
