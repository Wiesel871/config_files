{ pkgs, ... }:
{
  programs = {
    /*
      tuxclocker = {
        enable = true;
        useUnfree = true;
        enabledNVIDIADevices = [ 0 ];
      };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        gtk3
                libxcursor

        libxrandr
        libx11
                glib
                libxkbcommon
      ];
    };
    */
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
      #homedir = "${config.home.homeDirectory}/.gnupg";
    };
  };
}
