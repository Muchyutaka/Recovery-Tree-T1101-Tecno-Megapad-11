# AERA Recovery device tree - Tecno Megapad 11 (T1101)

This branch adds AERA Recovery build support for the **Tecno Megapad 11 (T1101)**.

## Important device note

**T1101 boots recovery from `vendor_boot`, not `boot` or `recovery`.**

The tree is configured for vendor_boot recovery:
- `BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true`
- `BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true`
- `BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true`
- `TARGET_NO_RECOVERY := true`
- `BOARD_BOOT_HEADER_VERSION := 4`

Do **not** flash `boot.img` or `recovery.img` to this device. Flash the built `vendor_boot.img`.

## Source base

- Original OrangeFox/TWRP tree kept intact: https://github.com/Muchyutaka/Recovery-Tree-T1101-Tecno-Megapad-11
- AERA Recovery project: https://github.com/AERA-Recovery

## Build locally (AERA manifest)

```bash
mkdir -p ~/android/AERA_16.0
cd ~/android/AERA_16.0
repo init -u https://github.com/AERA-Recovery/android_manifest.git -b aera-16.0
repo sync -c --force-sync --no-clone-bundle --no-tags -j$(nproc)

git clone -b aera-support https://github.com/Muchyutaka/Recovery-Tree-T1101-Tecno-Megapad-11 device/tecno/T1101

source build/envsetup.sh
lunch twrp_T1101-eng   # or aera_T1101-eng
mka adbd vendorbootimage
```

Output:
- `out/target/product/T1101/vendor_boot.img`

## GitHub Actions

Workflow: `.github/workflows/aera-build.yml`

It syncs AERA `aera-16.0`, clones this tree, builds `vendorbootimage`, and uploads artifacts.

## Flashing

```bash
fastboot flash vendor_boot_a vendor_boot.img
fastboot flash vendor_boot_b vendor_boot.img
# or if your fastboot handles slots automatically:
fastboot flash vendor_boot vendor_boot.img
fastboot reboot recovery
```

## Known / to test

- Touch/input on AERA UI
- Display/backlight brightness path
- ADB/MTP in recovery
- Decryption/FBE (Trustonic keymint/gatekeeper present in tree; needs runtime validation)
- Haptics
- External SD / USB-OTG
- Slot switching and OTA-related operations

## Credits

- Muchyutaka (original T1101 tree)
- OrangeFox/TWRP teams
- AERA Recovery Project
