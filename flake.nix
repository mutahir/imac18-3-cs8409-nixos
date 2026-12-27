{
  description = "NixOS audio support for Apple iMac18,3 (2017) with Cirrus Logic CS8409";

  outputs = { self }: {
    nixosModules.default = import ./cs8409.nix;
    nixosModules.cs8409 = self.nixosModules.default;
  };
}
