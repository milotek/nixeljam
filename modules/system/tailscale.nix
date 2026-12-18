{
  flake.modules.nixos.tailscale = {config, ...}: {
    services.tailscale.enable = true;
    # Without resolved, tailscaled takes over all of resolv.conf, and a VPN's own domain
    # (tek.rip on its WireGuard link) never reaches that link's DNS server
    services.resolved.enable = true;

    networking.firewall = {
      trustedInterfaces = ["tailscale0"];
      allowedUDPPorts = [config.services.tailscale.port];
    };
  };
}
