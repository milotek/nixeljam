{
  aspects,
  config,
  ...
}: let
  inherit (config.flake.lib) tailnet;
in {
  flake.lib.tailnet = {
    domain = "tek.rip";
    key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEX5YUtG4lyBcGJPe2ze+MJZ6Lv/L8evoCR3ASw2fFVo milo@milotek.dev";
    pqKey = "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVALMJ+eZw0UBYNZiYFXv6pCKG9ZdLnI6lTl+Uw94UCQRAYw6y6TSrfr/6oEPk/N4S5ZQ6J9K9a7TsY9eeo8+T4pFdFB/G8B+SAS/nDDcf3WeTGFhxd4IczefCpcnQYQ55VOg7+4fLFpv/uuXXp6y2eyx9Lbthx6M8cSYyOwXhVzv0vLbcwppOUtgutrDcq9ihTZP6EbsJFYmWEpEPg5Ng6xpXPc+PLTvYLzgYP9hj/isYcHu5Y0qIMEX4OodCMfRtER+WGRaSP3XOo84Kx+gMdXudv2DZlAvEjaSBHL+fGp2Z06/zQ6d50HBbI09/sXzWQkwqMlMUcRu5KbEw+zuDJDi3a9x9oLTUene3WWRN18YGCtPkUfZTEmf7ED17PhlDXY0mnu+gUahztNB5YFJVo4WfY9qpaYEZe7NNwbrWc0DxLcVtxX707pHEBXYJsfSBiQ+v9+ZmpXMnTra+nhmEyG/b5+OLL232J88ToLtUPo+yrJ6rd3JKIFXNgCMeSNPlpXXvGMRYXlygQrxjviILNmV1akVj7nHkK3O7fWdUXSizmzr90FeHgNg5wFSvtqWb0Udf84o5UkaNlfRVnt/89h16fBWozitA2/QpfYHI5Uv+hs4kbAad9/UCzRkX0XMffs6aXNREDVidGD5ipwaKUWovmgEBvKIiMpeD0v2f1fn2PKnKZJdJkeSnK0cYM+qjvJ7oSnwQ/uprAqpvod4vXoMAVXNORHbMA7xg8V8u/UwGYGIFdUPyjqlpp85gwO446Ak7025dWZUzcKZZBsCbJ1ye/Ol1eED11KDRdZvHQDRClYWzBy/eElL6PjFTJFbYIreDHjEo6TYWJH89FttzHen5YP//tmV5Q3MQwx+zKwEfNBSlbZNePJMPa2csketoQ8nr8hORThIGhbwp2nttHBnUqDU8JcUWg77MjWelkkXu1J13Puuef1d1kILyaPc2xpANwBdb9N6vLC82XPO5GdipMR/Rqxp0XBl7kVATR5e8Sr0AMVNAi1aROHHB7klTKfwEV9XK732HWzyS6ud7j3ld2Oz8xyxilyPadhQZ2sXVi300CIeot1od4yxwX64+sTwudc3dP6eUO2e/AvO04SKMwxloCcm75QICOx397fbjBq0CWsxx1qKhxgYvmtcbPaH3xX4LmcH/ADDY1ZBS43hpE8RubP1gF6MRijoRNPF9cvd4M4KmYGP4C59OkRDjh5JomiYyIoThoGqmXuFGd7Zp/5f18dcZpfERVuLB4v3vv9G37AtqZS88OJF43lIicxCigpmNXs/O+evX3TqwAcjFC8GE5EsJ3wCG+N5D17yN5ThWXqtiEGUShtxujRxE84iARnaYY/UKF0ygWDB0SVAokHX1d6a5pywUC7G7EdO1TYH30DlTQ0FERRqKqbYlieU8cYjIfjnZ++Du/mBC4Pvd9t5iyF9IkJFlpbdraOivB1sWcZlq0rEbvEOtFQY+O6ckYD97ysOOXCA5udUV7e2CabwLMjFGEbQiZTvDRJq6++sAljqVJO6ZfmpVGC2RYdH8LHI5feXtW/2GHjMJoF8ncjRP1UZZ7VIQpl9RoQWpAixWC/lrKbFFngRQkiUcwFKON904tlQgY9K0kvt0NiwE0UEAJXP0BfLkqJ6QWN9pdnfjqLt7yCjvwQGDN5iVyS1wBMX8U5VuY3lFOfR0b2MLh9B17mgxz9HjdrOnfHDVTE9MvKELfUlttib9LQDRHqoH8Gz1C69CWNdBcu9qWLXIX/8lIkvcSRTKlH/uUfakImXGZshSxpOBddo0RxTPY milo@milotek.dev";
    hosts = {
      minipc = "100.85.180.11";
      vps = "100.117.236.50";
      shitbox = "100.108.183.51";
    };
  };

  flake.modules.nixos.tailnet = {config, ...}: let
    username = config.nixeljam.username;
  in {
    imports = [
      aspects.tailscale
      aspects.ssh
      aspects.secrets
    ];

    # Without resolved, tailscaled takes over all of resolv.conf
    services.resolved.enable = true;

    users.users.${username}.openssh.authorizedKeys.keys = [tailnet.key tailnet.pqKey];

    sops.secrets.ssh-key = {
      path = "${config.users.users.${username}.home}/.ssh/id_ed25519";
      owner = username;
    };

    sops.secrets.ssh-key-pq = {
      path = "${config.users.users.${username}.home}/.ssh/id_mldsa44_ed25519";
      owner = username;
    };

    programs.ssh.extraConfig = ''
      IdentityFile ~/.ssh/id_mldsa44_ed25519
      IdentityFile ~/.ssh/id_ed25519
    '';

    # The vps once banned minipc for its ssh retries
    services.fail2ban.ignoreIP = ["100.64.0.0/10"];
  };
}
