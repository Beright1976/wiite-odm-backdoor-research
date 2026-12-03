# Forensic Methodology & Reproducibility Doctrine

This entire full-stack security investigation — spanning MediaTek BROM/eFuse register reads, AArch64 `/system/bin/init` disassembly, cryptographic byte-proof of AOSP platform/OTA signing keys, Android framework and Dalvik/smali reverse engineering, multi-carrier RIL/HAL vtable resolution, PixArt `PAR2802` MCU binary analysis, controlled AP/device network captures, an AOSP 10 backported SPDX 2.3.1 SBOM, and CISA `CASE#550402` coordinated disclosure — was conducted by a single independent researcher (**Albert Pittman / `beright1976`**) using a **strictly human-gated, chat-interface workflow**.

## Why the Methodology Matters to Security Analysts

Modern LLM-assisted research frequently fails on obscure, ODM-modified embedded systems because autonomous tooling and unconstrained models normalize anomalies, substitute generic Android expectations for physical device truth, and silently drift across sessions.

The two documents in this directory codify the exact countermeasures that prevented those failure modes:

| Document | Purpose |
|---|---|
| [`AI_ASSISTED_FORENSIC_METHODOLOGY.md`](AI_ASSISTED_FORENSIC_METHODOLOGY.md) | Formal methodology paper detailing stratified witness authority, witness separation, contradiction preservation, forced rediscovery, multi-model cross-verification, target-based closure logs, and catalogued AI failure modes |
| [`WORKFLOW_AND_EVIDENCE_RULES.md`](WORKFLOW_AND_EVIDENCE_RULES.md) | Operational ruleset governing evidence gates, ADB/root shell quoting discipline, symlink/inode verification, stop conditions, data-only digital twin doctrine, and strict severity framing (`malicious-capable architecture` vs. unproven intent) |

## Reproducible Companion Tooling

To run the exact same hardware, SPDX 2.3.1 SBOM, and 9-domain live software extraction pipelines against another Android 10 device (including any suspected Wiite/MTK white-label product), see the companion repository:
- [`Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline) (`v1.0.0-cisa-baseline`)
