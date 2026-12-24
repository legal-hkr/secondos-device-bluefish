# SecondOS – Montblanc Summit 3 (bluefish)

Device configuration of SecondOS for the Montblanc Summit 3 (codename `bluefish`): Snapdragon Wear 4100+ (SDA429W), 1 GB RAM, 416×416 round AMOLED, stock Wear OS 3.2 / Android 11 vendor, 32-bit userspace with a 64-bit binder.

Checked out as `device/montblanc/bluefish` in an AOSP tree prepared with [secondos-vendor](https://git.hnet.sh/hkr/secondos-vendor). Build:

```
source build/envsetup.sh
lunch secondos_bluefish-userdebug
m systemimage systemextimage productimage
```

Only `system`, `system_ext` and `product` are built; kernel, boot, recovery, vendor, dtbo and firmware stay stock.

- `BoardConfig.mk` – architecture, dynamic partitions as on the stock watch, SELinux directories.
- `secondos_bluefish.mk` – product: inherits `vendor/secondos/config/secondos.mk`, input files, hardware features, display density.
- `sepolicy/system_ext/` – the public system_ext types the stock vendor policy refers to, the HIDL service names of the Wear OS HALs in the vendor partition and the wrist setting property they read.
- `input/` – crown (`bg-spi.idc`) and touchscreen configuration from the stock system partition (BSD-3-Clause, The Linux Foundation; license headers kept).
- `permissions/bluefish-hardware.xml` – hardware features the stock vendor partition does not declare (Bluetooth, touchscreen, microphone, location, heart rate).

## License

[GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.en.html), with an additional permission: apps and watch faces that only run on SecondOS may be under any license. The permission's text and the files that come from the Linux Foundation, which keep their own licenses, are in [NOTICE](NOTICE).
