#!/usr/bin/env bash
# AERA/TWRP build helpers for Tecno MegaPad 11 (T1101).
export LC_ALL="C"

FDEVICE="T1101"

fox_get_target_device() {
  local chkdev
  chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
  if [ -n "$chkdev" ]; then
    FOX_BUILD_DEVICE="$FDEVICE"
  else
    chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
    [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
  fi
}

if [ -z "$1" ] && [ -z "$FOX_BUILD_DEVICE" ]; then
  fox_get_target_device
fi

if [ "$1" = "$FDEVICE" ] || [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
  export TARGET_DEVICE_ALT="T1101,TECNO-T1101,t1101"
  export FOX_TARGET_DEVICES="T1101,TECNO-T1101,t1101"
  export OF_MAINTAINER="Muchyutaka"
  export FOX_VIRTUAL_AB_DEVICE=1
  export FOX_AB_DEVICE=1
  export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=0
  export FOX_VARIANT="AERA"

  # AERA namespace (AERA_A16.sh/soong config reads these)
  export AERA_MAINTAINER="Muchyutaka"
  export AERA_VIRTUAL_AB_DEVICE=1
  export AERA_AB_DEVICE_WITH_RECOVERY_PARTITION=0

  # Ensure lz4 ramdisk is acceptable for vendor_boot v4; keep default compression.
  export OF_USE_LZ4_COMPRESSION=1

  echo "I: vendorsetup loaded for $FDEVICE"
else
  echo "I: vendorsetup.sh skipped; not $FDEVICE"
fi
