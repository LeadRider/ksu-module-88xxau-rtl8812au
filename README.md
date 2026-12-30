# KernelSU Module: RTL8812AU Auto-load

![LeadRider RTL8812AU Banner](https://raw.githubusercontent.com/LeadRider/ksu-module-88xxau-rtl8812au/main/banner.jpg)

KernelSU-Next module for **TECNO POVA 5 Pro 5G (LH8n)** that auto-loads `88XXau.ko` for RTL8811AU/RTL8812AU USB Wi‑Fi adapters (NetHunter/monitor mode).

## Module ID
- `ksu-88xxau-rtl8812au` (valid KernelSU module ID)

## Target
- Device: TECNO POVA 5 Pro 5G (LH8n, MT6833)
- Kernel: `5.10.252-SuiKernel-master-KSUN+`
- KernelSU: KernelSU-Next

## Install
Install ZIP via KernelSU-Next Manager, or place this repo contents as `/data/adb/modules/88xxau-rtl8812au/`.

## Notes
- Ops table matches vendor cfg80211 built with `CONFIG_NL80211_TESTMODE=y` (no `wiphy_new_nm` WARN_ON splats).
- Driver is built for the running vendor-compatible CFI kernel ABI (vendor cfg80211/mac80211 symvers + vendor cfg80211_ops layout).
- Includes tasklet CFI fix, dump_survey cfg80211_ops layout fix, and RX/TX tasklet teardown fix for USB disconnect.

## Source
- Kernel/driver source: https://github.com/LeadRider/android_kernel_tecno_lh8n_5.10_nethunter
- Driver: `drivers/net/wireless/rtl8821au`

## Files
- `module.prop` — KSU module metadata
- `service.sh` — loads module on boot
- `88XXau.ko` — prebuilt driver (arm64, matching kernel vermagic)
