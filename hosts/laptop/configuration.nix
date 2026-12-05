{
  helpers,
  inputs,
  pkgs,
  self,
  ...
}:
{
  imports = [
    (import ../common/btrfs-luks.nix { device = "/dev/nvme0n1"; })
    ./hardware-configuration.nix
    ../../system
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  hardware.enableAllFirmware = true;

  users.users."colet" = {
    isNormalUser = true;
    hashedPasswordFile = "/persist/secrets/passwords/colet";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "docker"
      "flatpak"
    ];
  };

  programs.zsh.enable = true;
  steam.enable = true;
  docker.enable = true;
  flatpak.enable = true;
  docs.enable = true;

  home-manager = {
    extraSpecialArgs = {
      inherit helpers;
      inherit inputs;
      inherit self;
    };
    users = {
      "colet" = import (../../home/configurations/x86_64-linux + "/colet@laptop.nix");
    };
  };

  networking.hostName = "laptop";

  system.stateVersion = "23.11";

  nixpkgs.config.allowUnfree = true;
}
