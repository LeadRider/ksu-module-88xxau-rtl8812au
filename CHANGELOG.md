## 1.0
- Auto-load 88XXau.ko for RTL8812AU/RTL8811AU USB adapters on LH8n.
- CFI-safe build for 5.10.252-SuiKernel-master-KSUN+.
- Fixed xmit tasklet signature (CFI crash on scan/TX).
- Fixed cfg80211_ops layout mismatch with vendor cfg80211 (NL80211_TESTMODE), preventing `nl80211_dump_survey` CFI panic.
- Built with vendor cfg80211/mac80211 symvers and kernel-matching CRCs.
