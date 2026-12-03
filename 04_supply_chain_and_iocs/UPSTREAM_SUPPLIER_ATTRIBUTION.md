# Upstream Supplier Attribution & Multi-Brand Distribution Evidence

**Researcher:** Albert Pittman (`beright1976`)  
**CISA Case:** `CASE#550402`  
**Scope:** Upstream board/BSP/firmware supplier identification, direct firmware build provenance, and indexed public technical testimony

---

## 1. Supply-Chain Role Separation

Public technical records and direct firmware provenance distinguish three distinct supply-chain roles rather than conflating them under a single retail label:

```text
MediaTek (0x766 / MT6762 / MT6765 silicon & ALPS BSP)
   │
   ▼
Shenzhen Wiite Intelligent Technology Co., Ltd. (深圳市威特智能科技有限公司)
   ├── Known names / domains: Wiite, Wiiteer, Wiitee (www.wiiteer.com)
   ├── Play Store handles: Wiite Intelligent Technology Ltd., Coz-Wiite
   ├── Owned companion packages: com.wiiteer.wear, com.wiitetech.wear,
   │     com.wiitetech.wiiwatch, com.wiiteer.gaofit
   └── Role under investigation: C17S PIX board design, unified Git BSP,
         framework modifications, privileged apps, upstream firmware supply
   │
   ▼
Shenzhen Topwise Communication Co., Ltd.
   └── Role under investigation: Contracted board manufacturer (PCBA production
         and production-line security provisioning)
   │
   ▼
LOKMAT Technology & Downstream White-Label Retail Brands
   └── Commercial product distribution (e.g., LOKMAT APPLLP 5 MAX)
```

*Evidentiary boundary:* Contractual allocations of responsibility across Wiite, Topwise, and downstream brands can only be definitively established through supplier-held engineering, manufacturing, and distribution records — which all three CISA case participants failed to provide during the 45-day coordination window.

---

## 2. Direct Firmware & Binary Provenance (Extracted Factory C17S)

Recorded in factory `/system/build.prop`, preloader images (`boot0` and `boot1`), and the Hardware/Software Digital Twin:

| Layer | Identifier | Value |
|---|---|---|
| **Commercial Product** | Display ID | `APPLLP_5_MAX_LMT_WTC17S_EN_480_640_V1.5_20250613` |
| **Board / Product** | `ro.product.board` / `name` | `WP_C17S_PIX_TFT_D4` / `full_WP_C17S_PIX_TFT_D4` |
| **OEM FOTA Identity** | `ro.fota.oem` / `platform` | `wiiteer6762_10.0` / `MTK6762_10.0` |
| **MediaTek BSP Lineage** | Branch / Release / SSPM | `alps-mp-q0.mp1` / `alps-mp-q0.mp1-V9.48` / `ENDalps-mp-q0.mp1-V9.48_k62v1.64.bsp` |
| **Build Environment** | `ro.build.user` / `host` | `dengjun` / `wtsv` |
| **Preloader Source Path** | 13 identical offsets in `boot0` & `boot1` | `/home/share/dengjun/mtk_10.0/alps/alps/vendor/mediatek/proprietary/bootable/bootloader/preloader/platform/mt6765/src/drivers/circbuf.c` |
| **Retained Brand / Theme** | `ro.product.brand` / overlay | `SPRD` (on MT6762/MT6765 silicon); `com.wiite.home.theme.dm101`, `com.wiite.theme.a.sdk.dm101` |
| **Live Remote Config** | `www.weitetech.cn/version/check.xml` | Actively returns 2 additional models (`QG`, `X390`) and 8 additional builds (`saga_x6_5091s_v12_20160612`, 7 `MW101_D26CH_*` builds) |

---

## 3. Indexed Public Testimony on Wiite's Multi-Brand Ecosystem

Publicly accessible statements posted on the **Full Android Watch** forum (`discourse.fullandroidwatch.org`) by longstanding moderator and Wiite technical collaborator **`pablo11`** provide attributable third-party corroboration of Wiite's upstream board/BSP model, shared Git source tree, and downstream brand footprint.

> **Evidentiary Discipline:** Forum statements are attributable public testimony establishing reported supplier and platform relationships. They are **not** audited distribution records and do not independently prove that every named downstream model inherits every confirmed C17S vulnerability without independent firmware verification.

### 3.1 Direct C17S PIX Board Lineage (`2026-03-26`, Post #5)
Source: `https://discourse.fullandroidwatch.org/t/lokmat-appllp-5-max-dev-talk/74600/5`

- States: *"Topwise is just the company contracted to make that board and many others."*
- Attributes the **C17S PIX** board design to Wiite and identifies shared C17S PIX board / variation lineage across:
  - **LOKMAT APPLLP 5 MAX** (C17S PIX)
  - **Optimus 2** (C17S PIX or variation)
  - **LEM15** (C17S PIX or variation)
  - **Kospet Prime 2** (C17S PIX or variation)
  - **LEM14 Pro** (C17S PIX or variation)
- Confirms possessing source code and building firmware from it through a Wiite technical-support partnership.

### 3.2 Unified Supplier Git Repository & Multi-Brand Coverage
- **`2020-09-28`, Posts #159 & #161** (`.../custom-kernel-for-mt6739-smartwatches/57345/159`): States *"They make the PCBA and firmware for all the Full Android devices (apart from a few)"*; describes personal visits to Wiite's Shenzhen office, near-daily development contact, multiple assembly factories (e.g., KingWear, Ledai) building around Wiite PCBAs, and white-label distribution at ~500–1,000 unit minimum order quantities.
- **`2026-01-21`, Post #27** (Shared Git development): Explicitly describes Wiite maintaining **one large Git environment** containing customer-specific components selected by build configuration.
- **`2026-04-27`, Post #85** (`.../the-best-full-android-smartwatch-is/71710/85`): Attributes Wiite as upstream solution provider across:
  - **LOKMAT** (~97% of models)
  - **Zeblaze** (~95% of models)
  - **Kospet** (`Optimus` & `Prime` series)
  - **Lemfo** (`LEM3`–`LEM16`, `LEM P`, `LEM T` / `DM100`)
  - **Ticwris** (`MAX-S` / `DM101`)
  - **KingWear** (`KW` series)
  - **Microwear** (most models until ~2020)
  - **Finow** (`X7`)
  - **IQI** (all models)
  - *(Notes CD OEM, Valdus DW series, and S100 as exceptions; percentages are author estimates, not audited statistics.)*

### 3.3 Multi-Generation Continuity (Android 7.1.1 through Android 15)

| Era | Platform / Generation | Documented Public Record |
|---|---|---|
| **2015–2019** | Early consulting & Android 7.1.1 | `2018-08-04` (#263 Zeblaze Thor 4 LTE); `2019-05-28` (#23 Watch Droid / Wiite Android 7.1.1); `2019-07-25` (#1/#9 Optimus/Hope). *(Chronological note preserved: Sept 2020 post cites 5 years with Wiite [~2015], while Jan 2026 post #19 recalls connecting with Wiite in 2017; both statements are retained verbatim without silent reconciliation.)* |
| **2020** | MT6739 & MT6765 Android 10 launch | `2020-02-08` (#62 Kronos Blade Genesis shared MT6739 PCB); `2020-08-28` (#18 NDA-gated MT6765/P22 Android 10 announcement for multiple brands) |
| **2021–2023** | Android 10 / 11 (`Z32`, `C17S`, `Z40`) | `2021-05-21` (#595 shared `Z32 Pro` firmware across LEM12 Pro & LOKMAT APPLLP 2); `2022-07-05` (#78/#80 Ticwris MAX-S / Kospet Note / `DM101` compatibility); `2022-07-19` & `2022-07-29` (#8/#117 `Z40` Android 11 OTA delivered by same solution provider regardless of retail brand); `2023-09-30` (#413 S10/M10 mapping across Rollme, Rogbid, LEMFO, LOKMAT) |
| **2024** | Android 13 Go | `2024-08-09` & `2024-08-10` (#11/#13 DW99/S9 Wiite Android 13 Go development) |
| **2026** | Android 15 (`C30` platform) | `2026-09-29` (#154 APPLLP 9 Max — confirms possessing Android 15 source from solution provider and reusing modifications across multiple models via screen config changes); `2026-10-22` (#5 `C30` common board across APPLLP 9 Max, APPLLP 7 Pro, APPLLP 5 Pro); `2026-11-04` (#1 APPLLP 7 Pro LOKMAT/Wiite launch) |

---

## 4. Why Regulatory & Multi-Party Investigation Is Required

1. An independent researcher purchasing single retail units cannot establish Wiite's full downstream customer roster, factory production runs, signing-key history, or non-consumer (POS, logistics, medical, industrial) deployments.
2. Publicly accessible firmware archives for these devices are scarce and disappearing.
3. All three identified supply-chain participants (**LOKMAT**, **Topwise**, **Wiite**) remained unresponsive throughout CISA `CASE#550402` outreach.
4. Only competent regulatory or interagency authorities with investigative capacity can compel upstream release histories, customer-to-BSP build matrices, signing-key custody records, and server/domain ownership records for `www.weitetech.cn`, `fota5p.adups.com`, and `dcsdkos.dc16888888.com`.
