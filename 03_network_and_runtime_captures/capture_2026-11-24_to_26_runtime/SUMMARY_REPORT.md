# C17S Research-State Network & Runtime Capture Summary Report
## Supplemental Evidence Package (November 24–26, 2026)

**Project:** AOSP_11_WIITE_C17S_LOKMAT5MAX  
**Target device:** LOKMAT APPLLP 5 MAX (C17S)  
**Platform / OS:** MediaTek MT6762/MT6765 family — Android 10  
**Capture window:** November 24, 2026 10:09:04 CST – November 26, 2026 02:07:07 CST (~40 hours)  
**Device state during capture:** Research-state (Magisk present; distinct from the November 19 factory-state capture)  
**Package date:** November 30, 2026  

---

## 1. Purpose & Scope

This package supplements the November 19–20, 2026 factory-state evidence archive (`C17S_framework_network_evidence_2026-11-20.tar`). Whereas the November 19 capture contained AP-side network traffic only, the November 24–26 session adds:

1. A ~40-hour AP-side capture (`c17s_research_state_20261124.pcap`),
2. A ~38.5-hour device-side packet capture (`c17s_device_packets_20261124.pcap`),
3. Device-side `logcat` logs (`c17s_device_logcat_20261124.log`, `c17s_device_logcat_20261125.log`), and
4. Device-side `ss` socket-to-process snapshots (`c17s_device_sockets_20261124.log`, `c17s_device_sockets_20261125.log`).

All original capture files remain unmodified and are retained separately; full SHA-256 hashes of the raw source files are recorded in `capture/source_files_sha256.txt`.

---

## 2. Capture Coverage & USB Disconnection Gaps

Because the C17S uses a magnetic USB pogo-pin connector, physical bumps caused intermittent ADB disconnects that required restarting device-side collection. The resulting exact coverage windows (CST) are:

| Source File | Start (CST) | End (CST) | Coverage Notes |
|---|---|---|---|
| `c17s_research_state_20261124.pcap` | `2026-11-24 10:09:04` | `2026-11-26 02:07:07` | Continuous AP-side (`ap0`, device `192.168.50.133`, MAC `2e:aa:20:cd:97:0b`, 435,868 packets) |
| `c17s_device_packets_20261124.pcap` | `2026-11-24 10:53:59` | `2026-11-26 01:25:59` | Device-side `tcpdump -i any` (`LINUX_SLL`, 118,327 packets); ended ~15 min before the Nov 26 `01:41` burst |
| `c17s_device_logcat_20261124.log` | `2026-11-24 03:24:00` | `2026-11-25 09:05:43` | Continuous until USB disconnect |
| `c17s_device_logcat_20261125.log` | `2026-11-25 09:05:45` | `2026-11-25 15:20:56` | Resumed 2s after prior log; ended prior to Nov 26 `01:41` burst |
| `c17s_device_sockets_20261124.log` | `2026-11-24 10:59:00` | `2026-11-25 09:05:43` | 2-second `ss` polling until USB disconnect |
| `c17s_device_sockets_20261125.log` | `2026-11-25 13:37:49` | `2026-11-25 15:20:57` | Gap `09:05:43`–`13:37:49` due to USB disconnect; ended prior to Nov 26 `01:41` burst |

---

## 3. Key Corroborated Findings

### 3.1 Repeat Unencrypted Retrieval of `http://www.weitetech.cn/version/check.xml` (7-Day Parity)

Following a DHCP/Wi-Fi reconnect at `2026-11-26 01:41:25 CST` and NTP synchronization (`time.google.com` and `ntp1.aliyun.com`), the device again retrieved the remote Handler-99 XML configuration over plain HTTP (`capture/weitetech_transactions.pcap`, `capture/weitetech_frame_index.tsv`):

| Original Frame | Time (CST) | Event |
|---|---|---|
| `431940` | `2026-11-26 01:41:26.475836` | DNS query `A www.weitetech.cn` |
| `431958` | `2026-11-26 01:41:27.040393` | DNS response `47.83.14.42` |
| `431973` | `2026-11-26 01:41:27.481697` | `GET /version/check.xml HTTP/1.1` (TCP stream `516`, `Dalvik/2.1.0 ... LOKMAT APPLLP 5 MAX Build/QP1A.190711.020`) |
| `431977` | `2026-11-26 01:41:27.858946` | `HTTP/1.1 200 OK`, `Content-Length: 617`, `Last-Modified: Mon, 06 Jul 2026 03:52:44 GMT`, `ETag: "6a4b268c-269"` |

**Cross-capture payload verification (`capture/xml/check.xml`):**

| Capture & Stream | Response Frame | Entity Size | SHA-256 |
|---|---|---|---|
| Nov 19 factory-state, stream `7` | `252` | 617 bytes | `19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44` |
| Nov 19 factory-state, stream `54` | `30723` | 617 bytes | `19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44` |
| Nov 26 research-state, stream `516` | `431977` | 617 bytes | `19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44` |

**Result:** Confirms the unencrypted remote-control endpoint remained live and served the exact same XML payload 7 days later. As on November 19, the C17S model/build did not match the XML targeting lists and no server-induced reboot occurred.

---

### 3.2 Direct Process-to-Socket Attribution for `com.adups.fota` (`fota5p.adups.com`)

The device-side socket logs establish direct runtime process attribution for outbound connections to `fota5p.adups.com` (`119.28.184.101`, TCP/443):

- **Network evidence (`capture/adups_transactions.pcap`, `capture/adups_frame_index.tsv`):** DNS resolution of `fota5p.adups.com` → `119.28.184.101` at `2026-11-25 13:44:05.686 CST` (frame `418408`) and `2026-11-26 01:41:41.994 CST` (frame `432806`), followed by TLS/443 sessions.
- **Socket attribution (`capture/device_logs/adups_fota_sockets_excerpt.txt`):** **215 verbatim `ss` snapshots** from `c17s_device_sockets_20261125.log` (lines `2163`–`3447`, `2026-11-25 13:44:05 CST` through `13:49:07 CST`) attribute local socket `[::ffff:192.168.50.133]:59152` → `[::ffff:119.28.184.101]:443` directly to **`com.adups.fota` (PID `2029`, UID `10041`, fd `60`)**.
- **System app verification (`capture/device_logs/adups_fota_logcat_excerpt.txt`):** Logcat records dexopt and runtime execution of `/product/priv-app/AdupsFota/AdupsFota.apk` (preserved unmodified in `extracted_super/product/priv-app/AdupsFota/AdupsFota.apk`).

---

### 3.3 Live Runtime Activation of `dcsdkos.dc16888888.com` (Correlated with Factory `WearDevicemsg` / `com.nasa` SDK; Sinkholed Endpoint)

Unlike the November 19 capture, the November 26 AP-side capture recorded live network beaconing to **`dcsdkos.dc16888888.com`** (`capture/dcsdkos_transactions.pcap`, `capture/dcsdkos_frame_index.tsv`):

- **Observed network behavior (`2026-11-26 01:41:27` – `02:06:12 CST`):**
  - Starting 39 ms after the `weitetech.cn` GET (`frame 431974`, `01:41:27.520 CST`), the device issued 10 A-record DNS queries for `dcsdkos.dc16888888.com`, resolving to a rotating pool of **10 IPs**: `46.165.199.7`, `46.165.199.9`, `64.62.203.97`, `64.62.203.98`, `85.17.70.16`, `85.17.70.38`, `85.17.155.52`, `85.17.155.53`, `178.162.202.96`, and `178.162.202.97`.
  - The device repeatedly attempted TCP/443 connections across all 10 IPs (604 total packets in the filtered subset).
  - **Sinkhole / dead-end behavior:** Most IPs returned zero packets (SYN timeouts). On `46.165.199.9:443` (stream `552`, frames `434808`–`434836`), the remote host completed the TCP handshake (`SYN-ACK`), ignored the `TLSv1 ClientHello` (SNI `dcsdkos.dc16888888.com`), and sent a `TCP RST` (`frame 434836`) with zero application data returned. A second `TLSv1 ClientHello` was sent to `85.17.155.52:443` (stream `648`, `frame 435822`, `02:06:12 CST`).
- **Static correlation with factory-state firmware:**
  - Factory-state `/product/app/WearDevicemsg/WearDevicemsg.apk` (`com.wiite.devicemsg`, preserved unmodified in `extracted_super/product/app/WearDevicemsg/WearDevicemsg.apk`) embeds the `com.nasa` SDK (`APK_RESEARCH/WEARDEVICEMSG_RESEARCH/jadx/sources/com/nasa/`).
  - Prior static decoding (`APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/WearDevicemsg/decoded_constants.txt`) recovered four obfuscated endpoints matching this exact domain:
    - `http://dcsdkos.dc16888888.com/sdkbin`
    - `https://dcsdkos.dc16888888.com/sdkbin`
    - `http://dcsdkos.dc16888888.com/reportcompbin`
    - `https://dcsdkos.dc16888888.com/reportcompbin`
- **Public threat-intelligence context:** `dcsdkos.dc16888888.com` (`/sdkbin`, `/reportcompbin`) is publicly documented as a Vo1d / Mzmess / BadBox-associated Android component-download and reporting domain; its observed behavior in this capture is consistent with a sinkholed or defunct endpoint.

---

### 3.4 Additional Non-Google Endpoints Observed

Recorded in `capture/device_logs/dnsmasq_non_google_and_dhcp.txt` and `c17s_research_state_20261124.pcap`:
- `ntp1.aliyun.com` (`223.4.249.80`, Alibaba Cloud NTP) — `2026-11-25 09:31:33` and `2026-11-26 01:41:26 CST`
- `qgepodownload.mediatek.com` / `qepodownload.mediatek.com` (MediaTek AGPS/EPO via CloudFront) — `2026-11-25 16:55–16:56 CST`
- `app-measurement.com` (Firebase/Google Analytics) — `2026-11-24 11:11:59` and `2026-11-25 09:08:15 CST`

---

## 4. Explicit Evidence Boundaries

- **Confirmed by this package:**
  - Repeat plain-HTTP retrieval of `http://www.weitetech.cn/version/check.xml` on November 26 with byte-identical 617-byte payload parity to November 19.
  - Direct device-side process-to-socket attribution of `fota5p.adups.com` (`119.28.184.101:443`) to `com.adups.fota` (UID `10041`, PID `2029`).
  - Live runtime DNS resolution and TLS/TCP connection attempts to `dcsdkos.dc16888888.com`, matching the obfuscated endpoints statically decoded from factory-state `WearDevicemsg.apk` (`com.nasa` SDK).
- **Not established by this package:**
  - A remotely induced reboot of the C17S.
  - Delivery or execution of any remote payload from `dcsdkos.dc16888888.com` (endpoints dropped SYNs or reset after `ClientHello`).
  - Concurrent device-side socket attribution for the `2026-11-26 01:41 CST` burst (device-side `ss` and `logcat` capture ended on `2026-11-25 15:20 CST` due to USB disconnection).
  - Pure factory-state isolation for the November 24–26 runtime session (specimen was in research-state with Magisk present; however, the matched `WearDevicemsg.apk` and `AdupsFota.apk` binaries are verified factory-state extractions).
