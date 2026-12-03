# Independent Embedded Coprocessor Domain — PixArt `PAR2802` Identification, Retained Nordic Nomenclature & UART Exposure

**Subject:** LOKMAT APPLLP 5 MAX (`C17S` / `WP_C17S_PIX_TFT_D4`)  
**Primary Artifacts:** `/system/firmware/187_187.bin`, kernel configuration, live device tree (`09_live_fdt.dts`), `/dev/ttyS1`, `/dev/wiite_corp_ctrl`, `/product/priv-app/WearDeviceDeamPix/WearDeviceDeamPix.apk` (`com.wiite.devicedaemon`)  
**Evidence Tier:** Factory-state extracted MCU firmware + live kernel/sysfs/dev/proc captures  
**Author:** Albert Pittman (`beright1976`)

---

## Executive Finding

The C17S contains an **independent embedded microcontroller (MCU) execution domain** separate from the MediaTek MT6762V/WB Android application processor, handling embedded Bluetooth Low Energy, peripheral/sensor operations, and low-power mode functions.

1. **Corrected Physical Coprocessor Identity (PixArt `PAR2802`):** Factory firmware binary analysis, kernel configuration, and live I2C driver binding corroborate a **PixArt `PAR2802`** MCU rather than a physical Nordic `nRF52832`.
2. **Retained Nordic Nomenclature as BSP Reuse Proof:** Despite running on PixArt silicon, both the embedded firmware (`187_187.bin`) and Android userspace retain extensive Nordic nRF protocol identifiers (`NRF_REG_USER_COMMAND`, `[TWIS]` logs, Nordic DFU naming) — direct evidence of code and interface reuse across multiple embedded hardware generations within Wiite's unified BSP.
3. **Privileged Android Bridge & World-Writable Serial Interface:** The privileged daemon `com.wiite.devicedaemon:communication` runs under **UID 1000** (`u:r:system_app:s0`) and holds an open file descriptor to `/dev/ttyS1`, which is exposed with **`0666` (`crw-rw-rw-`)** world-readable/world-writable discretionary permissions. The separate character node `/dev/wiite_corp_ctrl` is restricted to `0600 root`.
4. **Independent Operation During Low-Power Mode:** Even when Android's Wi-Fi, Bluetooth, and cellular interfaces are disabled in low-power sports mode, the independent embedded BLE domain and manufacturer communication infrastructure remain architecturally distinct from standard Android radio controls.

---

## 1. Factory Firmware & Kernel Corroboration of PixArt `PAR2802`

### 1.1 Factory MCU Firmware (`extracted_super/system/system/firmware/187_187.bin`)
- **SHA-256:** `56b9c5256d5e4a3da34fd710be7c6a3e63fe7f8de433d3700d59e35d06577b0c`
- **Cortex-M Vector Table (`od -Ax -tx4 -N64 -v`):**
  ```text
  000000 20014228 10015469 10015471 1000032f
  000010 00000000 00000000 00000000 00000000
  000020 00000000 00000000 00000000 10015475
  000030 00000000 00000000 10015477 10015479
  ```
  *(Initial SP `0x20014228`, reset vector `0x10015469` — consistent with PixArt `PAR2802` flash/SRAM mapping rather than Nordic `nRF52832` base `0x00000000`.)*
- **Verified Embedded String Offsets (decimal):**
  - `PAR2802` at offset `134735`
  - `VC30F` at offset `79093`
  - `NRF_REG_USER_COMMAND` at offset `33533`
  - 47 occurrences of `[TWIS]` spanning offsets `33462`–`35454`

### 1.2 Kernel Configuration & Live Bus Binding
From `LOKMAT5MAX_hardware_digital_twin/live_capture_C17S/sec01_silicon_platform/08_kernel_config.txt`:
- `CONFIG_WIITE_DRIVER_SUPPORT=y` (`L1807`)
- `CONFIG_WIITE_PROJECT_BOARD="C17S"` (`L1808`)
- `CONFIG_WIITE_PROJECT_NAME="WP_C17S_PIX_TFT_D4"` (`L1809`)
- `# CONFIG_SENSORS_WIITE_CORP_MCU is not set` (`L1810` — alternate MCU driver disabled)
- `CONFIG_SENSORS_WIITE_CORP_PIX_MCU=y` (`L1811` — PixArt MCU driver enabled)
- `CONFIG_CUSTOM_KERNEL_HEART_RATE_C17S=y` (`L1500`)
- `CONFIG_WIITE_EVENT_SENSOR_BUS_DRIVER=y` (`L1501`)
- `CONFIG_WIITE_BLOOD_OXYGEN_DRIVER=y` (`L1502`)
- `CONFIG_WIITE_BLOOD_PRESSURE_DRIVER=y` (`L1503`)

From `09_live_fdt.dts` (`L3081–3095`) and `01_bus_device_driver_devicetree_map.txt` (`L92–93`):
- **`i2c4` `4-0050` (BOUND):** `driver=wiite_corp`, `of_node=/i2c4@11011000/wiite_cp@50`, `compatible="wiite,cp"` — active PixArt coprocessor bus binding.
- **`i2c4` `4-0033` (UNBOUND):** `driver=-`, `of_node=/i2c4@11011000/heartrate@33`, `compatible="mediatek,heartrate"` — instantiated in DT with `status="okay"` but unbound to any driver.

---

## 2. Live Userspace Integration & Device-Node Permissions

### 2.1 Active UID-1000 Serial Bridge
From `LOKMAT5MAX_software_live_capture_digital_twin/live_capture_C17S/`:
- `packages/packages.txt L16`: `/product/priv-app/WearDeviceDeamPix/WearDeviceDeamPix.apk=com.wiite.devicedaemon versionCode:2 uid:1000`
- `processes/ps.txt L431, L440`:
  - `u:r:system_app:s0 PID 1976 UID/GID 1000 com.wiite.devicedaemon`
  - `u:r:system_app:s0 PID 2639 UID/GID 1000 com.wiite.devicedaemon:communication`
- `processes/proc_snapshot.txt L60459` (`/proc/2639/fd`):
  ```text
  lrwx------ 1 system system 64 2026-11-26 15:41 52 -> /dev/ttyS1
  ```

### 2.2 Discretionary Access Control (DAC) Distinction
From `LOKMAT5MAX_hardware_digital_twin/live_capture_C17S/sec10_external_interfaces_cameras_init/06_dev_nodes_proc_devices.txt`:
- **`/dev/ttyS1` (`L203`):** `crw-rw-rw- 1 system system u:object_r:ttyS_device:s0 4,65` — **mode `0666` (world-readable and world-writable)**.
- **`/dev/wiite_corp_ctrl` (`L234`):** `crw------- 1 root root u:object_r:device:s0 10,48` — **mode `0600` (root-only)**.

> **Boundary Distinction:** `/dev/ttyS1` (`0666`) and `/dev/wiite_corp_ctrl` (`0600`) have distinct discretionary permissions and must not be conflated. Effective access by an unprivileged application also depends on SELinux enforcement state — which factory `/system/bin/init` explicitly requests be set globally permissive (`security_setenforce(0)`).

### 2.3 Structural Coupling
Public observations across Wiite-based watches confirm that removing `com.wiite.devicedaemon` breaks legitimate hardware features (wrist-turn-to-wake, BLE sync, coprocessor telemetry). Core device hardware functions are thus architecturally coupled to privileged, platform-signed (public key) UID-1000 ODM daemons and firmware-upgrade handlers.

---

## 3. Explicit Evidence Boundaries

- **Established:** Factory MCU binary `187_187.bin` (`PAR2802` literal + Cortex-M vector table), enabled `CONFIG_SENSORS_WIITE_CORP_PIX_MCU=y`, live I2C binding `4-0050 wiite_corp`, retained Nordic protocol nomenclature (`NRF_REG_USER_COMMAND`, `[TWIS]`), live UID-1000 `com.wiite.devicedaemon:communication` holding fd `52` to `/dev/ttyS1`, and the distinct modes of `/dev/ttyS1` (`0666`) vs. `/dev/wiite_corp_ctrl` (`0600`).
- **Not established:** Physical decapping/die marking inspection of the MCU package; exact sysfs attribute permissions under `/sys/class/misc/wiite_corp_ctrl/*`; a demonstrated completed firmware replacement over the DFU path; or an external BLE-to-modem exploit chain.
