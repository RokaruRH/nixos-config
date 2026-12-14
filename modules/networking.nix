{ ... }:
{
  networking = {
    hostName = "nixos";
    networkmanager = {
      enable = true;
      dns = "none";
    };
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
      "8.8.8.8"
    ];
    firewall = {
      enable = true;
      allowedUDPPorts = [ ];
    };
  };
  services.mullvad-vpn.enable = true;
}
