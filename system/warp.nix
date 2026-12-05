{
  lib,
  config,
  pkgs,
  ...
}:
{
  options = {
    warp.enable = lib.mkEnableOption "CloudFlare Warp" // {
      default = true;
    };
  };

  config = lib.mkIf config.warp.enable {
    services.cloudflare-warp = {
      enable = true;
      openFirewall = true;
    };

    # Workaround for Nixpkgs #560833 ("Could not update firewall rules" in 2026.7+)
    systemd.services.cloudflare-warp.path = with pkgs; [
      iptables
      nftables
      iproute2
      kmod
      bash
    ];

    environment.persistence."/persist/system" = {
      hideMounts = true;
      directories = [ "/var/lib/cloudflare-warp" ];
    };
  };
}
