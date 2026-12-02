{ pkgs, ... }:
{
  services = {
    hardware.bolt.enable = true;

    pcscd.enable = true;

        ##dbus.packages = [ pkgs.gcr ];

    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
      videoDrivers = [
        "nvidia"
      ];
    };
  };
}
