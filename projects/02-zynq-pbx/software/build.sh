#!/bin/sh
set -eu
ext=$(CDPATH= cd "$(dirname "$0")" && pwd)
br=$(CDPATH= cd "${1:?Pass the path to a Buildroot 2025.02 checkout}" && pwd)
out=${OUT:-"$ext/out"}
case "$out" in /*) ;; *) echo "OUT must be absolute" >&2; exit 1;; esac
grep -q '^export BR2_VERSION := 2025\.02$' "$br/Makefile" || { echo "Expected Buildroot 2025.02" >&2; exit 1; }
run() { make -C "$br" O="$out" BR2_EXTERNAL="$ext" "$@"; }
case "${2:-build}" in
  configure) run zynq_pbx_defconfig ;;
  build) if [ ! -f "$out/.config" ]; then run zynq_pbx_defconfig; fi ;;
  *) echo "Use configure or build" >&2; exit 1 ;;
esac
for sym in BR2_arm BR2_cortex_a9 BR2_INSTALL_LIBSTDCPP BR2_PACKAGE_ASTERISK BR2_PACKAGE_LIBPJSIP BR2_PACKAGE_LIBGSM; do
  grep -qx "$sym=y" "$out/.config" || { echo "Missing $sym" >&2; exit 1; }
done
[ "${2:-build}" = build ] || exit 0
run all
test -s "$out/images/sdcard.img"
test -x "$out/target/usr/sbin/asterisk"
cmp "$ext/fs-overlay/etc/asterisk/extensions.conf" "$out/target/etc/asterisk/extensions.conf"
for mod in app_echo app_voicemail app_playback pbx_config chan_pjsip codec_gsm; do
  test -n "$(find "$out/target/usr/lib/asterisk" -name "$mod.so" -print -quit)" || { echo "Check module $mod" >&2; exit 1; }
done
echo "ZedBoard reference image: $out/images/sdcard.img"
