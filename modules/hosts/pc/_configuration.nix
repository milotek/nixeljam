{
  config,
  lib,
  ...
}: {
  imports = [
    ./_hardware-configuration.nix
  ];

  home-manager.users.${config.nixeljam.username} = import ./_home.nix;

  hardware.nvidia = {
    powerManagement.finegrained = lib.mkForce false;
    prime.offload = {
      enable = lib.mkForce false;
      enableOffloadCmd = lib.mkForce false;
    };
  };

  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-uuid/454060ba-9c61-4e93-8e77-e54ee4bfe1e2";
    fsType = "ext4";
    options = ["nofail" "x-systemd.device-timeout=5s" "x-gvfs-show" "x-gvfs-name=Storage"];
  };

  fileSystems."/mnt/ssd" = {
    device = "/dev/disk/by-uuid/1552703a-2078-44ca-b6d1-e12fc3891e28";
    fsType = "ext4";
    options = ["nofail" "x-systemd.device-timeout=5s" "x-gvfs-show" "x-gvfs-name=SSD"];
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };
  users.users.${config.nixeljam.username} = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEX5YUtG4lyBcGJPe2ze+MJZ6Lv/L8evoCR3ASw2fFVo milo@milotek.dev"
      "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVALMJ+eZw0UBYNZiYFXv6pCKG9ZdLnI6lTl+Uw94UCQRAYw6y6TSrfr/6oEPk/N4S5ZQ6J9K9a7TsY9eeo8+T4pFdFB/G8B+SAS/nDDcf3WeTGFhxd4IczefCpcnQYQ55VOg7+4fLFpv/uuXXp6y2eyx9Lbthx6M8cSYyOwXhVzv0vLbcwppOUtgutrDcq9ihTZP6EbsJFYmWEpEPg5Ng6xpXPc+PLTvYLzgYP9hj/isYcHu5Y0qIMEX4OodCMfRtER+WGRaSP3XOo84Kx+gMdXudv2DZlAvEjaSBHL+fGp2Z06/zQ6d50HBbI09/sXzWQkwqMlMUcRu5KbEw+zuDJDi3a9x9oLTUene3WWRN18YGCtPkUfZTEmf7ED17PhlDXY0mnu+gUahztNB5YFJVo4WfY9qpaYEZe7NNwbrWc0DxLcVtxX707pHEBXYJsfSBiQ+v9+ZmpXMnTra+nhmEyG/b5+OLL232J88ToLtUPo+yrJ6rd3JKIFXNgCMeSNPlpXXvGMRYXlygQrxjviILNmV1akVj7nHkK3O7fWdUXSizmzr90FeHgNg5wFSvtqWb0Udf84o5UkaNlfRVnt/89h16fBWozitA2/QpfYHI5Uv+hs4kbAad9/UCzRkX0XMffs6aXNREDVidGD5ipwaKUWovmgEBvKIiMpeD0v2f1fn2PKnKZJdJkeSnK0cYM+qjvJ7oSnwQ/uprAqpvod4vXoMAVXNORHbMA7xg8V8u/UwGYGIFdUPyjqlpp85gwO446Ak7025dWZUzcKZZBsCbJ1ye/Ol1eED11KDRdZvHQDRClYWzBy/eElL6PjFTJFbYIreDHjEo6TYWJH89FttzHen5YP//tmV5Q3MQwx+zKwEfNBSlbZNePJMPa2csketoQ8nr8hORThIGhbwp2nttHBnUqDU8JcUWg77MjWelkkXu1J13Puuef1d1kILyaPc2xpANwBdb9N6vLC82XPO5GdipMR/Rqxp0XBl7kVATR5e8Sr0AMVNAi1aROHHB7klTKfwEV9XK732HWzyS6ud7j3ld2Oz8xyxilyPadhQZ2sXVi300CIeot1od4yxwX64+sTwudc3dP6eUO2e/AvO04SKMwxloCcm75QICOx397fbjBq0CWsxx1qKhxgYvmtcbPaH3xX4LmcH/ADDY1ZBS43hpE8RubP1gF6MRijoRNPF9cvd4M4KmYGP4C59OkRDjh5JomiYyIoThoGqmXuFGd7Zp/5f18dcZpfERVuLB4v3vv9G37AtqZS88OJF43lIicxCigpmNXs/O+evX3TqwAcjFC8GE5EsJ3wCG+N5D17yN5ThWXqtiEGUShtxujRxE84iARnaYY/UKF0ygWDB0SVAokHX1d6a5pywUC7G7EdO1TYH30DlTQ0FERRqKqbYlieU8cYjIfjnZ++Du/mBC4Pvd9t5iyF9IkJFlpbdraOivB1sWcZlq0rEbvEOtFQY+O6ckYD97ysOOXCA5udUV7e2CabwLMjFGEbQiZTvDRJq6++sAljqVJO6ZfmpVGC2RYdH8LHI5feXtW/2GHjMJoF8ncjRP1UZZ7VIQpl9RoQWpAixWC/lrKbFFngRQkiUcwFKON904tlQgY9K0kvt0NiwE0UEAJXP0BfLkqJ6QWN9pdnfjqLt7yCjvwQGDN5iVyS1wBMX8U5VuY3lFOfR0b2MLh9B17mgxz9HjdrOnfHDVTE9MvKELfUlttib9LQDRHqoH8Gz1C69CWNdBcu9qWLXIX/8lIkvcSRTKlH/uUfakImXGZshSxpOBddo0RxTPY milo@milotek.dev"
    ];
    extraGroups = ["ydotool"];
  };

  programs.ydotool.enable = true;
  programs.thunar.enable = true;
  programs.ssh.extraConfig = ''
    IdentityFile ~/.ssh/id_mldsa44_ed25519
    IdentityFile ~/.ssh/id_ed25519
  '';
  services.hardware.openrgb.enable = true;

  environment.etc."libinput/local-overrides.quirks".text = ''
    [Logitech G502 X Plus]
    MatchName=Logitech G502 X PLUS
    AttrEventCode=-REL_WHEEL_HI_RES;-REL_HWHEEL_HI_RES
  '';

  services.pipewire.wireplumber.extraConfig."50-hide-unused-outputs"."monitor.alsa.rules" = [
    {
      matches = [
        {"node.name" = "alsa_output.usb-HP__Inc_HyperX_QuadCast_S_4103-00.analog-stereo";}
        {"node.name" = "alsa_output.pci-0000_00_1f.3.iec958-stereo";}
      ];
      actions.update-props."node.disabled" = true;
    }
  ];

  # Don't touch this
  system.stateVersion = "24.05";
}
