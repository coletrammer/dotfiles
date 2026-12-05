{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  options = {
    steam.enable = lib.mkEnableOption "Steam";
  };

  config =
    let
      live-split-druid = pkgs.rustPlatform.buildRustPackage {
        pname = "live-split-druid";
        version = "git";

        src = inputs.live-split-druid;

        cargoHash = "sha256-Veb61MtyJNH0fKodphHwfkXRjIW7vIzOJBPH9CfEIak=";

        nativeBuildInputs = with pkgs; [
          pkg-config
          wrapGAppsHook3
        ];
        buildInputs = with pkgs; [
          glib
          pango
          gtk3
        ];
      };
    in
    lib.mkIf config.steam.enable {
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        gamescopeSession.enable = true;
      };

      security.wrappers.livesplit-one = {
        source = "${live-split-druid}/bin/livesplit-one";
        capabilities = "cap_sys_ptrace+eip";
        owner = "colet";
        group = "users";
      };

      environment.systemPackages = with pkgs; [
        bubblewrap
      ];

      services.udev.packages = with pkgs; [
        game-devices-udev-rules
      ];
      hardware.uinput.enable = true;

      programs.gamemode.enable = true;
    };
}
