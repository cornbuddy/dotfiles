{lib, ...}: {
  # The installer-generated hardware config points swap at a LUKS mapper that
  # is never opened. Replace it with NixOS random-encrypted swap on the
  # dedicated swap partition.
  swapDevices = lib.mkForce [
    {
      device = "/dev/disk/by-partuuid/1f025fad-8c9d-473d-a0e5-d104440bb9dd";
      randomEncryption.enable = true;
    }
  ];
}
