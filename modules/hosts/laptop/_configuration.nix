{config, ...}: {
  imports = [
    ./_hardware-configuration.nix
  ];

  home-manager.users.${config.nixeljam.username} = import ./_home.nix;

  users.users.${config.nixeljam.username}.initialPassword = "changeme";

  hardware = {
    enableRedistributableFirmware = true;
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    intelgpu.vaapiDriver = "intel-media-driver";
  };

  networking.modemmanager.enable = true;

  services = {
    fwupd.enable = true;
    thermald.enable = true;
  };

  zramSwap.enable = true;

  system.stateVersion = "26.05";
}
