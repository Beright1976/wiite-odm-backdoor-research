# Framework Subversion, Unauthenticated Remote Reboot, and Device Identity Spoofing

**Subject:** LOKMAT APPLLP 5 MAX (`C17S` / `WP_C17S_PIX_TFT_D4`)  
**Primary Artifacts:** `/system/framework/services.jar`, `/system/framework/framework.jar`, `/product/app/WearCleanTaskPro/WearCleanTaskPro.apk`, `/product/priv-app/WearCommon/WearCommon.apk`, `/system/etc/permissions/pms_sysapp_grant_permission_list.txt`  
**Evidence Tier:** Factory-state extracted framework binaries (Java + smali) corroborated by live November 19 factory first-boot and November 24–26 network/runtime captures  
**Author:** Albert Pittman (`beright1976`)

---

## Executive Finding

The factory Android 10 framework (`services.jar` and `framework.jar`) contains manufacturer-introduced modifications that establish a **privileged ODM control plane** embedded directly inside core Android system services — not merely inside removable user-space applications:

1. **Unauthenticated HTTP Remote Configuration & Conditional System Reboot (`NewNetworkTimeUpdateService`):** Assembles `http://www.weitetech.cn/version/check.xml` from fragmented constants inside `services.jar`, retrieves XML over unencrypted HTTP without cryptographic verification, and invokes privileged `PowerManager.reboot("reboot")` (Handler message `99` / `0x63`) when the device model or firmware display ID matches server-supplied lists.
2. **Live Multi-Product Targeting Evidence:** Two independent captures seven days apart (November 19 factory first boot and November 26 runtime capture) returned byte-identical 617-byte XML responses (`SHA-256: 19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44`) actively targeting **2 additional models (`QG`, `X390`)** and **8 additional firmware builds** beyond the C17S.
3. **Remote Device Identity & Application-Specific Spoofing (`NewNetworkTimeUpdateService` + `ZygoteConnection`):** Supports remote updates to `persist.fingerprint.gms` and `persist.sys.pay_info`, paired with an explicit Alipay-targeted branch (`com.eg.android.AlipayGphone`) inside Android's `ZygoteConnection` that rewrites `Build.BRAND` and `Build.MODEL` inside the target process. Live device properties independently record a spoofed `Xiaomi/olive` GMS fingerprint.
4. **Unauthenticated Namespace Classification & Policy Exemptions (`Configuration.isSpecialApp()`):** Matches any package containing the substring `"com.wiite."` without checking signing certificates or UIDs, feeding directly into `BroadcastQueue` background-broadcast exemptions and `WearCleanTaskPro` (`AbSharedUtil.isInsideApp()`, which also hardcodes `com.adups.fota`).
5. **Registry-Driven Silent Permission Granting & AppOp Modification (`WiitePackageManagerUtil`):** Reads `/system/etc/permissions/pms_sysapp_grant_permission_list.txt` to grant runtime/development permissions without user consent (`slientGrantRuntimePermission`) and modifies AppOp `66` (`REQUEST_INSTALL_PACKAGES`).

---

## 1. Verified Binary Anchors

| Factory Member | Size (bytes) | SHA-256 |
|---|---:|---|
| `/system/framework/services.jar` | 12,562,456 | `795ae46cb860b42805389d8a6133b8d88ece311051b002ec62a01c24e41c08d1` |
| `/system/framework/framework.jar` | 27,049,274 | `eb3f404e58eb94e6bb15ea96a80b55ba61d93008cd815d844890fd195db77760` |
| `/system/framework/framework-res.apk` | 37,883,706 | `4e8b775892fa4709db817cba30344d140345a93489758420c4f3b919e9e9ba74` |

Targeted Java and smali files extracted from the factory framework are archived in [`03_network_and_runtime_captures/capture_2026-11-19_factory_first_boot/APK_RESEARCH/`](../03_network_and_runtime_captures/capture_2026-11-19_factory_first_boot/APK_RESEARCH/).

---

## 2. Remote Configuration & Handler-99 Conditional Reboot (`NewNetworkTimeUpdateService`)

### Static Implementation (`services.jar`)
- **Java source:** `com/android/server/NewNetworkTimeUpdateService.java` (451 lines)
- **Independent smali anchors:** `NewNetworkTimeUpdateService$MyHandler.smali`, `NewNetworkTimeUpdateService$CheckVersionTask.smali`

Verified execution path:
1. **Fragmented Endpoint Assembly (`L69`):** `CHECKPATH` string fragments assemble `http://www.weitetech.cn/version/check.xml` directly inside the system framework.
2. **Trigger & Task Dispatch (`L85`, `L251–259`, `L269–273`):** On default network connectivity callback (message `3`), checks active connected network, `!mIsCheckVersionTaskAlive`, and `!mCheckDone`, then launches `CheckVersionTask`.
3. **Unauthenticated Plain-HTTP Fetch (`L335–352`):** Sets `mCheckDone = true`, opens a plain `HTTP` connection (2000 ms connect timeout, `GET`), and reads the XML body on HTTP `200`. No TLS and no cryptographic signature verification are performed.
4. **Targeting & Privileged Reboot (`L354–378`, `L236–249`; smali `MyHandler.smali L59/L87`, `CheckVersionTask.smali L250/L311/L331`):**
   - Parses `<model>` and `<build>` lists (split on `;`, normalized).
   - If the running device's model or build matches any entry, dispatches message `99` (`0x63`) to `MyHandler` and returns before identity-property code.
   - `MyHandler` compares `0x63`, acquires `PowerManager`, and calls `PowerManager.reboot("reboot")`.
5. **Remote Property Writes (`L380–387`, `L428–445`; smali `CheckVersionTask.smali L52/L54`):**
   - Parses `<fingerprint>` -> writes `persist.fingerprint.gms` if parsed value is non-empty, current property is non-empty, and values differ.
   - Parses `<pay_info>` -> writes `persist.sys.pay_info` if parsed value is non-empty, current value is non-null, and values differ.

### Live Network Verification (Nov 19 Factory First Boot & Nov 26 Runtime Capture)

Exact raw XML entity captured three times across two captures seven days apart (Nov 19 streams `7` and `54`, frames `252` and `30723`; Nov 26 stream `516`, frame `431977` — all 617 bytes, byte-identical, SHA-256 `19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44`):

```xml
<?xml version="1.0" encoding="utf-8"?>
<info>
	<model>
	QG;X390;
	</model>
	<build>saga_x6_5091s_v12_20160612;MW101_D26CH_V1.8_20251227;MW101_D26CH_V2.2_20260128;MW101_D26CH_V2.4_20260208;MW101_D26CH_V2.5_20260314;MW101_D26CH_V2.7_20260327;MW101_D26CH_V3.0_20260402;MW101_D26CH_V3.2_20260420;</build>
	<!-- <fingerprint>
	Xiaomi/olive/olive:10/QKQ1.191014.001/V11.0.1.0.QCNCNXM:user/release-keys__2020-06-01
	</fingerprint>
	<fingerprint_P>
	Xiaomi/olive/olive:10/QKQ1.191014.001/V11.0.1.0.QCNCNXM:user/release-keys__2020-06-01
	</fingerprint_P> -->
	<!--<pay_info>SPRD:TK Watch</pay_info> -->
 </info>
```

- **Active targeting entries returned by live server (`47.83.14.42:80`):**
  - Models (2): `QG`, `X390`
  - Firmware builds (8): `saga_x6_5091s_v12_20160612`, `MW101_D26CH_V1.8_20251227`, `MW101_D26CH_V2.2_20260128`, `MW101_D26CH_V2.4_20260208`, `MW101_D26CH_V2.5_20260314`, `MW101_D26CH_V2.7_20260327`, `MW101_D26CH_V3.0_20260402`, `MW101_D26CH_V3.2_20260420`
- **Security implication:** Because retrieval occurs over plain, unauthenticated HTTP directly from `system_server`, either the operator of `www.weitetech.cn` or any on-path network attacker (MITM / DNS spoof) can inject the device's model/build into `<model>`/`<build>` to force privileged system reboots (sustained DoS across boots) or inject arbitrary `persist.fingerprint.gms` / `persist.sys.pay_info` values.

---

## 3. Application-Specific Identity Spoofing (`ZygoteConnection`) & Configured `Xiaomi/olive` Fingerprint

### Static Implementation (`framework.jar`)
- **Java source:** `com/android/internal/os/ZygoteConnection.java` (`L183–191`, `L220`)
- **Smali anchor:** `ZygoteConnection.smali`
- When spawning a process where `parsedArgs.mNiceName.contains("com.eg.android.AlipayGphone")`:
  - Reads `persist.sys.pay_info` with fallback default `"OPPO:OWW221"`.
  - Invokes `resetBuildInfo(...)` to overwrite `Build.BRAND` and `Build.MODEL` inside the spawned Alipay process.

### Live Configured Foreign GMS Fingerprint
Independently observed in both the Live Software Runtime Capture (`getprop.txt L188`) and Hardware Digital Twin (`03_build_prop_files.txt L348`):

```text
persist.fingerprint.gms=Xiaomi/olive/olive:10/QKQ1.191014.001/1749802324:user/release-keys__2020-06-01
```

*Boundary note:* The commented `<fingerprint>` in the November 19/26 `check.xml` responses carries `V11.0.1.0.QCNCNXM`, whereas the live device property carries `1749802324`. Those commented responses therefore did not write the observed value; the configured foreign `Xiaomi/olive` identity and the framework's remote/Zygote identity-modification code are independently established findings.

---

## 4. Wiite Namespace Classification, Cleanup Exemptions & Broadcast Exceptions

### `android.content.res.Configuration.isSpecialApp(String pkgName)` (`framework.jar`)
- Beginning at `Configuration.java:1760` (`Configuration.smali:1345`, substring branch `L1965`).
- Returns `true` for explicitly listed packages and any package satisfying `pkgName.contains("com.wiite.")`.
- **No verification of signing certificate or installed UID** occurs in this branch.
- Consumed by `isSwipDismissApp()`, `isForceNightModeApp()`, `isForceFullDisplayApp()`, and external policy consumers.

### `BroadcastQueue.processNextBroadcastLocked()` (`services.jar`)
- `BroadcastQueue.smali:9893`: When a non-null `callerPackage` satisfies `Configuration.isSpecialApp()`, execution jumps past the local background-check violation and `skip` assignment. A separate branch exempts broadcast actions containing `"com.wiite"`.

### `WearCleanTaskPro` (`com.wiite.cleantask`) Exemption Chain
- `AbSharedUtil.isInsideApp(Context, String)` (`AbSharedUtil.java:67–76`) calls `Configuration.isSpecialApp(pkgName)` and explicitly whitelists:
  - `com.adups.fota`
  - `com.android.stk`
  - `com.tiamaes.watch.activation`
  - its `SHARED_PATH` value and stored `appWhitelist`
- `ClearService.java` (`L402–415`) checks `isInsideApp()` before `removeTask()` and `forceStopPackage()`, shielding `com.wiite.*` (including `WearDevicemsg` and `Stopwatch`) and `com.adups.fota` from cleanup termination.

---

## 5. Registry-Driven Silent Permission Granting (`WiitePackageManagerUtil`)

- **Class:** `com.android.server.pm.WiitePackageManagerUtil` (`services.jar`)
- **Method:** `slientGrantRuntimePermission` *(original ODM spelling preserved)*
- **Registry path:** `/system/etc/permissions/pms_sysapp_grant_permission_list.txt`
- **Mechanism:** Reads trimmed non-empty package names from the registry, inspects requested permissions, selects ungranted runtime and development permissions, and invokes `PackageManager.grantRuntimePermission(...)` with **no user-consent prompt**.
- **Installation AppOp helper:** Checks `android.permission.REQUEST_INSTALL_PACKAGES` and invokes `mAppOpsManager.setMode(66, uid, pkg, 0)` (AppOps mode `MODE_ALLOWED` for `OP_REQUEST_INSTALL_PACKAGES`). Distinct from granting the signature-level `INSTALL_PACKAGES` permission.

### Power-Button Framework-to-App Wiring
- `PhoneWindowManager` dispatches custom Wiite actions `com.wiite.power.doubleressed` *(original spelling preserved)* and `com.wiite.power.longpressed`.
- `WearCommon` (`com.wiite.WiiteCommon`, UID 1000) registers `WiiteSystemCommonService` to receive `com.wiite.power.longpressed` and launch `GlobalActionService`.

---

## 6. Explicit Evidence Boundaries

- **Established:** All framework code paths, fragmented URL construction, Handler-99 reboot invocation, `ZygoteConnection` Alipay spoofing branch, live `check.xml` retrieval (7-day byte parity with 2 other models and 8 other builds), live `Xiaomi/olive` `persist.fingerprint.gms`, `isSpecialApp()` substring matching, `BroadcastQueue` exception, `WearCleanTaskPro` exemptions, and `WiitePackageManagerUtil` permission/AppOp machinery.
- **Not established:** That a server-induced reboot occurred on the examined C17S during capture (C17S was not listed in `<model>`/`<build>` during the Nov 19 or Nov 26 captures); that the commented Nov 19 XML wrote the observed `persist.fingerprint.gms` value; or that the 2 additional models and 8 additional builds listed in `check.xml` have been independently acquired and dissected.
