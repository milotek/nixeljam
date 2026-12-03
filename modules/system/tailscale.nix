{
  flake.modules.nixos.tailscale = {
    config,
    pkgs,
    ...
  }: {
    services.tailscale = {
      enable = true;
      package = pkgs.unstable.tailscale.overrideAttrs (old: {
        version = "1.106.3";
        src = pkgs.fetchFromGitHub {
          owner = "tailscale";
          repo = "tailscale";
          tag = "v1.106.3";
          hash = "sha256-xdNOzdp+ZI4y2zL4nYnvccFxq/cchQ+S3AG3Qwyf2/w=";
        };
        patches = [];
        postPatch =
          (old.postPatch or "")
          + ''
            sed -i 's/^go 1.27.4$/go 1.27.3/' go.mod
          '';
        vendorHash = "sha256-OtxkMh/cpH2wN0+yThIRCVgtTwzK7rCqDl0LDgrVEYg=";
      });
    };

    networking.firewall = {
      trustedInterfaces = ["tailscale0"];
      allowedUDPPorts = [config.services.tailscale.port];
    };
  };
}
