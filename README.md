# iMac18,3 CS8409 Audio for NixOS

Declarative NixOS audio support for the Apple iMac 27-inch (2017)
with the Cirrus Logic CS8409 audio codec.

## Tested hardware

| Component | Version |
|-----------|---------|
| Model | iMac18,3 |
| Year | 2017 |
| Audio codec | Cirrus Logic CS8409 / CS42L83 |
| NixOS | 26.11 |
| Linux kernel | 7.4.0 |
| Audio server | PipeWire |
| Session manager | WirePlumber |

## Features

- Declarative NixOS kernel module
- Flake and traditional NixOS configuration support
- Pinned upstream driver source
- Automatic module rebuilds with kernel package changes
- No DKMS or manual kernel source downloads required

## Installation

### Using flakes

Add the following to your flake inputs:

```nix
imac-audio.url = "github:mutahir/imac18-3-cs8409-nixos";
```

Include `imac-audio` in your flake outputs arguments and add
the module to your NixOS modules list:

```nix
imac-audio.nixosModules.default
```

Enable audio in configuration.nix:

```nix
hardware.apple.imac18-3.audio.enable = true;
```

### Without flakes

Copy `cs8409.nix` into `/etc/nixos/` and add it to your
existing imports list:

```nix
imports = [
  ./hardware-configuration.nix
  ./cs8409.nix
];

hardware.apple.imac18-3.audio.enable = true;
```

### Rebuild

For flake-based installations, replace HOSTNAME with your
NixOS configuration name.

```bash
sudo nixos-rebuild boot --flake /etc/nixos#HOSTNAME
```

For traditional installations:

```bash
sudo nixos-rebuild boot
```

Reboot into the new generation.

## Verification

```bash
modinfo -n snd_hda_codec_cs8409
wpctl status
aplay -l
```

The module path should contain:

```
updates/snd-hda-codec-cs8409.ko
```

## Troubleshooting

### Thin sound or missing bass

Select the Analog Stereo profile instead of Analog Surround 2.1.

```bash
nix-shell -p pulseaudio --run \
  "pactl set-card-profile alsa_card.pci-0000_00_1f.3 output:analog-stereo+input:analog-stereo"
```

The card identifier may differ on other systems.

## Compatibility

Internal speaker playback confirmed after reboot using the standalone
NixOS module on a physical iMac18,3 running Linux 7.4.0.

Analog Stereo playback tested using Firefox and YouTube.
Bass response subjectively normal with the Serpantinum Bass EQ preset.

Microphone, headphone detection and suspend/resume remain untested.

Other kernel versions and iMac models remain unverified.

## Credits and Acknowledgements

This project provides NixOS packaging and integration for the existing
Apple Cirrus Logic audio driver.

### Upstream driver

- Original project: [davidjo/snd_hda_macbookpro](https://github.com/davidjo/snd_hda_macbookpro)
- Driver fork: [ch-benard/snd_hda_mac](https://github.com/ch-benard/snd_hda_mac)
- Branch: `fix-kernel-7.3-jacktbl`
- Pinned commit: `54526b8129d28abf05f09c014b1d2761a5236231`

### Upstream contributors

- davidjo
- ch-benard (driver fork)
- leifliddy
- Francisco-Beltran-Millalen
- CuriousTommy
- FatildaIV
- osalbahr
- Supreeeme

Thank you to all upstream authors and contributors for making
Linux audio support on Apple hardware possible.

### NixOS integration

NixOS packaging, integration and hardware validation by
[mutahir](https://github.com/mutahir).

## License

Original NixOS integration and documentation are released under
[CC0-1.0](LICENSE).

The upstream driver remains under its original GPL-2.0 license.

## Disclaimer

This is an experimental, out-of-tree kernel module.
Keep a working NixOS generation available for rollback.
