{ ... }:
{
  imports = [
    ./ai.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "desktop";

  boot.kernelParams = [ "mem_sleep_default=s2idle" ];

  hardware.amdgpu.initrd.enable = true;
}
