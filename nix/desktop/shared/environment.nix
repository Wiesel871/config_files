{pkgs, ...}: {
  environment = {
    pathsToLink = ["/libexec"];
    systemPackages = with pkgs; [
      alacritty
      brave
      deja-dup
      dsda-doom
      dsda-launcher
      feh
      firefox
      lshw
      parsec-bin
      unzip
      wget
      xclip
      zip
    ];
  };

  nixpkgs.config = {
    allowUnfree = true;
    nvidia.acceptLicense = true;
  };
}
