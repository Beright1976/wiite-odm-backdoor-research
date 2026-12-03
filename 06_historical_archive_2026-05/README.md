# Historical Research Archive (May–June 2026, Commit `6610599`)

This directory preserves the original May–June 2026 security reports from the initial phase of the C17S investigation (rooted research specimen #1, prior to acquisition of the untouched factory-state specimen #2 and the November 2026 CISA `CASE#550402` disclosures).

Per this project's evidentiary discipline, historical records are **preserved intact rather than silently erased**, and every refinement or correction established by subsequent factory-image and live-capture verification is explicitly reconciled below.

## Authoritative Status

> **Do not cite files in this directory as the current controlling disclosure.** Use [`01_cisa_disclosure/`](../01_cisa_disclosure/), [`02_technical_findings/`](../02_technical_findings/), and [`03_network_and_runtime_captures/`](../03_network_and_runtime_captures/) for the factory-verified November–December 2026 baseline.

## Reconciliation Matrix: Historical (May–June 2026) vs. Verified Factory Baseline (Oct–Dec 2026)

| Subject | Historical May–June 2026 Assertion | Verified Oct–Dec 2026 Disposition | Controlling Reference |
|---|---|---|---|
| **Upstream Supply Chain** | Topwise / Wiite / Linswear conflated as primary ODM/BSP author | Refined: **Shenzhen Wiite Intelligent Technology Co., Ltd.** identified as board/BSP/firmware designer; **Shenzhen Topwise Communication Co., Ltd.** as contracted board manufacturer; **LOKMAT** as retail brand | [Upstream Supplier Attribution](../04_supply_chain_and_iocs/UPSTREAM_SUPPLIER_ATTRIBUTION.md) |
| **Coprocessor Silicon** | Identified as physical Nordic `nRF52832` | **Corrected:** Physical coprocessor corroborated as **PixArt `PAR2802`** via `187_187.bin`, Cortex-M vector table, `CONFIG_SENSORS_WIITE_CORP_PIX_MCU=y`, and bound I2C `4-0050`; retained `NRF_REG_USER_COMMAND` / `[TWIS]` strings preserved as affirmative evidence of cross-hardware BSP code reuse | [Coprocessor Domain (`PAR2802`)](../02_technical_findings/10_coprocessor_domain_par2802.md) |
| **`Stopwatch.apk` (`MyService` & `installApp`)** | Characterized as arbitrary UID-1000 remote shell dispatcher and direct silent APK installer | **Narrowed & Precisely Verified:** Confirmed platform-signed (public AOSP key), UID 1000, `debuggable="true"` (`DEBUG_ENABLE_JDWP`), permissionless exported `MyService`, root-path `FileProvider`, `BroadcastQueue` exemption, and bundled `AndroidUtilCode` (`ShellUtils`, etc.); `MyService$MsgBinder` is a local Binder without an external command dispatcher, and direct-call trace did not link `ShellUtils` to Stopwatch UI/boot entry points | [Stopwatch Capability Disclosure](../02_technical_findings/07_stopwatch_privileged_utility.md) |
| **`WearDevicemsg.apk` Endpoints & Loader** | Reported zero statically recoverable server endpoints; broad claims of automatic IMEI/BSSID upload | **Strengthened & Calibrated:** All 8 XOR-obfuscated endpoints decoded (`dcsdkos.dc16888888.com/sdkbin`, `/reportcompbin`, `100ulife.com`); full `DexClassLoader` (`com.sun.galaxy.lib.OceanInit`, `letu.jar`, MD5-only check) and empty `X509TrustManager` (HTTPS POST) proved; live DNS + TLS SNI beaconing to `dcsdkos.dc16888888.com` captured Nov 26 | [WearDevicemsg Disclosure](../02_technical_findings/06_weardevicemsg_sdk_and_loader.md) |
| **`AdupsFota` UID** | Described as inheriting system UID 1000 | **Corrected & Corroborated Live:** Platform-signed `priv-app` running as distinct **UID `10041`** (`platform_app`), explicitly protected by `WearCleanTaskPro`; live Nov 25 capture directly attributes PID `2029` / fd `60` bidirectional TLS traffic to `fota5p.adups.com` (`119.28.184.101:443`) | [AdupsFota Dossier](../02_technical_findings/08_adupsfota_update_and_c2.md) |
| **Dynamic Network Analysis** | Listed as `Pending` | **Completed:** Controlled Nov 19 factory first-boot capture (`www.weitetech.cn/version/check.xml` with 2 other models + 8 other builds) and 40-hour Nov 24–26 AP + device PCAP / socket / logcat capture completed | [Network & Runtime Captures](../03_network_and_runtime_captures/README.md) |
| **Hardware Provisioning, Public Signing Keys, Factory SELinux Init, Verizon RSU** | Not yet established or incomplete | **Newly Proven on Factory Specimen #2:** BROM `target_config = 0x0` + zero eFuses; 51/51 UID-1000 & 109/127 APKs signed with public AOSP keys (`platform.pk8` / `testkey.pk8`); AArch64 `security_setenforce(0)` in factory `/system/bin/init`; 13-artifact Verizon RSU + multi-carrier `libmtk-rilop.so` stack | [`02_technical_findings/`](../02_technical_findings/README.md) |

## Preserved Files

- `ORIGINAL_README_2026-05.md` — Repository README as of commit `6610599`
- `adupsfota_analysis.md` — Initial May 12, 2026 AdupsFota static analysis
- `combined_threat_assessment.md` — Initial May 2026 dual-agent threat assessment
- `stopwatch_apk_analysis.md` — Initial April/May 2026 Stopwatch analysis
- `SUPPLEMENTAL_FINDINGS_2026_05_25.md` — May 25, 2026 supplemental findings
- `VERIFIED_THREAT_ASSESSMENT_2026_05_25.md` — May 25, 2026 threat assessment
- `vulnerability_report.md` — Initial May 2026 vulnerability report
- `weardevicemsg_apk_analysis.md` — Initial June 9, 2026 WearDevicemsg report
