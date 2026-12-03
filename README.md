# Wiite / C17S ODM Security Research & Supply-Chain Disclosure
### Full-Stack Hardware, Firmware, Framework, Network & Supply-Chain Forensic Investigation (`CISA CASE#550402`)

**Lead Researcher:** Albert Pittman (`beright1976`)  
**Confirmed Reference Target:** LOKMAT APPLLP 5 MAX (`C17S` / `WP_C17S_PIX_TFT_D4`) — MediaTek `MT6762V/WB` (`0x766`) silicon on `MT6765` BSP, Android 10 (API 29), Kernel `4.9.190+`  
**Coordinated Disclosure:** CISA VINCE-NT **`CASE#550402`** (Created `2026-10-16` · Est. Public `2026-11-30` · Related CVE Request Ref `2025814`)  
**Listed Suppliers (Unresponsive Across 45-Day Coordination Window):** LOKMAT Technology · Shenzhen Topwise Communication Co., Ltd. · Shenzhen Wiite Intelligent Technology Co., Ltd.  
**Live Machine-Searchable Digital Twin & SPDX 2.3.1 SBOM:** [`Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline) (`v1.0.0-cisa-baseline`, commit `cc54ea6b3ccf122f98ce89a99cbaaacc0119436d`)

---

## Executive Summary

This repository presents a **complete, end-to-end forensic security investigation and coordinated vulnerability disclosure** of a commercially distributed, cellular-capable Android computing platform — the **LOKMAT APPLLP 5 MAX (`C17S`)** — built on an upstream board and Board Support Package (BSP) supplied by **Shenzhen Wiite Intelligent Technology Co., Ltd.** and contract-manufactured by **Shenzhen Topwise Communication Co., Ltd.**

Every foundational trust boundary in the shipped factory firmware is compromised or bypassed:

- **Hardware Silicon (`0x766`):** Shipped from the factory with **all five MediaTek BROM security controls disabled** (`GET_TARGET_CONFIG = 0x0`: SBC, SLA, DAA, memory-read auth, memory-write auth) and an **unprovisioned eFuse public-key hash** (`0x11C50090–0x11C500BF` all zero).
- **Cryptographic Storage Facade:** Pure-software Keymaster 4.0 (`libpuresoftkeymasterdevice.so` -> ODM-modified `libcrypto.so`, zero hardware TEE in the FBE key path), active `/metadata` redirected to `md_udc` (p10) while nominal `metadata` (p11) sits empty, UI-only face unlock, and default empty FBE credential wrapping.
- **Publicly Forgeable Platform & OTA Trust Anchors:** Byte-for-byte (`cmp`) proof that **51/51** `android.uid.system` (UID 1000) APKs, **93/127** platform-signed APKs, **109/127** total APKs, and `/system/etc/security/otacerts.zip` use **Google's publicly published AOSP test keys** (`platform.pk8` and `testkey.pk8` verified by OpenSSL round-trip).
- **Factory SELinux Global Permissive Subversion:** While factory `precompiled_sepolicy` declares `Permissive Types: 0`, factory `/system/bin/init` contains verified AArch64 machine code (`0x6B1E8–0x6B1FC`) calling `security_getenforce()` and issuing **`security_setenforce(0)`** whenever enforcing mode is active.
- **Framework-Embedded Remote Control & Identity Spoofing:** `NewNetworkTimeUpdateService` inside `services.jar` polls **`http://www.weitetech.cn/version/check.xml`** over unencrypted, unauthenticated HTTP to dispatch privileged **`PowerManager.reboot("reboot")`** (Handler `99` / `0x63`) and remotely write `persist.fingerprint.gms` and `persist.sys.pay_info`, paired with an explicit `ZygoteConnection` spoofing branch targeting `com.eg.android.AlipayGphone`. Captured live on factory first boot (Nov 19) and again seven days later (Nov 26), returning a byte-identical 617-byte XML response actively listing **2 other device models (`QG`, `X390`) and 8 other firmware builds**.
- **Privileged ODM Control Plane & Active External Infrastructure:** `Configuration.isSpecialApp()` (`"com.wiite."` substring check without certificate validation), `WiitePackageManagerUtil.slientGrantRuntimePermission()` + AppOp `66`, `WearCleanTaskPro` unkillable exemptions (`com.wiite.*` + `com.adups.fota`), **UID-1000 `WearDevicemsg`** embedding the `com.nasa` SDK (`WIITE001001`) with remote `DexClassLoader` (`OceanInit` / `letu.jar`), empty `X509TrustManager`, `chmod 777` `.honor`, and live Nov 26 DNS/TLS SNI beaconing to `dcsdkos.dc16888888.com` (publicly associated with Vo1d/Mzmess/BadBox infrastructure); plus live Nov 25 process-to-socket attribution of **`com.adups.fota`** (`PID 2029`, `UID 10041`, `fd 60`) exchanging bidirectional encrypted TLS application data with `fota5p.adups.com` (`119.28.184.101:443`).
- **Non-Carrier Verizon RSU / Multi-Carrier Modem Control & Independent Coprocessor:** A 13-artifact Verizon Remote SIM Lock stack compiled directly against `vendor.mediatek.hardware.mtkradioex@1.0.so` (`SubsidyLockAdaptation` -> `AT+ESLBLOB`) alongside `libmtk-rilop.so` (mapped live in `mtkfusionrild` `PID 5206`) carrying Verizon/AT&T/KDDI/T-Mobile RSU handlers on a `ro.carrier=unknown` retail device; plus an independent **PixArt `PAR2802`** coprocessor (retaining Nordic `NRF_REG_USER_COMMAND` / `[TWIS]` code reuse) bridged to UID-1000 `com.wiite.devicedaemon:communication` over world-writable `/dev/ttyS1` (`0666`).

> **Evidentiary Framing:** This research establishes a **malicious-capable, surveillance-capable privileged ODM control plane** and a **systemic upstream firmware supply-chain failure**. In strict accordance with forensic standards, every dossier separates **established capability and observed runtime behavior** from unproven operator intent, attribution, or unexamined downstream device populations.

---

## Full-Stack Trust Collapse Architecture

```text
┌──────────────────────────────────────────────────────────────────────────────┐
│ LAYER 6 — NETWORK & REMOTE CONTROL INFRASTRUCTURE (CAPTURED LIVE)            │
│ • http://www.weitetech.cn/version/check.xml (47.83.14.42:80, plain HTTP)     │
│   └─ 2 models + 8 builds targeted · Handler 99 reboot · remote prop writes   │
│ • https://fota5p.adups.com (119.28.184.101:443) ← PID 2029 com.adups.fota    │
│ • https://dcsdkos.dc16888888.com (10-IP pool)   ← com.nasa SDK (WearDevicemsg)│
├──────────────────────────────────────────────────────────────────────────────┤
│ LAYER 5 — PRIVILEGED APPLICATIONS & CARRIER / COPROCESSOR BRIDGES            │
│ • 51 UID-1000 (android.uid.system) APKs (41 Wear*/Stopwatch)                 │
│ • WearDevicemsg (UID 1000, debuggable): DexClassLoader + empty TrustManager  │
│ • Stopwatch (UID 1000, debuggable): JDWP + exported MyService + root FileProv│
│ • AdupsFota (UID 10041 priv-app): bound FCM push + hardcoded unkillable      │
│ • Verizon RSU + libmtk-rilop.so (mapped live in mtkfusionrild PID 5206)      │
│ • PixArt PAR2802 MCU (187_187.bin) ↔ UID 1000 devicedaemon ↔ /dev/ttyS1 0666 │
├──────────────────────────────────────────────────────────────────────────────┤
│ LAYER 4 — ANDROID FRAMEWORK SUBVERSION (services.jar & framework.jar)        │
│ • NewNetworkTimeUpdateService → plain-HTTP check.xml → PowerManager.reboot() │
│ • ZygoteConnection → com.eg.android.AlipayGphone BRAND/MODEL spoofing        │
│ • Configuration.isSpecialApp("com.wiite.") → no cert check → BroadcastQueue  │
│ • WiitePackageManagerUtil.slientGrantRuntimePermission() + AppOp 66          │
│ • WearCleanTaskPro (AbSharedUtil.isInsideApp) → shields Wiite + AdupsFota    │
├──────────────────────────────────────────────────────────────────────────────┤
│ LAYER 3 — MANDATORY ACCESS CONTROL & SIGNING TRUST ANCHORS (FACTORY IMAGES)  │
│ • Factory /system/bin/init (0x6B1E8): if enforcing → security_setenforce(0)  │
│ • 51/51 UID-1000 & 93/127 APKs signed with PUBLIC AOSP platform.pk8          │
│ • /system/etc/security/otacerts.zip trusts PUBLIC AOSP testkey.pk8           │
├──────────────────────────────────────────────────────────────────────────────┤
│ LAYER 2 — BOOT CHAIN, STORAGE & CRYPTOGRAPHIC FACADE                         │
│ • Pure-software Keymaster 4.0 (libpuresoftkeymasterdevice.so, zero TEE FBE)  │
│ • Decoy /metadata (p11) empty; active FBE keys on md_udc (p10), empty cred   │
│ • LK AVB rollback callbacks return 0 / succeed without persistent write      │
├──────────────────────────────────────────────────────────────────────────────┤
│ LAYER 1 — HARDWARE SILICON ROOT OF TRUST (FACTORY SPECIMEN #2 BROM / eFUSE)  │
│ • MT6762V/WB (0x766): GET_TARGET_CONFIG = 0x0 (SBC=0 SLA=0 DAA=0 RD=0 WR=0)  │
│ • EFUSEC 0x11C50060 bit 1 = 0 · Public key hash 0x11C50090–0xBF = ALL ZERO   │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## Findings Matrix

| # | Security Domain | Controlling Dossier | Reproducible Evidence |
|:-:|:---|:---|:---|
| **01** | Hardware BROM & eFuse Provisioning | [`01_hardware_brom_efuse_provisioning.md`](02_technical_findings/01_hardware_brom_efuse_provisioning.md) | 3 independent BROM `GET_TARGET_CONFIG = 0x0` reads, EFUSEC `0x11C50060` / `0x90–0xBF` + `0x11C50040` positive controls |
| **02** | FBE Cryptographic Facade & Decoy Metadata | [`02_fbe_cryptographic_facade_whitepaper.md`](02_technical_findings/02_fbe_cryptographic_facade_whitepaper.md) | Live `/proc/PID/maps`, `libpuresoftkeymasterdevice.so`, `md_udc` vs `metadata`, `locksettings.db` analysis |
| **03** | Public AOSP Platform & OTA Signing Keys | [`03_public_aosp_signing_keys/C17S_FACTORY_SIGNING_EVIDENCE.md`](02_technical_findings/03_public_aosp_signing_keys/C17S_FACTORY_SIGNING_EVIDENCE.md) | Complete 143-file proof archive, `extract_apk_signing_cert.py`, 101 extracted DER certs, OpenSSL round-trip sigs |
| **04** | Factory SELinux Global Permissive `init` | [`04_factory_selinux_permissive_init.md`](02_technical_findings/04_factory_selinux_permissive_init.md) | `seinfo` (`Permissive Types: 0`), `debugfs` inode 313, AArch64 PLT relocations & raw opcode bytes (`0x6B1E8–0x6B1FC`) |
| **05** | Framework Remote Reboot, Spoofing & Control Plane | [`05_framework_remote_control_and_spoofing.md`](02_technical_findings/05_framework_remote_control_and_spoofing.md) | Nov 19 & Nov 26 `weitetech_transactions.pcap`, 617-byte `check.xml`, factory Java + smali excerpts |
| **06** | `WearDevicemsg` (`com.nasa` SDK & `DexClassLoader`) | [`06_weardevicemsg_sdk_and_loader.md`](02_technical_findings/06_weardevicemsg_sdk_and_loader.md) | `decoded_constants.txt`, Nov 26 `dcsdkos_transactions.pcap` (604 pkts), live UID-1000 `UploadingService` |
| **07** | `Stopwatch` Privileged Utility & Debug Surface | [`07_stopwatch_privileged_utility.md`](02_technical_findings/07_stopwatch_privileged_utility.md) | Factory APK v2 signature proof, `DEBUG_ENABLE_JDWP` launch path, 40,892-method direct-call audit |
| **08** | `AdupsFota` Update, FCM C2 & Live TLS Attribution | [`08_adupsfota_update_and_c2.md`](02_technical_findings/08_adupsfota_update_and_c2.md) | Nov 24–26 `adups_transactions.pcap`, 215 `ss` snapshots (`PID 2029`, `UID 10041`, `fd 60`), `logcat`, bound `FcmService` |
| **09** | Verizon RSU & Multi-Carrier MTK Subsidy-Lock | [`09_verizon_rsu_and_mtk_subsidylock.md`](02_technical_findings/09_verizon_rsu_and_mtk_subsidylock.md) | 13 hashed artifacts, APS2 `.rela.dyn` vtable decode (`0x5B0`), live `/proc/5206/maps` (`mtkfusionrild`) |
| **10** | Independent Coprocessor Domain (`PAR2802`) | [`10_coprocessor_domain_par2802.md`](02_technical_findings/10_coprocessor_domain_par2802.md) | `187_187.bin` vector table & string offsets, kernel config, live I2C `4-0050`, `/proc/2639/fd/52 -> /dev/ttyS1 (0666)` |

---

## Supply-Chain Scope & Regulatory Accountability

The confirmed C17S specimen is a single retail endpoint of a much broader upstream firmware ecosystem:

1. **Unified Upstream BSP:** Public testimony from Wiite technical collaborator `pablo11` ([`UPSTREAM_SUPPLIER_ATTRIBUTION.md`](04_supply_chain_and_iocs/UPSTREAM_SUPPLIER_ATTRIBUTION.md)) documents **Shenzhen Wiite** designing PCBAs and maintaining **one unified Git firmware tree** with customer-specific build configurations across brands including LOKMAT, Kospet, Lemfo, Zeblaze, Microwear, KingWear, Finow, Ticwris, and IQI — spanning **Android 7.1.1 through Android 15 (`C30`)**.
2. **Active Cross-Product Remote Infrastructure:** The live `http://www.weitetech.cn/version/check.xml` response captured on factory first boot (and confirmed unchanged 7 days later) explicitly targets **2 other models (`QG`, `X390`) and 8 other firmware builds** beyond the C17S.
3. **Multi-Sector BSP Ancestry:** The verbatim **50-entry Master Negative Hardware / BSP Ghost Register** ([`BSP_LINEAGE_AND_NEGATIVE_HARDWARE.md`](04_supply_chain_and_iocs/BSP_LINEAGE_AND_NEGATIVE_HARDWARE.md)) documents cross-silicon (`SPRD`, `MT6753`, `Mali`, `Nordic`), phone-class, carrier-RSU, and mobile-terminal/industrial remnants in a firmware ecosystem whose upstream board providers also supply POS, logistics, and industrial hardware.
4. **Vendor Non-Response:** Across the 45-day CISA `CASE#550402` coordination period, repeated CISA outreach to **LOKMAT**, **Topwise**, and **Wiite** yielded zero vendor participation. Establishing the true affected population across consumer and non-consumer sectors requires regulatory or interagency authority capable of compelling supplier release, signing, and distribution records.

---

## Repository Structure

```text
wiite-odm-backdoor-research/
├── README.md                              # Executive summary & full-stack navigation
├── LICENSE / LICENSE-DATA / NOTICE        # Dual license (Apache-2.0 code + CC-BY-4.0 data)
├── CITATION.cff                           # Machine-readable citation metadata
├── SHA256SUMS                             # Repo-wide integrity manifest
│
├── 01_cisa_disclosure/                    # Official CISA VINCE-NT CASE#550402 submission archive
├── 02_technical_findings/                 # 10 layer-by-layer forensic dossiers + signing proof suite
├── 03_network_and_runtime_captures/       # Filtered PCAPs, check.xml, socket/logcat proofs & code excerpts
├── 04_supply_chain_and_iocs/              # Supplier attribution, 50-entry BSP register & actionable IOCs
├── 05_methodology/                        # Chat-only human-gated forensic methodology & evidence rules
└── 06_historical_archive_2026-05/         # Preserved May–June 2026 reports with reconciliation table
```

---

## Specimen Provenance & Companion Repositories

This investigation enforces strict **witness separation** between:
- **Specimen #1 (Original Research Device):** Rooted/modified during initial TWRP and static/live research (May–Sept 2026); historical May–June findings preserved transparently in [`06_historical_archive_2026-05/`](06_historical_archive_2026-05/).
- **Specimen #2 (Preserved Factory-State Unit):** Acquired untouched before normal Android boot; source of all factory BROM/eFuse, signing-key, SELinux `system_init`, Verizon RSU, `WearDevicemsg`, `Stopwatch`, and Nov 19 first-Wi-Fi-boot findings, plus the Nov 24–26 research-state runtime/network capture.

| Companion Repository | Role |
|---|---|
| [`mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline) | **Full-Stack Forensic Digital Twin (`v1.0.0-cisa-baseline`)** — Hardware Twin, AOSP 10 backported SPDX 2.3.1 SBOM (978 pkgs / 5,839 files / 33,730 relationships), 9-domain Live Runtime Capture, NotebookLM bundle, and reproducible extraction scripts |
| [`mt6762-mt6765_C17S_platform_resources`](https://github.com/Beright1976/mt6762-mt6765_C17S_platform_resources) | Expanded platform research archive and historical database records |
| [`Lokmat5MAX_wiite-c17s_mt6765`](https://github.com/Beright1976/Lokmat5MAX_wiite-c17s_mt6765) | Separate TWRP 11 recovery device tree (100% automatic FBE decryption — origin of the cryptographic facade whitepaper) |
| [`twrp-build-protocol`](https://github.com/Beright1976/twrp-build-protocol) | Binary-forensics-first recovery build protocol for undocumented MediaTek devices |

---

## Methodology & Reproducibility

Every finding in this repository was produced by a single independent researcher using a **disciplined, human-gated chat-interface methodology** — without relying on autonomous agents or vendor source access. See [`05_methodology/`](05_methodology/README.md) for the complete methodology paper ([`AI_ASSISTED_FORENSIC_METHODOLOGY.md`](05_methodology/AI_ASSISTED_FORENSIC_METHODOLOGY.md)) and operational evidence ruleset ([`WORKFLOW_AND_EVIDENCE_RULES.md`](05_methodology/WORKFLOW_AND_EVIDENCE_RULES.md)).

To verify repository file integrity locally:

```bash
sha256sum --check --quiet SHA256SUMS
```

---

## License & Attribution

This repository uses the same dual-license model as the companion Digital Twin so both verification tooling and forensic research remain open with explicit attribution:

- **Scripts & Verification Tooling (`*.py`, `*.sh`):** Licensed under the **Apache License, Version 2.0** — see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE).
- **Security Disclosures, Forensic Dossiers, Filtered Captures, IOCs & Documentation:** Licensed under the **Creative Commons Attribution 4.0 International License (CC BY 4.0)** — see [`LICENSE-DATA`](LICENSE-DATA).
- **Citation:** See [`CITATION.cff`](CITATION.cff) (or click **Cite this repository** on GitHub).
