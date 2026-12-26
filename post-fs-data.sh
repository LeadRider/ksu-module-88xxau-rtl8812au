#!/system/bin/sh
MODDIR=${0%/*}
KO="$MODDIR/88XXau.ko"
if ! lsmod | grep -q "^88XXau"; then
  insmod "$KO" 2>/dev/null
fi
