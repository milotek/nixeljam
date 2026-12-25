# Autologin at boot: greetd starts your session directly on the first VT
{aspects, ...}: {
  flake.modules.nixos.autologin = {
    pkgs,
    config,
    lib,
    ...
  }: {
    imports = [
      aspects.common
      aspects.tuigreet
      aspects.niri
    ];

    services.greetd.settings.initial_session = {
      command = "${config.programs.niri.package}/bin/niri-session";
      user = config.nixeljam.username;
    };

    security.pam.services.greetd.rules.session.fde_boot_pw = {
      order = 12550; # kwallet=12500, gnome_keyring=12600: must run in between
      control = "optional";
      modulePath = "${pkgs.pam_fde_boot_pw}/lib/security/pam_fde_boot_pw.so";
      args = ["inject_for=gkr"];
    };

    security.pam.services.login.enableGnomeKeyring = true;

    systemd.services.greetd.serviceConfig.KeyringMode = lib.mkForce "shared";

    systemd.services.greetd = {
      after = ["systemd-udevd.service"];
      serviceConfig.ExecStartPre = "${pkgs.systemd}/bin/udevadm settle --timeout=10";
    };
  };
}
