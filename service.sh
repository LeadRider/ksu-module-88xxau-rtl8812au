#!/system/bin/sh
MODDIR=${0%/*}
KO="$MODDIR/88XXau.ko"
# load 88XXau for external RTL8812AU adapter (no rename to avoid conflict with MTK wlan1)
sleep 3
if ! lsmod | grep -q "^88XXau"; then
  insmod "$KO" 2>/dev/null
fi
