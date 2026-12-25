{config, ...}: {
  imports = [
    ./_hardware-configuration.nix
  ];

  home-manager.users.${config.nixeljam.username} = import ./_home.nix;

  services = {
    fwupd.enable = true;
    fprintd.enable = true;
  };

  powerManagement.powertop.enable = true;

  system.stateVersion = "26.05";
}
