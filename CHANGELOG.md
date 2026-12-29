## 1.3
- Changed module ID from `88xxau-rtl8812au` to `ksu-88xxau-rtl8812au`: KernelSU requires module IDs to start with a letter (`^[a-zA-Z][a-zA-Z0-9._-]+$`), so the old ID failed KernelSU Manager/`ksud module install`.
- Module now installs and updates normally through KernelSU Next.

## 1.2
- Fixed `cfg80211_ops` ABI layout mismatch with LH8n vendor `cfg80211.ko`: driver now compiled with `CONFIG_NL80211_TESTMODE` so `mgmt_tx`, `set_power_mgmt`, `get_channel`, `set_mac_acl` and other callbacks land at the correct offsets.
- Eliminates `wiphy_new_nm()` WARN_ON stack traces for `start_p2p_device`/`remain_on_channel` on adapter probe, unbind/bind and reload.
- Verified on LH8n: scan, monitor mode + set freq, power save, survey dump and unbind/bind cycle with zero dmesg warnings.

## 1.1
- Fixed kernel panic on USB Wi-Fi adapter disconnect / `rmmod 88XXau`: kill RX and TX tasklets in `rtw_dev_unload()` after cancelling URBs, before freeing `sta_info`/driver state (use-after-free in `rtw_is_list_empty`).
- Verified on LH8n with repeated unbind/bind cycles and scans; module CRCs and CFI types match running kernel `5.10.252-SuiKernel-master-KSUN+`.

## 1.0
- Auto-load 88XXau.ko for RTL8812AU/RTL8811AU USB adapters on LH8n.
- CFI-safe build for 5.10.252-SuiKernel-master-KSUN+.
- Fixed xmit tasklet signature (CFI crash on scan/TX).
- Fixed cfg80211_ops layout mismatch with vendor cfg80211 (NL80211_TESTMODE), preventing `nl80211_dump_survey` CFI panic.
- Built with vendor cfg80211/mac80211 symvers and kernel-matching CRCs.
