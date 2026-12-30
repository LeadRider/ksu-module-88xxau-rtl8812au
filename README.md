# KernelSU Module: RTL8812AU Auto-load

![LeadRider RTL8812AU Banner](https://raw.githubusercontent.com/LeadRider/ksu-module-88xxau-rtl8812au/main/banner.jpg)

<p align="center">
  <strong>KernelSU-Next module for the TECNO POVA 5 Pro 5G (LH8n)</strong><br>
  Automatic loading of the Realtek <code>88XXau</code> USB Wi-Fi driver.
</p>

<p align="center">
  <a href="https://github.com/LeadRider/ksu-module-88xxau-rtl8812au/releases/latest"><img src="https://img.shields.io/github/v/release/LeadRider/ksu-module-88xxau-rtl8812au?style=for-the-badge&color=7c3aed" alt="Latest release"></a>
  <a href="https://github.com/LeadRider/ksu-module-88xxau-rtl8812au/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-GPL--2.0-blue?style=for-the-badge" alt="GPL-2.0 license"></a>
  <a href="https://github.com/LeadRider/ksu-module-88xxau-rtl8812au/releases"><img src="https://img.shields.io/github/downloads/LeadRider/ksu-module-88xxau-rtl8812au/total?style=for-the-badge" alt="Downloads"></a>
</p>

## Overview

This module installs and automatically loads the prebuilt `88XXau.ko` kernel driver for supported RTL8811AU/RTL8812AU USB Wi-Fi adapters.

It is intended for the LH8n NetHunter setup and the matching vendor-compatible kernel ABI. The module does not install a Wi-Fi userspace suite; it provides the kernel driver only.

## Compatibility

| Component | Target |
|---|---|
| Device | TECNO POVA 5 Pro 5G (LH8n) |
| SoC | MediaTek Dimensity 6080 (MT6833) |
| Architecture | ARM64 / aarch64 |
| Kernel | `5.10.252-SuiKernel-master-KSUN+` |
| Root solution | KernelSU-Next |
| Driver module | `88XXau.ko` |
| Driver source directory | `drivers/net/wireless/rtl8821au` |

> [!WARNING]
> **Kernel-specific build.** The included `88XXau.ko` was built for the kernel and vendor ABI listed above, including its cfg80211/mac80211 symbol versions, CFI types and `cfg80211_ops` layout. A matching `uname -r` string alone does not guarantee ABI compatibility. Do not install this binary on another device or kernel build unless its ABI has been verified.

### Adapter support

The driver targets supported USB adapters based on the Realtek RTL8811AU/RTL8812AU family. Exact support depends on the adapter's chipset revision and USB ID; the marketing name printed on a dongle is not enough to establish compatibility.

## Installation

1. Confirm that the phone is running the compatible kernel shown above and has KernelSU-Next installed.
2. Download **[the latest module ZIP](https://github.com/LeadRider/ksu-module-88xxau-rtl8812au/releases/latest)**.
3. Open KernelSU-Next Manager.
4. Install the ZIP from the module installation screen.
5. Reboot the phone.

The module is packaged for installation through KernelSU-Next Manager. For a manual installation, place the module files in:

```text
/data/adb/modules/ksu-88xxau-rtl8812au/
```

Keep the module files together, including `module.prop` and `88XXau.ko`, and ensure the scripts are executable.

## How it works

The module contains two boot scripts:

- `post-fs-data.sh` - attempts to load `88XXau.ko` during the post-fs-data stage.
- `service.sh` - waits briefly, checks whether the driver is already loaded, and attempts a fallback load if needed.

Both scripts check `lsmod` first to avoid loading the driver twice. The driver is loaded with `insmod`; it is not renamed, avoiding a conflict with the phone's built-in MediaTek Wi-Fi interface.

## Verified fixes and testing

The driver build includes LH8n-specific compatibility and stability fixes documented in [CHANGELOG.md](CHANGELOG.md):

- **cfg80211 ABI layout:** compiled with `CONFIG_NL80211_TESTMODE` to match the vendor cfg80211 layout and avoid callback-offset mismatches.
- **CFI/tasklet compatibility:** corrected the transmit tasklet function signature and aligned the build with the running kernel's CFI types and symbol CRCs.
- **USB disconnect cleanup:** RX/TX tasklets are stopped during device teardown to prevent a use-after-free when the adapter is disconnected or the driver is unloaded.

The v1.2 changelog records verification on LH8n for scanning, monitor mode with frequency selection, power-save operations, survey dumps, and repeated USB unbind/bind cycles without the reported cfg80211 warnings.

## Troubleshooting

If the adapter is not detected:

1. Confirm that the adapter is actually based on a supported RTL8811AU/RTL8812AU variant.
2. Check that the module is enabled in KernelSU-Next and reboot after installation.
3. Check whether the driver loaded:

   ```sh
   su -c 'lsmod | grep -i 88XXau'
   ```

4. Check the kernel log for load or USB probe errors:

   ```sh
   su -c 'dmesg | grep -iE "88XXau|8812|cfg80211|firmware"'
   ```

5. Confirm the running kernel:

   ```sh
   uname -r
   ```

If `insmod` fails, capture the relevant kernel log rather than trying to force-load a driver built for a different ABI.

## Repository contents

| File | Purpose |
|---|---|
| `module.prop` | KernelSU module metadata, version and update URL |
| `post-fs-data.sh` | Early boot driver load |
| `service.sh` | Delayed fallback load |
| `88XXau.ko` | Prebuilt ARM64 kernel driver |
| `update.json` | KernelSU-compatible update metadata |
| `CHANGELOG.md` | Version history and recorded fixes |
| `banner.jpg` | Repository banner |
| `LICENSE` | License information |

## Source

- **Kernel and driver source:** [LeadRider/android_kernel_tecno_lh8n_5.10_nethunter](https://github.com/LeadRider/android_kernel_tecno_lh8n_5.10_nethunter)
- **Driver directory:** `drivers/net/wireless/rtl8821au`
- **Releases:** [GitHub Releases](https://github.com/LeadRider/ksu-module-88xxau-rtl8812au/releases)
- **Changelog:** [CHANGELOG.md](CHANGELOG.md)

## License

This project is distributed under **GNU General Public License v2.0 (GPL-2.0)**. See [LICENSE](LICENSE).
