# Upstream BSP Lineage & 50-Entry Negative-Hardware / Ghost Register

**Primary Source:** `C17S_LOKMAT5MAX_HARDWARE_DATABASE.md`, Section 12.2 (`L15788–15842`), cross-referenced against [`01_cisa_disclosure/OPEN_BOUNDARY_AND_CLOSURE_REPORT_2026-11-30.md`](../01_cisa_disclosure/OPEN_BOUNDARY_AND_CLOSURE_REPORT_2026-11-30.md) Section 4 and [`mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline) (`v1.0.0-cisa-baseline`)  
**Author:** Albert Pittman (`beright1976`)

---

## Why BSP Remnants Are Security-Relevant Evidence

The C17S factory firmware is not a clean, purpose-built watch image. It contains **fifty individually catalogued negative-hardware, BSP-ghost, unbound-declaration, simulated-sensor, absent-partition, and cross-platform artifacts** spanning:

1. **Cross-Silicon & Multi-Generation Lineage:** `SPRD` (Spreadtrum/Unisoc) brand/manufacturer/fingerprint properties on physical MediaTek `MT6762V/WB` silicon running an `MT6765` BSP; legacy `MT6753` init triggers (`S12-NEG-046`); `Mali` GPU residue alongside actual `PowerVR GE8320/Rogue` (`S12-NEG-025`); Nordic `nRF` (`NRF_REG_USER_COMMAND`, `[TWIS]`) firmware nomenclature retained inside the PixArt `PAR2802` MCU binary (`187_187.bin`).
2. **Phone-Class & Form-Factor Remnants:** Removable SD (`sdcard1`/`11240000.msdc`), Dual-SIM/DSDS/DSDA VINTF variants, `C2K`/`CDMA` CCCI nodes, earpiece/3.5 mm ACCDET/dock/HDMI/FM audio policy routes, NFC GPIO/property residue, `irtx_ldo` IR residue, `MATV` HAL residue, and smartphone camera scaffolding (`libcamalgo.pdaf.so`, `libcamalgo.gyro.so`).
3. **Industrial / Mobile-Terminal Characteristics:** Keyboard, button, and jogball backlight init declarations (`S12-NEG-029`), `iAmCdRom.iso` virtual CD-ROM mount reference (`S12-NEG-044`), and kernel printer config entries (`CONFIG_USB_PRINTER`, `CONFIG_USB_CONFIGFS_F_PRINTER` — disabled in observed config). *Boundary:* Generic kernel options alone do not prove a specific thermal-printer product origin; combined with Topwise/Wiite's industrial/POS board manufacturing footprint, they warrant upstream lineage review.
4. **Simulated Sensors & Active Misconfigurations:** `CONFIG_WIITE_BLOOD_PRESSURE_DRIVER=y` and `WIITE_BLOOD_PRESSURE_SENSOR = yes` compiled and enabled alongside `bprs_simu` (`S12-NEG-023`) with no proven standalone physical BP sensor; active `/metadata` mounted on `md_udc` (p10) while nominal `metadata` (p11) sits empty (`S12-NEG-041`); pure-software Keymaster (`S12-NEG-048`).
5. **Cross-Product & Carrier Integration:** Explicit `DM101` theme overlay references (`com.wiite.home.theme.dm101`, `com.wiite.theme.a.sdk.dm101`) in C17S properties (`03_build_prop_files.txt L360, L1339`), plus the 13-artifact Verizon RSU + multi-carrier (`AT&T`, `KDDI`, `T-Mobile`) `libmtk-rilop.so` stack mapped live into `mtkfusionrild` on a `ro.carrier=unknown` retail device.

---

## Master Negative Hardware & BSP Ghost Register (`S12-NEG-001` – `S12-NEG-050`)

Reproduced verbatim from the controlling register. Classifications explicitly separate confirmed physical absence, BSP ghosts, candidate ghosts, unbound declarations, simulations, absent partitions, open leads, and capture-state observations — these categories are not interchangeable.

| ID | Item | Class | Evidence Basis |
|---|---|---|---|
| `S12-NEG-001` | Removable SD physical slot | `OWNER_CONFIRMED_ABSENT / BSP_GHOST` | fstab `sdcard1` and `externdevice` host exist, but physical unit has no slot |
| `S12-NEG-002` | HDMI | `OWNER_CONFIRMED_ABSENT / BSP_GHOST` | Property/audio-policy residue only; no feature/node/port |
| `S12-NEG-003` | NFC | `OWNER_CONFIRMED_ABSENT / BSP_GHOST` | nfc GPIO/property leftovers; no Android NFC feature; no physical NFC hardware |
| `S12-NEG-004` | IR / Consumer IR | `OWNER_CONFIRMED_ABSENT / BSP_GHOST` | property residue; no feature/node/physical IR hardware |
| `S12-NEG-005` | Wireless charging | `OWNER_CONFIRMED_ABSENT` | no charging coil/receiver hardware in physical unit; wired USB/MT6370 charging is real |
| `S12-NEG-006` | UWB | `ABSENT_IN_FEATURE_CAPTURE` | no pm feature and no live class/device node captured |
| `S12-NEG-007` | Ethernet | `ABSENT_IN_FEATURE_CAPTURE` | no pm feature; no eth interface/device captured |
| `S12-NEG-008` | 5G/NR | `ABSENT_IN_FEATURE_CAPTURE` | no 5G feature; modem is LTE/GSM/IMS-class MD1 |
| `S12-NEG-009` | eSIM | `ABSENT_IN_FEATURE_CAPTURE` | no eSIM feature; secure element is SIM1/UICC |
| `S12-NEG-010` | CDMA/C2K physical stack | `BSP_GHOST_CANDIDATE` | C2K CCCI nodes exist; no CDMA feature declaration |
| `S12-NEG-011` | Dual-SIM runtime | `ABSENT_IN_ACTIVE_CAPTURE` | captured config single-SIM; many VINTF variants exist |
| `S12-NEG-012` | Physical earpiece | `BSP_GHOST_CANDIDATE` | audio route declared; no physical proof |
| `S12-NEG-013` | 3.5 mm headphone jack | `OPEN_PHYSICAL_LEAD / BSP_GHOST_CANDIDATE` | ACCDET/audio routes exist; physical jack not proven |
| `S12-NEG-014` | Analog dock | `DECLARED_ROUTE_ONLY / BSP_GHOST` | audio policy route only |
| `S12-NEG-015` | Digital dock | `DECLARED_ROUTE_ONLY / BSP_GHOST` | audio policy route only |
| `S12-NEG-016` | HDMI audio | `DECLARED_ROUTE_ONLY / BSP_GHOST` | audio policy route only; no HDMI hardware |
| `S12-NEG-017` | FM radio RF | `OPEN_PHYSICAL_LEAD / DECLARED_ROUTE_ONLY` | PCM/audio route exists; no FM feature/module/RF proof |
| `S12-NEG-018` | MATV | `BSP_GHOST` | HAL/config residue; absent from form factor |
| `S12-NEG-019` | Physical ALS package | `ABSENT_PHYSICAL_HARDWARE / FAKE_OR_SIMULATED_SENSOR` | LIGHT path active through vendor/bridge behavior; no standalone ALS proof |
| `S12-NEG-020` | Proximity sensor | `ABSENT_PHYSICAL_HARDWARE` | no confirmed physical proximity component |
| `S12-NEG-021` | Gyroscope | `BSP_GHOST_OR_ABSENT` | firmware/BSP/camera references only; no physical gyro proof |
| `S12-NEG-022` | Compass/magnetometer | `BSP_GHOST_OR_ABSENT / OPEN_PHYSICAL_LEAD` | no current physical proof; template declarations exist |
| `S12-NEG-023` | Standalone blood pressure sensor | `FAKE_OR_SIMULATED_SENSOR / OPEN_LEAD` | `bprs_simu` node exists; no standalone BP hardware proven *(driver enabled in kernel config)* |
| `S12-NEG-024` | Goodix GT1151 touch | `BSP_GHOST` | Goodix firmware residue; real touch is Hynitron |
| `S12-NEG-025` | Mali GPU | `BSP_GHOST` | Mali residue; real GPU is PowerVR GE8320/Rogue |
| `S12-NEG-026` | rt5509 smart PA | `BSP_GHOST` | DTS/sysfs residue; absent/not used board audio path |
| `S12-NEG-027` | hl7593/fan53526 buck refs | `BSP_GHOST_CANDIDATE` | BSP refs; not active Android child |
| `S12-NEG-028` | mt6370 RGBLED | `DECLARED_UNBOUND` | DT-declared; no live LED class nodes |
| `S12-NEG-029` | button/keyboard/jogball backlight | `BSP_GHOST` | init refs; watch has no keyboard/jogball |
| `S12-NEG-030` | `vendor_boot` | `ABSENT_FROM_GPT` | no partition |
| `S12-NEG-031` | `init_boot` | `ABSENT_FROM_GPT` | no partition |
| `S12-NEG-032` | `vendor_kernel_boot` | `ABSENT_FROM_GPT` | no partition |
| `S12-NEG-033` | Dedicated `dtb` partition | `ABSENT_FROM_GPT` | no partition |
| `S12-NEG-034` | A/B slots | `ABSENT` | no slot suffix/A-B layout *(super metadata slots 0/1 are not A/B boot slots)* |
| `S12-NEG-035` | `odmdtbo` | `ABSENT_FROM_GPT / FSTAB_GHOST` | fstab references absent partition |
| `S12-NEG-036` | `md1dsp` | `ABSENT_FROM_GPT / FSTAB_GHOST` | no by-name partition |
| `S12-NEG-037` | `md1arm7` | `ABSENT_FROM_GPT / FSTAB_GHOST` | no by-name partition |
| `S12-NEG-038` | `md3img` | `ABSENT_FROM_GPT / FSTAB_GHOST` | no by-name partition; only md3 status residues |
| `S12-NEG-039` | `persist` partition | `ABSENT_FROM_GPT` | no persist partition in captured geometry |
| `S12-NEG-040` | `secro` partition | `ABSENT_FROM_GPT` | no secro partition in captured geometry |
| `S12-NEG-041` | `metadata` p11 as `/metadata` | `GHOST_PARTITION` | p11 exists as `metadata` name but active `/metadata` is `md_udc` p10 |
| `S12-NEG-042` | Protective MBR / Hybrid MBR | `ABSENT/ZEROED` | geometry section records zeroed/absent MBR structures |
| `S12-NEG-043` | backup GPT final header | `ABSENT/ZEROED` | final LBA header absent/zeroed in capture |
| `S12-NEG-044` | `iAmCdRom.iso` | `DEAD_CODE` | file absent; init mount reference exists |
| `S12-NEG-045` | `/FWUpgradeInit.rc` | `LIVE_ABSENT_REFERENCE` | extracted reference; not live implementation |
| `S12-NEG-046` | MT6753 trigger | `BSP_GHOST` | wrong platform family trigger |
| `S12-NEG-047` | `MNL_AT.bin` | `FABRICATED/NOT_FOUND_IN_LATEST_CAPTURE` | latest checks did not find file *(retained as historical rejected entry, not counted as BSP remnant)* |
| `S12-NEG-048` | Hardware-backed Android Keymaster | `ABSENT_FOR_CAPTURED_USERSPACE_PATH` | captured path is pure-soft/passthrough |
| `S12-NEG-049` | AVB enforcement current capture | `ABSENT_CURRENT_CAPTURE` | owner research state: orange/unlocked/disabled flags *(distinct from untouched factory AVB metadata)* |
| `S12-NEG-050` | nRF firmware on active eMMC path | `ABSENT_ACTIVE_PATH` | historical wording retained verbatim; physical MCU identity subsequently corrected to **PixArt `PAR2802`** (`187_187.bin`), with retained Nordic nomenclature preserved as BSP reuse proof |
