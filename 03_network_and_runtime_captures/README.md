# Reproducible Network & Runtime Capture Evidence

This directory preserves the derived packet captures, HTTP XML payloads, frame indexes, `capinfos` records, device-side `ss` socket-to-process snapshots, `logcat` excerpts, decoded SDK constants, and targeted framework code excerpts submitted under CISA `CASE#550402`.

## Specimen State Separation (Mandatory)

| Capture Package | Date (CST) | Specimen State | Primary Corroborated Findings |
|---|---|---|---|
| [`capture_2026-11-19_factory_first_boot/`](capture_2026-11-19_factory_first_boot/) | `2026-11-19` | **Untouched Factory First Boot** (first Wi-Fi connection) | Plain-HTTP `GET http://www.weitetech.cn/version/check.xml` (`47.83.14.42:80`), returning two byte-identical 617-byte XML payloads (`SHA-256: 19e10698...`) actively listing **2 other models (`QG`, `X390`)** and **8 other firmware builds**; paired with factory `NewNetworkTimeUpdateService` and `ZygoteConnection` Java/smali excerpts |
| [`capture_2026-11-24_to_26_runtime/`](capture_2026-11-24_to_26_runtime/) | `2026-11-24` – `2026-11-26` (~40 hr) | **Research-State Runtime** (Magisk present; AP + device dual capture) | (1) 7-day byte-identical repeat retrieval of `http://www.weitetech.cn/version/check.xml`; (2) direct process-to-socket attribution of `com.adups.fota` (`PID 2029`, `UID 10041`, `fd 60`, 215 `ss` snapshots) exchanging bidirectional TLS application data with `fota5p.adups.com` (`119.28.184.101:443`); (3) live DNS resolution (10-IP rotating pool) and TLS SNI `ClientHello` beaconing to `dcsdkos.dc16888888.com` (matching factory `WearDevicemsg.apk` / `com.nasa` SDK; sinkholed/reset behavior) |

## Included Reproducible Artifacts

### 1. November 19 Factory First-Boot Capture (`capture_2026-11-19_factory_first_boot/`)
- `README.txt` — Acquisition provenance, display filter, and evidence boundaries
- `capture/weitetech_transactions.pcap` (20 packets) — Filtered DNS + HTTP streams `7` and `54`
- `capture/original_frame_index.tsv` — Exact frame mapping back to the 1,178,447-packet raw capture (`SHA-256: 9a6d754b...`)
- `capture/source_pcap_capinfos.txt` — Original capture metadata
- `capture/xml/check.xml` & `capture/xml/check(1).xml` (617 bytes each) — Exact raw HTTP response entities
- `APK_RESEARCH/` — Targeted factory `NewNetworkTimeUpdateService` (Java + smali) and `ZygoteConnection` (Java + smali) proving Handler-99 (`0x63`) `PowerManager.reboot("reboot")` and Alipay `BRAND`/`MODEL` spoofing

### 2. November 24–26 Runtime & Network Capture (`capture_2026-11-24_to_26_runtime/`)
- `SUMMARY_REPORT.md` & `README.txt` — Full timeline, USB disconnect gap accounting, and corroborated findings
- `capture/adups_transactions.pcap` (78 packets) + `capture/adups_frame_index.tsv`
- `capture/dcsdkos_transactions.pcap` (604 packets) + `capture/dcsdkos_frame_index.tsv`
- `capture/weitetech_transactions.pcap` (13 packets) + `capture/weitetech_frame_index.tsv` + `capture/xml/check.xml`
- `capture/device_logs/adups_fota_sockets_excerpt.txt` — 215 verbatim `ss` snapshots (`PID 2029`, `UID 10041`, `fd 60`)
- `capture/device_logs/adups_fota_logcat_excerpt.txt` — Contemporaneous `com.adups.fota` logcat entries
- `capture/device_logs/dnsmasq_non_google_and_dhcp.txt`, `hostapd.log`, `tcpdump.log`
- `capture/source_pcap_capinfos.txt` & `capture/source_files_sha256.txt` — Raw multi-hundred-MB source capture hashes
- `APK_RESEARCH/.../WearDevicemsg/decoded_constants.txt` — XOR-decoded `com.nasa` SDK endpoints and loader strings

## OEM Binary Exclusion Policy

Consistent with the publication standard of [`mt6762-mt6765-Lokmat5Max-FullDeviceDatabase`](https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline), raw proprietary OEM binaries (`services.jar`, `framework.jar`, `.odex`/`.vdex`/`.oat`/`.art`, `WearDevicemsg.apk`, and `AdupsFota.apk`) and multi-gigabyte raw full-session PCAPs are **not redistributed** in this public GitHub repository. All original hashes are preserved in `source_files_sha256.txt`, the technical dossiers, and the companion Digital Twin SPDX 2.3.1 SBOM.

## Quick Verification Commands

```bash
# Verify 7-day byte-identical check.xml parity across Nov 19 and Nov 26 captures
sha256sum \
  capture_2026-11-19_factory_first_boot/capture/xml/check.xml \
  capture_2026-11-19_factory_first_boot/capture/xml/check\(1\).xml \
  capture_2026-11-24_to_26_runtime/capture/xml/check.xml

# Inspect HTTP GET & XML response in Nov 19 factory PCAP
tshark -r capture_2026-11-19_factory_first_boot/capture/weitetech_transactions.pcap -Y "http"

# Inspect AdupsFota TLS ClientHello & encrypted application data records
tshark -r capture_2026-11-24_to_26_runtime/capture/adups_transactions.pcap -Y "tls"

# Inspect WearDevicemsg / com.nasa SDK DNS & TLS SNI attempts
tshark -r capture_2026-11-24_to_26_runtime/capture/dcsdkos_transactions.pcap -Y "dns || tls.handshake.type == 1"
```
