# CISA Coordinated Vulnerability Disclosure Record — `CASE#550402`

This directory contains the complete, unredacted disclosure texts submitted to the Cybersecurity and Infrastructure Security Agency (CISA) through VINCE-NT under **`CASE#550402 — LOKMAT APPLLP 5 MAX (C17S)`**.

## Case Metadata

| Field | Recorded Value |
|---|---|
| **Case Identifier** | `CASE#550402` (CISA VINCE-NT) |
| **Title** | `LOKMAT APPLLP 5 MAX (C17S)` |
| **Related CVE Request Reference** | `2025814` *(pending assignment; not yet an assigned CVE ID)* |
| **Reporter** | Albert Pittman (`beright1976`) |
| **Coordinator** | CISA |
| **Date Created** | `2026-10-16 17:03:17` |
| **Estimated Public Date** | `2026-11-30` *(45-day coordination window elapsed)* |
| **Case Participants** | Albert Pittman (Reporter), CISA (Coordinator), LOKMAT Technology, Shenzhen Topwise Communication Co., Shenzhen Wiite Intelligent Technology Co. |
| **Vendor Response Status** | Repeated CISA outreach to all listed suppliers (LOKMAT, Topwise, Wiite) received **no response** throughout the documented coordination period |
| **Companion Forensic Digital Twin** | [`mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline) (`v1.0.0-cisa-baseline`, commit `cc54ea6b3ccf122f98ce89a99cbaaacc0119436d`) |

## Coordination Timeline & Document Index

| Date | Document | Scope |
|---|---|---|
| **2026-10-16 – 10-27** | [`PRIMARY_CISA_SUBMISSION.md`](PRIMARY_CISA_SUBMISSION.md) | Primary Wiite/C17S BSP supply-chain security report covering framework classification, `WearCleanTaskPro` exemptions, `WiitePackageManagerUtil`, UID-1000 privileged set, `WearDevicemsg`, `Stopwatch`, `AdupsFota`, and hardware-control exposure |
| **2026-10-28** | Technical Disclosures Uploaded to Case Files | Individual factory-state disclosures for [eFuse/BROM](../02_technical_findings/01_hardware_brom_efuse_provisioning.md), [SELinux init](../02_technical_findings/04_factory_selinux_permissive_init.md), [Verizon RSU / MTK subsidy-lock](../02_technical_findings/09_verizon_rsu_and_mtk_subsidylock.md), [Stopwatch](../02_technical_findings/07_stopwatch_privileged_utility.md), and [WearDevicemsg](../02_technical_findings/06_weardevicemsg_sdk_and_loader.md) |
| **2026-11-01 – 11-11** | [`UPSTREAM_SUPPLIER_ADDITION_REQUEST.md`](UPSTREAM_SUPPLIER_ADDITION_REQUEST.md) | Formal request to add **Shenzhen Wiite Intelligent Technology Co., Ltd.** (upstream board/BSP/firmware developer) and **Shenzhen Topwise Communication Co., Ltd.** (contracted board manufacturer) as supplier participants — both subsequently added by CISA |
| **2026-11-07** | [`PLATFORM_KEY_SUPPLEMENTAL_REPORT_2026-11-07.md`](PLATFORM_KEY_SUPPLEMENTAL_REPORT_2026-11-07.md) | Supplemental finding proving byte-for-byte that all 51/51 UID-1000 APKs, 93/127 platform-signed APKs, 109/127 total APKs, and `otacerts.zip` use Google's publicly published AOSP test keys (`platform.pk8` / `testkey.pk8`), backed by reproducible proof package in [`02_technical_findings/03_public_aosp_signing_keys/`](../02_technical_findings/03_public_aosp_signing_keys/) |
| **2026-11-20** | [`MULTI_PARTY_ESCALATION_REQUEST_2026-11-20.md`](MULTI_PARTY_ESCALATION_REQUEST_2026-11-20.md) | Request for expanded supply-chain investigation and Multi-Party CVD following live Nov 19 factory first-boot capture of `http://www.weitetech.cn/version/check.xml` targeting 2 additional models and 8 additional builds |
| **2026-11-30** | [`OPEN_BOUNDARY_AND_CLOSURE_REPORT_2026-11-30.md`](OPEN_BOUNDARY_AND_CLOSURE_REPORT_2026-11-30.md) | Exhaustive boundary verification register (`E01`–`E14`), including Nov 24–26 runtime/socket/TLS correlation, PixArt `PAR2802` corroboration, live `libmtk-rilop.so` mapping, and verbatim 50-entry negative-hardware/BSP-ghost register (`S12-NEG-001`–`S12-NEG-050`) |
| **2026-11-30** | [`CONSOLIDATED_DEVICE_AND_SUPPLY_CHAIN_CLAIM_2026-11-30.md`](CONSOLIDATED_DEVICE_AND_SUPPLY_CHAIN_CLAIM_2026-11-30.md) | **Controlling consolidated final disclosure** uniting all hardware, boot, cryptographic, signing, SELinux, framework, application, network, coprocessor, BSP-lineage, and regulatory accountability claims |

## Note on Path Sanitization

Local workstation path prefixes present in original submission working copies were replaced in place with symbolic placeholders (`ACQUISITION_HOME`, `ACQUISITION_MEDIA`) for public repository hygiene, matching the publication standard of [`mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline). All technical claims, hashes, offsets, packet frames, and evidence boundaries remain completely intact.
