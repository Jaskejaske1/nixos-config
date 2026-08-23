{
  config,
  lib,
  self,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../modules/core
    ../../modules/desktop
    ../../modules/profiles/dev-web.nix
    ../../modules/profiles/net-lab.nix
    ../../modules/profiles/hardware.nix
    ../../modules/profiles/road-trip.nix
    ../../modules/profiles/vpn-mullvad.nix
    ../../modules/profiles/dev-direnv.nix
  ];

  # Blacklist the broken intel-ocl package that nixos-hardware tries to install
  nixpkgs.overlays = [
    (final: prev: {
      intel-ocl = prev.emptyDirectory;
    })
  ];

  system.configurationRevision =
    if (self ? rev) then self.rev else throw "Commit your changes first!";

  tacos.username = "jaske";

  users.users.${config.tacos.username} = {
    isNormalUser = true;
    description = "Jaske";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  networking.hostName = "tacos";
  system.stateVersion = "26.05";
}
