{
  config,
  inputs,
  lib,
  ...
}:
{
  imports = [
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  options = {
    apps.flatpak.enable = lib.mkEnableOption "flatpak" // {
      default = config.apps.enable;
    };
  };

  config = lib.mkIf config.apps.flatpak.enable {
    services.flatpak = {
      enable = true;
      update.auto.enable = false;
      uninstallUnmanaged = false;
    };

    home.persistence."/persist" = {
      directories = [
        {
          directory = ".local/share/flatpak";
        }
        {
          directory = ".cache/flatpak";
        }
      ];
    };
  };
}
