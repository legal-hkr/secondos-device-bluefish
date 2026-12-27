# SecondOS – Montblanc Summit 3 (bluefish)

Support for the Montblanc Summit 3 in [SecondOS](https://git.hnet.sh/hkr/secondos), a de-Googled operating system for smartwatches built from the Android Open Source Project (AOSP).

Source code: [git.hnet.sh/hkr/secondos-device-bluefish](https://git.hnet.sh/hkr/secondos-device-bluefish)

Bug reports and feature requests: [github.com/legal-hkr/secondos-device-bluefish](https://github.com/legal-hkr/secondos-device-bluefish/issues)

## Overview

This repository describes the Summit 3, so that the part of SecondOS shared by all watches ([secondos-vendor](https://git.hnet.sh/hkr/secondos-vendor)) can be built for it. It contains a few makefiles, the SELinux types that the stock vendor partition expects, input and hardware files, and the framework’s values for the watch’s screen. It contains no Montblanc images, firmware or apps.

SecondOS replaces three partitions of the watch: `system`, `system_ext` and `product`. The kernel, the bootloader, the recovery, the firmware and the `vendor` partition stay stock and are not built here.

SecondOS is an independent project, not affiliated with or supported by Montblanc.

## The watch

- **Model**: Montblanc Summit 3, codename `bluefish`
- **Hardware**: Snapdragon Wear 4100+ (SDA429W), 1 GB RAM
- **Screen**: Round AMOLED, 416 × 416 px at 320 dpi
- **Controls and sensors**: A crown, two side buttons, a heart rate sensor and GPS
- **Connectivity**: Wi-Fi and Bluetooth
- **Stock firmware**: Wear OS 3.2 on Android 11, build `RWR8.220615.001.DBW5.074`, the version SecondOS is made for
- **System**: 32-bit userspace with a 64-bit binder, dynamic partitions, no A/B partitions

## Contents

- `AndroidProducts.mk`, `secondos_bluefish.mk`: The product. Inherits `vendor/secondos/config/secondos.mk`, names the watch, sets the display density and installs the files below.
- `BoardConfig.mk`: The architecture, the dynamic partitions as on the stock watch and the SELinux directories. No kernel, bootloader, recovery or vendor image.
- `sepolicy/system_ext/public/`: The public `system_ext` types that the stock vendor policy refers to. Without them, the watch’s policy doesn’t compile at boot.
- `sepolicy/system_ext/private/`: The labels for the HIDL services of the Wear OS HALs in the vendor partition and for the property of the wrist setting, and the domain of the SecondOS bridge (the watch’s side of the connection to the phone).
- `input/`: The crown (`bg-spi.idc`) and the touchscreen (`raydium_ts.*`), both from the stock system partition (BSD-3-Clause, The Linux Foundation; license headers kept), and the key layout that lets the top button wake the watch.
- `permissions/bluefish-hardware.xml`: The hardware features that the stock vendor partition doesn’t declare: Bluetooth, touchscreen, microphone, location and heart rate. `android.hardware.type.watch` is left out on purpose, because SecondOS doesn’t run as a Wear OS watch.
- `overlay/`: The framework’s values for this hardware: the round screen, automatic brightness with the watch’s factory curve, no dimming before sleep, and the flags that let the processor sleep while the always-on screen is lit.

## Building

Clone this repository as `device/montblanc/bluefish` into an AOSP tree prepared as described in [secondos-vendor](https://git.hnet.sh/hkr/secondos-vendor), then start the build:

```
git clone https://git.hnet.sh/hkr/secondos-device-bluefish device/montblanc/bluefish
vendor/secondos/build.sh bluefish
```

The build produces unsigned `system`, `system_ext` and `product` images. Signing them with your own keys is described in `secondos-vendor`. To build the release variant, run `vendor/secondos/build.sh bluefish user`.

## Porting to another watch

This repository is the starting point for a port: copy it to `device/<maker>/<codename>` and go through it file by file. The [SecondOS repository](https://git.hnet.sh/hkr/secondos) describes which watches can work and what each file has to say about them.

## Contributing

Development happens on [git.hnet.sh](https://git.hnet.sh/hkr/secondos-device-bluefish). The [GitHub repository](https://github.com/legal-hkr/secondos-device-bluefish) is a read-only mirror, updated on every push, and the place to report problems:

- **Issues**: Open them on [GitHub](https://github.com/legal-hkr/secondos-device-bluefish/issues) and include the SecondOS version
- **Pull requests**: Welcome on GitHub as well, but they can’t be merged there. Accepted changes are applied on git.hnet.sh and reach the mirror from there, so the pull request itself is closed rather than merged

## License

[GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.en.html), with an additional permission: apps and watch faces that only run on SecondOS may be under any license. [NOTICE](NOTICE) contains the text of the permission and lists the files from The Linux Foundation, which keep their own licenses.

## Acknowledgments

- [Claude](https://claude.ai) by Anthropic – AI assistant that provided valuable support during the development process, helping with code implementation, architecture decisions and documentation