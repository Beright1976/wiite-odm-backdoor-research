# Upstream Supply Chain, BSP Lineage & Actionable IOCs

The core strategic finding of `CASE#550402` is that retail branding (`LOKMAT APPLLP 5 MAX`) is an inadequate security boundary. The compromised trust anchors, framework hooks, remote configuration endpoints, and privileged agents reside inside a reusable upstream board and firmware solution maintained by **Shenzhen Wiite Intelligent Technology Co., Ltd.**, manufactured under contract by **Shenzhen Topwise Communication Co., Ltd.**, and distributed white-label across downstream brands and multi-generation product lines.

## Contents

| Document | Scope |
|---|---|
| [`UPSTREAM_SUPPLIER_ATTRIBUTION.md`](UPSTREAM_SUPPLIER_ATTRIBUTION.md) | Corporate identities (`Wiite`, `Topwise`, `LOKMAT`), direct firmware provenance (`wiiteer6762_10.0`, `dengjun@wtsv`, preloader paths), and indexed public testimony documenting multi-brand / multi-generation (Android 7.1.1–15) shared PCBA and unified Git BSP reuse |
| [`BSP_LINEAGE_AND_NEGATIVE_HARDWARE.md`](BSP_LINEAGE_AND_NEGATIVE_HARDWARE.md) | Complete verbatim 50-entry Master Negative Hardware / BSP Ghost Register (`S12-NEG-001`–`S12-NEG-050`) demonstrating cross-silicon (`SPRD`, `MT6753`, `Mali`, `Nordic`), phone-class, carrier-RSU, and industrial/terminal BSP ancestry |
| [`IOCS_AND_DETECTION_SIGNATURES.md`](IOCS_AND_DETECTION_SIGNATURES.md) | Actionable network, cryptographic, firmware, framework, and APK Indicators of Compromise (IOCs) plus ready-to-run audit commands for scanning other Android/MTK devices and enterprise networks |
