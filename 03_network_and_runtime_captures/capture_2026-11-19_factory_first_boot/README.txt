C17S / LOKMAT APPLLP 5 MAX — framework and network evidence
Package date: 2026-11-20
Capture date: 2026-11-19 (CST)

Firmware source:
 ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/
The archive preserves the relative paths of 20 existing factory-state source files. All 20 staged files were compared byte-for-byte against the originals. extracted_super contains original extracted framework binaries and compiled companions; APK_RESEARCH contains existing derived Java and smali. No original content was changed.

Network source:
 ACQUISITION_HOME/Downloads/capture/c17s_first_wifi_boot.pcap
SHA-256: 9a6d754b64be78b964a3d5668cb251b9df0b5074d61105c8abe3e18b48caf470
Original packet count: 1178447.
The original capture is retained separately; the included PCAP is a derived 20-packet subset of the full capture. The original frame numbers and stream identifiers are preserved in original_frame_index.tsv; the subset is renumbered when opened.
Display filter used: dns.qry.name == "www.weitetech.cn" || tcp.stream == 7 || tcp.stream == 54
Original HTTP flow 1: DNS 48/108, request 197, response 252.
Original HTTP flow 2: DNS 30635/30636, request 30692, response 30723.
Both HTTP responses were 200, with 617-byte XML entities. Both exported XML files were retained without edits and compare byte-identically.
The original frame index and the original capture capinfos report are included.

Static analysis entry points:
 services.jar: com.android.server.NewNetworkTimeUpdateService
 CHECKPATH fragments concatenate to http://www.weitetech.cn/version/check.xml.
 CheckVersionTask.run() retrieves HTTP XML and compares local model and build against the XML lists.
 MyHandler.handleMessage() handles message 99 by calling PowerManager.reboot("reboot").
 NewNetworkTimeUpdateService$MyHandler.smali verifies the 0x63 comparison and reboot invocation.
 The XML parser also accepts fingerprint and pay_info for conditional writes to persist.fingerprint.gms and persist.sys.pay_info.
 framework.jar: com.android.internal.os.ZygoteConnection reads persist.sys.pay_info in its Alipay-specific branch and calls resetBuildInfo for BRAND and MODEL.

Evidence boundaries:
 The captured XML lists 2 model identifiers and 8 firmware builds. The fingerprint and pay_info fields are commented out in both observed responses.
 A recurring network-triggered reboot is a potential consequence of the static implementation when matching conditions persist; no remotely induced reboot loop was demonstrated in this capture.
 No runtime process-to-socket attribution, commercial supplier ownership, affected population, or coordination with ADUPS is established by this package alone.
 No live endpoint probing, trigger activation, or source-file modification was performed in packaging.
 SHA256SUMS covers every included regular file except the manifest itself.
