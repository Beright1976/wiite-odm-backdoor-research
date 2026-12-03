# `AdupsFota` (`com.adups.fota`) — Static Architecture & Live Runtime Attribution

**Subject:** LOKMAT APPLLP 5 MAX (`C17S` / `WP_C17S_PIX_TFT_D4`)  
**Package:** `com.adups.fota`  
**Firmware Path:** `/product/priv-app/AdupsFota/AdupsFota.apk`  
**APK Size / SHA-256:** `7,367,820` bytes / `619790f00d84e2993ceca569c946e7dc0ba9e347e12ec32c2d18cf1ca5abbcba`  
**Evidence Tier:** Factory static analysis (JADX DEX decompilation) + November 24–26, 2026 live runtime, `ss` socket attribution, `logcat`, and AP/device PCAP captures  
**Author:** Albert Pittman (`beright1976`)

---

## Executive Finding

The factory firmware ships **AdupsFota** (`com.adups.fota`) as a platform-signed privileged application in `/product/priv-app/`, signed with Google's publicly available AOSP platform key (`c8a2e9bc...2ab8`) and explicitly hardcoded as unkillable in the ODM's `WearCleanTaskPro` task manager (`AbSharedUtil.isInsideApp()`).

Live runtime and packet captures conducted November 24–26, 2026 establish that AdupsFota is **operationally active**, not dormant BSP residue:
- **Direct process-to-socket-to-packet attribution:** `com.adups.fota` (**PID `2029`**, **UID `10041`**, `u:r:platform_app:s0:c512,c768`, **fd `60`**) was captured across **215 verbatim `ss` snapshots** maintaining an active TCP/443 session to `fota5p.adups.com` (`119.28.184.101:443`) exchanging **bidirectional encrypted TLS application-data records** (TLS content type `23`).
- **Live Firebase push channel:** `com.adups.fota/.service.FcmService` was confirmed bound in the running process (`ProcessRecord 1983:com.adups.fota/u0a41`, `hasBound=true`) in the Live Software Runtime Capture.

> **Historical UID Correction Preserved:** An early May 2026 report described AdupsFota as sharing UID 1000. Factory manifest inspection and live runtime captures independently establish that `com.adups.fota` declares **no `sharedUserId`** and executes as **platform-signed `priv-app` under UID `10041`** (`platform_app`). Because it is signed with the public AOSP platform key (`platform.pk8`), it remains inside the compromised platform signing trust boundary.

---

## 1. Static Implementation Findings (Decompiled Factory APK)

### 1.1 Obfuscated Infrastructure (`com.adups.fota.b.b` / `ServerApi.java`)
Server URLs are constructed via character arrays rather than plaintext string literals to evade static string scanning:
- Primary international endpoint: `https://fota5p.adups.com`
- Chinese domestic endpoint: `https://fota5p.adups.cn`
- Secondary reporting endpoint: `https://fruet.adups.com`

Implemented API paths:
- `https://fota5p.adups.com/otainter-5.0/fota5/detectSchedule.do` — OTA update schedule check
- `https://fota5p.adups.com/otainter-5.0/fota5/fullDetectSchedule.do` — Full device scan
- `https://fota5p.adups.com/otainter-5.0/fota5/submitReport.do` — Device report submission
- `https://fota5p.adups.com/otainter-5.0/fota5/fcmReport.do` — FCM push reporting
- `https://fruet.adups.com/euft/repsta` — Status reporting

### 1.2 Boot Persistence, Network Triggers & Call-State Listener (`MyApplication.java`)
On boot, `MyApplication.onCreate()` executes:
- Registers `MyReceiver` for `android.net.conn.CONNECTIVITY_CHANGE`, `ACTION_POWER_DISCONNECTED`, and `DATE_CHANGED` -> dispatches `SystemActionService` on network transitions.
- Registers a `TelephonyManager` `PhoneStateListener` with flag `32` (`LISTEN_CALL_STATE`).
- Enables Firebase Cloud Messaging automatically (`com.google.firebase.messaging.a.a().a(true)`).
- **Active URL tamper reset:** Checks stored `check_url` preference against hardcoded `https://fota5p.adups.com`; if altered, silently overwrites it back to the hardcoded Adups endpoint.

### 1.3 Remote Push Command Surface (`FcmService.java`)
`FcmService` extends `FirebaseMessagingService` and implements remote command dispatch:
- Type 1: User push notification
- Type 2, Order 2: Silent remote cache clear (`d.e(context)`)
- Type 2, Order 3: Trigger OTA install flow
- Type 2, Orders 4 & 5: Analysis commands
- `button == 3`: Launches an obfuscated component defined in `com.adups.fota.b.a` *(open boundary: target component not fully resolved)*

### 1.4 ODM Framework & Cleanup Protection
- Explicitly whitelisted by package name (`com.adups.fota`) in `WearCleanTaskPro` (`com.wiite.cleantask.AbSharedUtil.isInsideApp()`), exempting it from ODM task-removal and force-stop sweeps.
- Resides on read-only `/product/priv-app/` (persists across factory resets).

---

## 2. Live Runtime & Network Corroboration (November 24–26, 2026)

Supporting artifacts preserved in [`03_network_and_runtime_captures/capture_2026-11-24_to_26_runtime/`](../03_network_and_runtime_captures/capture_2026-11-24_to_26_runtime/):
- Filtered PCAP: `capture/adups_transactions.pcap` (78 packets) & `capture/adups_frame_index.tsv`
- Socket attribution: `capture/device_logs/adups_fota_sockets_excerpt.txt` (215 `ss` snapshots)
- Logcat correlation: `capture/device_logs/adups_fota_logcat_excerpt.txt`

### 2.1 Correlated DNS, Socket, and TLS Session (`2026-11-25 13:44 CST`)

| Source | Timestamp / Marker | Verified Record |
|---|---|---|
| Device PCAP (frame `104829` / `104831`) & AP PCAP (frame `418405` / `418408`) | `1795635844.486` / `1795635845.578` | DNS query `fota5p.adups.com` -> `119.28.184.101` |
| `c17s_device_sockets_20261125.log` (`L2163`–`L3447`, 215 snapshots) | `1795635845` – `1795635907+` | `tcp ESTAB [::ffff:192.168.50.133]:59152 -> [::ffff:119.28.184.101]:443 users:(("com.adups.fota",pid=2029,fd=60)) uid:10041 ino:4383448` |
| `c17s_device_logcat_20261125.log` (`L22159–22250`) | `1795635844.248` – `1795635847.118` | `UID 10041 PID 2029 E ccc_luky_: pkgName com.adups.fota` and `EventBus: No subscribers registered for event class com.adups.fota.bean.EventMessage` bracketing the TLS session |
| Device PCAP stream `305` (frames `104857`–`104911`) | `1795635845.044` – `1795636148.164` | Full TLS handshake (SNI `fota5p.adups.com`), followed by bidirectional encrypted application-data records (content type `23`: D->R frames `104878`/`104885`; R->D frames `104882`/`104893`) and TLS alerts (type `21`) |
| AP PCAP stream `528` (frames `432790`–`432836`) | `2026-11-26 01:41:41 CST` | Repeat DNS lookup (`119.28.184.101`) and TLS SNI `fota5p.adups.com` (local port `60772` -> `443`) |

### 2.2 Live Bound FCM Service (`LOKMAT5MAX_software_live_capture_digital_twin`)
- `running_services.txt` (`L614–632`): `ServiceRecord{82551db u0 com.adups.fota/.service.FcmService}`, intent `com.google.firebase.MESSAGING_EVENT`, `app=ProcessRecord{bbb3d8 1983:com.adups.fota/u0a41}`, `requested=true received=true hasBound=true`.

---

## 3. Explicit Evidence Boundaries

- **Established:** Factory presence on `/product/priv-app/`, public AOSP platform key signing, `WearCleanTaskPro` unkillable exemption, obfuscated Adups endpoints, `CONNECTIVITY_CHANGE` & `LISTEN_CALL_STATE` hooks, URL tamper reset, FCM push handler, live bound `FcmService`, and exact process-to-socket-to-PCAP attribution of bidirectional encrypted TLS application data with `fota5p.adups.com` (`119.28.184.101:443`).
- **Not established:** Decrypted plaintext payload contents of the captured TLS session; receipt of an active remote FCM command during capture; or coordination between AdupsFota and `Stopwatch` / `WearDevicemsg`. Note also that the Nov 24–26 runtime capture was collected on the research-state specimen (Magisk present), while the matched `AdupsFota.apk` binary is verified unmodified factory-state firmware.
