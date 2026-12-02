{pkgs, ...}: {
  programs = {
    thunar.enable = true;

    gamemode = {
      enable = true;
      enableRenice = true;
    };

    neovim = {
      enable = true;
      defaultEditor = true;
    };

    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };
  };
}
