## 1.2
- Fixed CFI crash on `nl80211_dump_survey` (`rdev_dump_survey -> __cfi_check_fail [88XXau]`) caused by cfg80211_ops layout mismatch with vendor cfg80211 (NL80211_TESTMODE).
- Rebuilt 88XXau.ko against vendor cfg80211/mac80211 symvers and vendor-compatible cfg80211_ops layout; CRCs matched to running kernel.
- Verified on LH8n: survey dump + scan OK, no CFI panic.

## 1.1
- CFI-safe 88XXau build for 5.10.252-SuiKernel-master-KSUN+ (LH8n, MT6833).
- Fixed xmit tasklet signature (CFI crash on scan/TX).
- Added homepage/support/updateJson metadata.
