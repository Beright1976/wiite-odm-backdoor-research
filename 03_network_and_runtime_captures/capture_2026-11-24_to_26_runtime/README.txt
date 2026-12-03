C17S / LOKMAT APPLLP 5 MAX — research-state network and runtime evidence
Package date: 2026-11-30
Capture window: 2026-11-24 10:09:04 CST to 2026-11-26 02:07:07 CST

Capture state note:
 This package documents the November 24-26, 2026 research-state capture session
 (Magisk present on specimen, as recorded in logcat BackgroundDexOptService).
 It supplements the November 19-20, 2026 factory-state evidence package
 (C17S_framework_network_evidence_2026-11-20.tar).

Firmware source:
 ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/
The archive preserves the relative paths of 64 existing factory-state source files
(extracted_super/product/app/WearDevicemsg/WearDevicemsg.apk,
 extracted_super/product/priv-app/AdupsFota/AdupsFota.apk,
 APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/WearDevicemsg/decoded_constants.txt,
 and APK_RESEARCH/WEARDEVICEMSG_RESEARCH/jadx/sources/com/nasa/*).
All staged factory-state files were copied without modification.

Network and runtime sources (retained separately in capture_nov26/):
 ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/network_captures/capture_nov26/
 - c17s_research_state_20261124.pcap (435,868 pkts, 2026-11-24 10:09:04 -> 2026-11-26 02:07:07 CST)
   SHA-256: 3790937eddd10688f57b767ae4262675c0c6a46c0dfcb3c7149a409fb823714b
 - c17s_device_packets_20261124.pcap (118,327 pkts, 2026-11-24 10:53:59 -> 2026-11-26 01:25:59 CST)
   SHA-256: b019b9db6bf74be657e2097f8cc813802326bfe52292a35e1926eda47074b536
 - c17s_device_logcat_20261124.log (2026-11-24 03:24:00 -> 2026-11-25 09:05:43 CST)
 - c17s_device_logcat_20261125.log (2026-11-25 09:05:45 -> 2026-11-25 15:20:56 CST)
 - c17s_device_sockets_20261124.log (2026-11-24 10:59:00 -> 2026-11-25 09:05:43 CST)
 - c17s_device_sockets_20261125.log (2026-11-25 13:37:49 -> 2026-11-25 15:20:57 CST)
Full SHA-256 hashes of all raw source files are recorded in capture/source_files_sha256.txt.
Device-side capture gaps (e.g., sockets gap 2026-11-25 09:05:43 to 13:37:49 CST and
device-side termination prior to 2026-11-26 01:41 CST) were caused by intermittent
magnetic USB cable disconnections during capture.

Derived PCAP subsets (from c17s_research_state_20261124.pcap; original frame numbers
and TCP stream IDs are preserved in the accompanying *_frame_index.tsv files):
 1. capture/weitetech_transactions.pcap (13 packets)
    Filter: dns.qry.name == "www.weitetech.cn" || tcp.stream == 516
    Original HTTP flow: DNS 431940/431958, request 431973, response 431977 (HTTP 200, 617 bytes).
    Exported entity capture/xml/check.xml SHA-256:
    19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44
    (Byte-identical to both Nov 19 factory-state responses, streams 7 and 54.)
 2. capture/dcsdkos_transactions.pcap (604 packets)
    Filter: dns.qry.name == "dcsdkos.dc16888888.com" || ip.addr in {10 resolved IPs}
    Observed 2026-11-26 01:41:27 -> 02:06:12 CST across 10 resolved IPs
    (46.165.199.7/9, 64.62.203.97/98, 85.17.70.16/38, 85.17.155.52/53, 178.162.202.96/97).
    Correlates with statically decoded URLs in factory-state WearDevicemsg.apk
    (com.nasa SDK: dcsdkos.dc16888888.com/sdkbin and /reportcompbin).
    Remote endpoints behaved as a sinkhole/dead-end (SYN drops or TCP RST after ClientHello;
    zero application bytes returned).
 3. capture/adups_transactions.pcap (78 packets)
    Filter: dns.qry.name == "fota5p.adups.com" || ip.addr == 119.28.184.101
    Correlated with device-side socket snapshots in capture/device_logs/adups_fota_sockets_excerpt.txt
    showing com.adups.fota (PID 2029, UID 10041, fd 60) connected to 119.28.184.101:443
    from 2026-11-25 13:44:05 to 13:49:07 CST (215 snapshots).

Evidence boundaries:
 - This capture was collected in research-state (Magisk present), not factory-state.
 - No remotely induced reboot occurred during this capture.
 - No live payload was delivered from dcsdkos.dc16888888.com; endpoints were unresponsive/sinkholed.
 - Device-side socket and logcat capture had ended prior to the 2026-11-26 01:41 CST burst,
   so runtime attribution of dcsdkos.dc16888888.com relies on correlation with the statically
   analyzed factory-state WearDevicemsg.apk rather than a concurrent ss socket snapshot.
 - No live endpoint probing, trigger activation, or source-file modification was performed.
 - See SUMMARY_REPORT.md for the full structured analysis.
 - SHA256SUMS covers every included regular file except the manifest itself.
