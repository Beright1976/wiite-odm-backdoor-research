# CISA CASE#550402 — Open Boundary Examination and Closure Report
Date: 2026-11-30
Companion to: ACQUISITION_HOME/Downloads/C17S_CASE550402_CONSOLIDATED_DEVICE_CLAIM_DRAFT_2026-11-30.md
Status: PARTIAL EXAMINATION — verified results and precisely retained outstanding boundaries. Not a submission or a modification of any target closure log.

## 0. Operator direction and controlling scope
The final disclosure is to address the entire examined device, exposure through upstream firmware distribution, privileged operational control, and the gap in regulatory mechanisms protecting infrastructure and consumers. The operator expressly excludes supplier repair proposals, repair requests and promises of supplier action from the final disclosure. The operator's personal engineering project is separate. The operator believes the affected installed population may number in the millions; that number is not independently established by one specimen or by the currently examined records. The absence of a confirmed population count is itself a reason to obtain supplier-held distribution records, not a reason to dismiss the demonstrated mechanisms. Regulatory coverage and the applicable authority must be investigated rather than asserted categorically without legal evidence.
This report does not edit the existing consolidated draft. Its wording instruction controls the later final report. It is a separate evidence and continuation record. No source firmware, live device, archive, repository or case record was modified; no remote endpoint was contacted; no test payload or trigger was transmitted.
Status descriptions below apply to the specific examination boundary in the consolidated draft, not to the project's original target finding IDs or original closure vocabulary. Closing an evidence question does not mean that an affected device is secure or that the vulnerability is resolved.
All paths below refer to the operator's host. Root R = ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/
Factory root F = R/C17S_LOKMAT5MAX_FACTORY_STATE/
Digital twin root D = F/LOKMAT5MAX_Digital_Twin/
Hardware live H = D/LOKMAT5MAX_hardware_digital_twin/live_capture_C17S/
Hardware static S = D/LOKMAT5MAX_hardware_digital_twin/static_capture_C17S/
Software live L = D/LOKMAT5MAX_software_live_capture_digital_twin/live_capture_C17S/
Software static W = D/LOKMAT5MAX_software_digital_twin/
Network capture N = R/network_captures/capture_nov26/
Submitted archive directory A = ACQUISITION_MEDIA/LOKMAT_5_MAX/CISA_Collaboration/sent/
These are report-local reference abbreviations, not changes to filesystem names.

## 1. Examination register (original draft Section 20, E01–E14)
| ID | Original examination boundary | Result of this turn |
|---|---|---|
| E01 | November 26 capture | Both capture identities verified. Adups process/socket/packet attribution established for one TLS session; further Wiite and SDK network transactions established. Other process attributions and acquisition-state chronology remain open. |
| E02 | November 19 XML | CLOSED for original packet/archived response identity, exact bytes and second DNS response frame. |
| E03 | Framework identity control | Java and selected independent smali anchors reproduced; reboot and identity-control branches established. Remaining trigger/call-site and exact runtime causation questions retained. |
| E04 | Digital twin extraction | Three evidence trees, static pipeline, recorded validation results and live provenance established. Full independent schema/pipeline and output-hash audit not performed. |
| E05 | Coprocessor identity correction | Factory binary, live config and bound/unbound bus evidence reproduced; PAR2802 working identification corroborated. Physical marking and reference memory-map verification not independently obtained in this turn. |
| E06 | BSP remnants | DM101, SPRD, alternative MCU naming and blood-pressure build evidence verified. Exact thermal-printer and Rogbid evidence still to locate. |
| E07 | Runtime SELinux / privileges | Live global permissive state, distinct capture boot IDs, modified-state provenance, policy hash difference and selected actual UIDs established. Complete grants/AppOps/registry and original factory runtime causation remain open. |
| E08 | Signing anomalies | Five of six affected package names observed in live installed inventory, including four data-partition installations; exact same-byte admission not yet established. |
| E09 | AVB and boot chain | Factory AVB decode and verification records read. Stored seccfg words confirmed from database. LK callback persistence and precise factory LK source crosswalk remain open. |
| E10 | Update and loader capabilities | Actual Adups communications with bidirectional encrypted application records and live FCM binding; actual WearDevicemsg service and process; SDK domain communication. Payload loading/execution and full-image replacement remain unestablished. |
| E11 | Carrier and hardware control | Live RIL operator library mapping, live daemon serial FD, node modes, package/feature-gate observations established. Exact live SIM-lock authorization and further sysfs state remain open. |
| E12 | Supplier source index | Existing supplied index retained. Direct forum post re-verification not undertaken in this turn. |
| E13 | Evidence distribution | New database paths and recorded validation established. Publication not performed; public reproducibility reference remains dependent on operator upload. |
| E14 | Submission completeness | Earlier complete review of nine texts and principal archive reports retained; exact E02 archive contents and E03 source excerpts independently reproduced this turn. Full claim-to-artifact audit and case-state refresh not performed. |

## E01 — November 24–26 network captures and runtime correlation
The directory name capture_nov26 is not the start date of the acquisitions. Both PCAPs start November 24 and finish November 26. The runtime logs have November 24 and November 25 filenames. All 13 files directly listed in N:
| Name | Bytes (ls -lai) |
|---|---:|
| c17s_device_logcat_20261124.log | 58982966 |
| c17s_device_logcat_20261125.log | 10068143 |
| c17s_device_packets_20261124.pcap | 107251009 |
| c17s_device_sockets_20261124.log | 75629107 |
| c17s_device_sockets_20261125.log | 4048762 |
| c17s_research_state_20261124.pcap | 475226799 |
| dnsmasq.conf | 281 |
| dnsmasq.log | 379521 |
| dnsmasq.pid | 6 |
| hostapd.conf | 163 |
| hostapd.log | 2939 |
| tcpdump.log | 175 |
| tcpdump.pid | 6 |

Fresh capinfos -M output:
| Attribute | Device PCAP | Research-state PCAP |
|---|---|---|
| Encapsulation | linux-sll (Linux cooked-mode capture v1) | ether (Ethernet) |
| Packet count | 118327 | 435868 |
| File size | 107251009 bytes | 475226799 bytes |
| Data size | 105357753 bytes | 468252887 bytes |
| First packet | 2026-11-24 10:53:59.852395 | 2026-11-24 10:09:04.644313 |
| Last packet | 2026-11-26 01:25:59.610132 | 2026-11-26 02:07:07.172602 |
| Duration | 138719.757737 seconds | 143882.528289 seconds |
| Timestamp precision | microseconds (6) | microseconds (6) |
| Header packet limit | 262144 | 262144 |
| Strict time order | False | False |
| Interfaces | 1 | 1 |
| SHA-256 | b019b9db6bf74be657e2097f8cc813802326bfe52292a35e1926eda47074b536 | 3790937eddd10688f57b767ae4262675c0c6a46c0dfcb3c7149a409fb823714b |
| SHA-1 | 7c5f5caa1199e6753999ad1923ffa5a234009e68 | 3f813995bf1212d6f236a03f7261d366a0f2b1be |

N/tcpdump.log: listening on any, link-type LINUX_SLL (Linux cooked), capture size 262144 bytes; 118327 packets captured, 118437 packets received by filter, 0 packets dropped by kernel. These counts are preserved separately. No attempt to explain the 110-count difference without acquisition evidence.

The host and device capture timestamps for the same Adups flow differ. Do not force them equal or infer a constant offset across the entire recording. Epoch values below are exactly as returned from each capture. Device IP in this recording is 192.168.50.133, distinct from the first-boot November 19 address 192.168.50.188.

### E01.1 — Targeted network observations
Read-only tshark filter searched DNS names, HTTP hosts and TLS SNI for weitetech, wiiteer, dc16888888, 100ulife and adups. This is a targeted examination of already-identified infrastructure, not a complete review of every connection.
Device capture:
| Frame | Epoch | Observation |
|---:|---|---|
| 104829 | 1795635844.486729000 | DNS query fota5p.adups.com |
| 104831 | 1795635844.624536000 | DNS response 119.28.184.101 |
| 104857 | 1795635845.044867000 | TLS ClientHello, SNI fota5p.adups.com, local 59152 -> remote 443, TCP stream 305 |

Research-state capture:
| Frame | Epoch | Observation |
|---:|---|---|
| 418405 | 1795635845.578186000 | DNS fota5p.adups.com |
| 418408 | 1795635845.686565000 | DNS response 119.28.184.101 |
| 418436 | 1795635846.136792000 | TLS SNI fota5p.adups.com, local 59152 -> 443, stream 362 |
| 431940 | 1795678886.475836000 | DNS www.weitetech.cn |
| 431958 | 1795678887.040393000 | DNS response 47.83.14.42 |
| 431973 | 1795678887.481697000 | HTTP GET /version/check.xml, local 59452 -> 80, stream 516 |
| 431974 | 1795678887.520275000 | DNS dcsdkos.dc16888888.com |
| 431975 | 1795678887.764148000 | DNS response set A |
| 431977 | 1795678887.858946000 | HTTP 200, entity length 617, stream 516 (separate HTTP stream query) |
| 432790 | 1795678901.819052000 | DNS fota5p.adups.com |
| 432806 | 1795678901.994201000 | DNS response 119.28.184.101 |
| 432836 | 1795678902.532456000 | TLS SNI fota5p.adups.com, local 60772 -> 443, stream 528 |
| 434141 | 1795678921.692540000 | DNS dcsdkos.dc16888888.com |
| 434142 | 1795678921.692962000 | DNS response set A |
| 434301 | 1795678976.934253000 | DNS dcsdkos.dc16888888.com |
| 434302 | 1795678977.159327000 | DNS response set B |
| 434303 | 1795678977.288859000 | DNS dcsdkos.dc16888888.com |
| 434304 | 1795678977.290115000 | DNS response set B |
| 434704 | 1795679129.526357000 | DNS dcsdkos.dc16888888.com |
| 434705 | 1795679129.741382000 | DNS response set C |
| 434814 | 1795679190.419552000 | TLS SNI dcsdkos.dc16888888.com, 46.165.199.9:443, local 60102, stream 552 |
| 434815 | 1795679190.419643000 | TLS SNI dcsdkos.dc16888888.com, 46.165.199.9:443, local 60100, stream 553 |
| 435022 | 1795679413.286967000 | DNS dcsdkos.dc16888888.com |
| 435023 | 1795679413.500454000 | DNS response set D |
| 435348 | 1795679774.502439000 | DNS dcsdkos.dc16888888.com |
| 435349 | 1795679774.779508000 | DNS response set E |
| 435612 | 1795680135.678968000 | DNS dcsdkos.dc16888888.com |
| 435613 | 1795680135.952372000 | DNS response set F |
| 435822 | 1795680372.478037000 | TLS SNI dcsdkos.dc16888888.com, 85.17.155.52:443, local 59914, stream 648 |

DNS A records in their original displayed order:
A: 64.62.203.97,64.62.203.98,85.17.70.16,85.17.70.38,85.17.155.52,85.17.155.53,178.162.202.96,178.162.202.97,46.165.199.7,46.165.199.9
B: 85.17.70.38,85.17.155.52,85.17.155.53,178.162.202.96,178.162.202.97,46.165.199.7,46.165.199.9,64.62.203.97,64.62.203.98,85.17.70.16
C: 178.162.202.97,46.165.199.7,46.165.199.9,64.62.203.97,64.62.203.98,85.17.70.16,85.17.70.38,85.17.155.52,85.17.155.53,178.162.202.96
D: 178.162.202.96,178.162.202.97,46.165.199.7,46.165.199.9,64.62.203.97,64.62.203.98,85.17.70.16,85.17.70.38,85.17.155.52,85.17.155.53
E: 85.17.155.53,178.162.202.96,178.162.202.97,46.165.199.7,46.165.199.9,64.62.203.97,64.62.203.98,85.17.70.16,85.17.70.38,85.17.155.52
F: 46.165.199.7,46.165.199.9,64.62.203.97,64.62.203.98,85.17.70.16,85.17.70.38,85.17.155.52,85.17.155.53,178.162.202.96,178.162.202.97

The Wiite HTTP response length is the same as November 19. Its exact November 24–26 entity bytes were not yet extracted in this turn; identical length does not establish identical content. The SDK endpoint is the same domain decoded from WearDevicemsg's factory implementation. DNS and TLS SNI demonstrate contact attempts/handshakes, not by themselves a successful executable download or a confirmed application-layer report.

### E01.2 — Adups exact runtime attribution and bidirectional TLS
N/c17s_device_sockets_20261125.log:
L2163 timestamp marker 1795635845:
tcp ESTAB 0 126 [::ffff:192.168.50.133]:59152 [::ffff:119.28.184.101]:443 users:(("com.adups.fota",pid=2029,fd=60)) timer:(on,548ms,0) uid:10041 ino:4383448 sk:276fe fwmark:0xc0069 <->
L2169 marker 1795635846: same socket, ESTAB Recv-Q 0 Send-Q 2033, timer:(on,680ms,0).
L2175 marker 1795635848: same socket, ESTAB Recv-Q 0 Send-Q 0.
L2427 marker 1795635907: same socket CLOSE-WAIT Recv-Q 32 Send-Q 0.
Repeated snapshots show the same inode, PID, UID, fd and endpoint. The broad peer-address awk output was too large for the tool display and was truncated; the complete original socket log is intact. No claim is made to have reviewed all repeated matching rows.

N/c17s_device_logcat_20261125.log:
L685 1795619310.038136 am_kill [0,2666,com.wiite.devicemsg,985,stop com.wiite.devicemsg]
L686 1795619310.042783 am_schedule_service_restart [0,com.wiite.devicemsg/.UploadingService,1000]
L799 1795619318.282850 am_pss [2029,10041,com.adups.fota,...]
L21316 1795635806.445985 UID 10041 PID 2029 TID 2029 E ccc_luky_: pkgName com.adups.fota
L22159 1795635844.248052 UID 10041 PID 2029 TID 2029 E ccc_luky_: pkgName com.adups.fota
L22160 1795635844.321008 UID 10041 PID 2029 TID 14428 D EventBus: No subscribers registered for event class com.adups.fota.bean.EventMessage
L22247 1795635847.056248 UID 10041 PID 2029 TID 2029 E ccc_luky_: pkgName com.adups.fota
L22248 1795635847.056857 UID 10041 PID 2029 TID 14428 D EventBus: No subscribers registered for event class com.adups.fota.bean.EventMessage
L22250 1795635847.118413 UID 10041 PID 2029 TID 2052 W com.adups.fota: Reducing the number of considered missed Gc histogram windows from 15380 to 100
These event records surround the observed TLS connection. They are not decoded remote commands.

Exact nonempty TCP-payload rows in device capture stream 305:
frame | epoch | direction (D=device, R=remote) | tcp.len | TLS record content type | handshake type
104857 | 1795635845.044867000 | D->R | 184 | 22 | 1
104864 | 1795635845.443954000 | R->D | 1368 | 22 | 2
104866 | 1795635845.445347000 | R->D | 1368 | | 
104868 | 1795635845.445850000 | R->D | 1368 | |
104870 | 1795635845.446085000 | R->D | 1368 | 22 | 11
104872 | 1795635845.446354000 | R->D | 147 | 22,22 | 12,14
104874 | 1795635845.520620000 | D->R | 126 | 22,20,22 | 16
104875 | 1795635845.955653000 | R->D | 258 | 22,20,22 | 4
104877 | 1795635845.965130000 | D->R | 1368 | |
104878 | 1795635845.966036000 | D->R | 568 | 23 |
104880 | 1795635846.798737000 | D->R | 568 | |
104882 | 1795635846.832945000 | R->D | 377 | 23 |
104884 | 1795635846.994389000 | D->R | 1368 | |
104885 | 1795635847.016594000 | D->R | 665 | 23 |
104886 | 1795635848.142794000 | D->R | 1368 | |
104889 | 1795635848.154600000 | D->R | 665 | |
104891 | 1795635848.155399000 | R->D | 1368 | |
104893 | 1795635848.155803000 | R->D | 728 | 23 |
104903 | 1795635907.751940000 | R->D | 31 | 21 |
104911 | 1795636148.164505000 | D->R | 31 | 21 |
Blank fields retained. The TCP lengths are segment lengths, not a count of unique application bytes. No retransmission/deduplication inference is made. The two-direction TLS application-data records establish actual bidirectional encrypted communication associated with com.adups.fota, rather than just embedded endpoint strings or an isolated DNS lookup. The exact application data and server instructions are not decrypted.

### E01.3 — Remaining network boundaries
The November 25 logcat ends at 1795641656.655093; the later Wiite and SDK connection epochs 1795678886 onward are outside that logcat's recorded endpoint. Socket log first markers are 1795539540 (Nov24 file) and 1795635469 (Nov25 file); exact last marker not yet extracted. Targeted literal domain/path grep across both logcats yielded no matches; this is not proof that the relevant code did not execute. No exact later socket-to-process attribution has yet been established for the Wiite and SDK flows.
Tshark research-state dissection produced the following warning twice on separate examinations:
Dissector bug, protocol TLS, in packet 274638: ./epan/proto.c:7039: failed assertion "length >= 0" (text)
Both targeted processes exited 0. Preserve this as an analysis-tool anomaly; do not characterize that frame or treat this scan as a complete exhaustive TLS dissection.
The exact operator actions/state around the later Wiite/SDK transactions are not yet established from the acquisition record. No inference that these were unauthorized or operator-induced is made. The November 26 hardware twin proves a research-state device at its own capture time (see E04); it does not assign that state retrospectively to every packet.

## E02 — November 19 XML byte identity
Original PCAP: R/network_captures/capture_nov19/c17s_first_wifi_boot.pcap.
The previous turn recomputed its SHA-256, packet count and capture times. This turn verified frame 30636:
1795092910.377596000, DNS response www.weitetech.cn -> 47.83.14.42.
Both archived files in A/C17S_framework_network_evidence_2026-11-20.tar, ./capture/xml/check.xml and ./capture/xml/check(1).xml, were read in memory without extracting to disk.
Both are 617 bytes, SHA-256 19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44. Direct equality True.
Independent full-PCAP raw TCP-payload examination at frames 252 and 30723 separated HTTP headers from body at the CRLF/CRLF delimiter. Each original packet body was 617 bytes, had the same SHA-256 and compared equal to the archived check.xml. This verifies the packet-to-export relationship rather than merely comparing two exported files.

Exact Python bytes representation from the archive (escape sequences preserve original CRLF and tab characters; this is a representation, not a rewritten XML evidence file):
b'<?xml version="1.0" encoding="utf-8"?>\r\n<info>\r\n\t<model>\r\n\tQG;X390;\r\n\t</model>\r\n\t<build>saga_x6_5091s_v12_20160612;MW101_D26CH_V1.8_20251227;MW101_D26CH_V2.2_20260128;MW101_D26CH_V2.4_20260208;MW101_D26CH_V2.5_20260314;MW101_D26CH_V2.7_20260327;MW101_D26CH_V3.0_20260402;MW101_D26CH_V3.2_20260420;</build>\r\n\t<!-- <fingerprint>\r\n\tXiaomi/olive/olive:10/QKQ1.191014.001/V11.0.1.0.QCNCNXM:user/release-keys__2020-06-01\r\n\t</fingerprint>\r\n\t<fingerprint_P>\r\n\tXiaomi/olive/olive:10/QKQ1.191014.001/V11.0.1.0.QCNCNXM:user/release-keys__2020-06-01\r\n\t</fingerprint_P> -->\r\n\t<!--<pay_info>SPRD:TK Watch</pay_info> -->\r\n </info>\r\n'

Two model identifiers and all eight build identifiers are active XML elements. The fingerprint, fingerprint_P and pay_info examples are comments. The additional models/builds are current server-side configuration references, not direct captures of the additional devices. The submitted first-boot transactions and exact XML evidence are confirmed. No server-induced reboot is established by these frames.
E02 CLOSED for the byte-comparison and missing frame question.

## E03 — Framework control and actual identity state
Archive source: A/C17S_framework_network_evidence_2026-11-20.tar.
Java member: ./APK_RESEARCH/FRAMWORK_RE_RESEARCH/SERVIDES_JAR/services/sources/com/android/server/NewNetworkTimeUpdateService.java (451 lines; original directory spellings retained).
Directly read L230–451 and targeted earlier matches:
L69 CHECKPATH fragments assemble the same endpoint observed in the captures.
L85 mCheckDone = false.
L236–249 handler dispatch; L244–246 message 99 obtains power service and calls reboot("reboot").
L251–259 removes message 101; checks active network, connected state, !mIsCheckVersionTaskAlive and !mCheckDone, sets alive true and starts CheckVersionTask thread.
L269–273 default network callback sends message 3.
L335–345 sets mCheckDone true, opens HTTP connection, 2000 ms connect timeout, GET, obtains response stream only for HTTP 200.
L346–352 exception sends message 100 and clears alive on no stream.
L354–378 normalizes local model/display and compares semicolon-delimited server lists; matching model/build dispatches 99 and returns before identity-property code.
L380–384 nonempty parsed fingerprint and nonempty current persist.fingerprint.gms are required; writes only when different.
L386–387 nonempty parsed pay_info and non-null current value are required; writes only when different.
L428–445 parses model, build, fingerprint and pay_info. The parser does not have a fingerprint_P branch in these lines.
L448–450 normalizes strings and splits on semicolons.

Independent smali anchors, same archive:
./APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/NewNetworkTimeUpdateService$MyHandler.smali L59 comparison 0x63 and L87 PowerManager.reboot invocation.
./APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/NewNetworkTimeUpdateService$CheckVersionTask.smali L52 persist.sys.pay_info, L54 persist.fingerprint.gms, L250/L311/L331 literal 0x63. These are targeted anchors, not a complete reread of the method body in this turn.

Zygote Java member ./APK_RESEARCH/FRAMWORK_RE_RESEARCH/FRAMEWORK_JAR/framework/sources/com/android/internal/os/ZygoteConnection.java:
L183 parsedArgs.mNiceName.contains("com.eg.android.AlipayGphone")
L184 reads persist.sys.pay_info with default "OPPO:OWW221".
L190–191 calls resetBuildInfo for BRAND and MODEL.
L220 resetBuildInfo definition.
The scope is an application-specific code path, not universal identity modification. Exact guard and reflection implementation should be read in full before final wording.

New live evidence:
L/properties/getprop.txt L188:
[persist.fingerprint.gms]: [Xiaomi/olive/olive:10/QKQ1.191014.001/1749802324:user/release-keys__2020-06-01]
H/sec01_silicon_platform/03_build_prop_files.txt L348:
persist.fingerprint.gms=Xiaomi/olive/olive:10/QKQ1.191014.001/1749802324:user/release-keys__2020-06-01
The recorded live property is not the exact value in the commented November 19 response (V11.0.1.0.QCNCNXM versus 1749802324). Its existence is affirmative evidence of a separate configured identity. It is not evidence that either captured commented XML wrote that property, nor by itself proof of a GMS certification bypass. Source section of the build-property dump and preserved factory property must be cross-referenced before attribution.
No persist.sys.pay_info line was returned by the targeted getprop query. This does not override the static Zygote default or prove whether an Alipay process executed.
Remaining: complete earlier scheduling path for message 101, full smali property and Zygote implementation, factory source property provenance, runtime causation and later response byte comparison. Do not assert a repeated reboot on every connection independent of the mCheckDone condition.

## E04 — Script-extracted database structure and provenance
Direct listing D:
AOSP_SPDX_2_3_CONTRACT_SPEC.md; aosp_spdx_2_3_extraction_contract.schema.json;
LOKMAT5MAX_hardware_digital_twin/ (c17s_HW_Database.md, c17s_HW_database.sh, c17s_binary_twin_dump.sh, c17s_live_twin_dump.sh, config, config.gz, static_capture_C17S and live_capture_C17S);
LOKMAT5MAX_software_digital_twin/ (README.md, output/, pipeline/, schema/);
LOKMAT5MAX_software_live_capture_digital_twin/ (c17s_live_software_twin_dump.sh, live_capture_C17S);
notebooklm_bundle/ (15 Markdown files, numbered 01–15 with section 08 split into 08a and 08b, hence 16 listed files; preserve actual directory entries rather than infer total from numbering).
The exact bundle names are 01_HW_Platform_Silicon_Kernel_DTB.md; 02_HW_Boot_Storage_Init_HALs_Peripherals.md; 03_HW_Security_SELinux_Policy_Part1.md; 04_HW_Security_SELinux_Policy_Part2.md; 05_SW_Identity_BootChain_Policies_Packages.md; 06_SW_Files_Inventory_System.md; 07_SW_Files_Inventory_Vendor_Product_Partitions.md; 08a_SW_SPDX_Relationships_Structure_and_Build.md; 08b_SW_SPDX_Relationships_Dynamic_Links.md; 09_LIVE_Identity_Props_Packages_Services_Net_SELinux.md; 10_LIVE_Filesystems_Audit.md; 11_LIVE_Config_System_Product_Init_Etc.md; 12_LIVE_Config_Vendor_Etc.md; 13_LIVE_Processes_Summary_and_Part1.md; 14_LIVE_Processes_Snapshot_Part2.md; 15_LIVE_Processes_Snapshot_Part3.md. There are 16 distinct listed filenames.

W/README.md read in full, 34 lines. Documents five-stage AOSP 10 index, device extraction, contract validation, SPDX compilation and SPDX validation. Inputs identified as read-only C17S_stock_dumps_bins, extracted_partitions, extracted_super and ~/aosp10; outputs contained in output/. Device extraction includes GPT, preloader, 37 extracted partition binaries, logical images, boot headers, AVB, ext4 metadata and xattrs, file hashes, ELF/APK/APEX/kernel-module data, policy, init, VINTF, privileged permissions, linker configurations and AOSP source index cross-reference. This is recorded pipeline design, not independent execution of the pipeline by this agent.
Direct output directory: aosp10_index.json, c17s_extraction_contract.json, c17s_lokmat5max.spdx, c17s_lokmat5max.spdx.json, contract_validation_report.json, spdx_validation_report.json.
Both validation reports record 2026-11-27T17:14:24Z and passed:true. Contract report: 977 packages, 5839 files, 4 snippets, 32823 relationships, 2 annotations, zero schema errors and zero referential errors. SPDX report: 977 packages, 5839 files, 4 snippets, 32823 relationships, 5842 annotations, zero errors. Annotation counts refer to different outputs and must not be equated. These are recorded validator outputs, not a new independent validation run.

Hardware live H/00_start_boot_id_and_namespace_proof.txt and H/99_end_boot_id_and_uptime_proof.txt:
Host start 2026-11-26T00:27:17-06:00; end 2026-11-26T00:34:06-06:00.
Boot ID at both ends d0b66679-5433-47ee-8703-74f854a4d509.
Start UID 0, context u:r:magisk:s0; 31.1:MAGISKSU; self and PID1 mount namespace mnt:[4026533498].
Device start 2026-11-26T14:27:16+0800; end 2026-11-26T14:34:05+0800.
Uptime 192437.30 to 192846.19. Exit codes 0.
This is a live research-state acquisition, not the untouched factory evidence.

Software live L/00_audit_manifest.log L1–30, L/00_preflight_identity.txt, L/identity/*:
Host start 2026-11-27T01:02:53.028246+00:00; device 2026-11-27T09:02:53+0800.
Script SHA256 recorded 62e971507ac7d520fc03c5027748eb99e4c5b6fd075686e76487a6c700aac148.
Start/end boot ID 239b936c-fa2c-4dfd-a021-1f9f827de5fb, distinct from H. Start namespace mnt:[4026533498].
Preflight five rows: 0; WP_C17S_PIX_TFT_D4; 29; 239b936c-fa2c-4dfd-a021-1f9f827de5fb; mnt:[4026533498].
L/identity/id.txt: uid=0(root) gid=0(root) groups=0(root) context=u:r:magisk:s0.
L/00_error_scan.txt read as zero lines. This is a recorded error scan, not proof every output is semantically complete.
S/00_error_scan.txt: post-run 2026-11-26T00:41:52-06:00, TOTAL ERROR LINES 0, FINDING LINES 1, ABSENT LINES 2, OPEN_BOUNDARY LINES 1. These non-error classifications must remain visible and be traced to source if relevant.
Both live trees have same namespace number recorded but different boot IDs. Do not conflate them as the same boot.
E04 closed for existence and recorded structure, validation and examined capture provenance; full contract/specification/script/output hash crosswalk has not been audited.

## E05 — PixArt coprocessor correction
F/extracted_super/system/system/firmware/187_187.bin freshly hashed:
56b9c5256d5e4a3da34fd710be7c6a3e63fe7f8de433d3700d59e35d06577b0c
od -Ax -tx4 -N64 -v:
000000 20014228 10015469 10015471 1000032f
000010 00000000 00000000 00000000 00000000
000020 00000000 00000000 00000000 10015475
000030 00000000 00000000 10015477 10015479
000040
Exact binary string offsets, decimal: NRF_REG_USER_COMMAND at 33533; VC30F at 79093; PAR2802 at 134735. No PAR2822 match returned by this particular literal query.
[TWIS] offsets as returned: 33462,33494,33526,33562,33590,33614,33642,33666,33694,33726,33758,33778,33826,33862,33886,33910,33938,33966,33990,34014,34034,34054,34074,34094,34110,34130,34154,34186,34206,34226,34254,34278,34302,34322,34346,35114,35150,35178,35206,35234,35262,35290,35322,35350,35378,35402,35454.
H/sec01_silicon_platform/08_kernel_config.txt:
L1486 # CONFIG_CUSTOM_KERNEL_HEART_RATE is not set
L1487 # CONFIG_WIITE_HEART_RATE_SENSOR_PS_SENSOR_DRIVER is not set
L1488 # CONFIG_WIITE_HRS_USE_VMCH_POWER is not set
L1489 # CONFIG_WIITE_HRS_USE_VMCH_LDO_POWER is not set
L1490 # CONFIG_WIITE_HEART_RATE_SENSOR_PIXART_PAH8001 is not set
L1491 # CONFIG_WIITE_HEART_RATE_SENSOR_PIXART_PAH8007 is not set
L1492 # CONFIG_WIITE_HEART_RATE_SENSOR_PIXART_PAH8112 is not set
L1493 # CONFIG_WIITE_HEART_RATE_SENSOR_TYHX_HRS3300 is not set
L1494 # CONFIG_WIITE_HEART_RATE_SENSOR_VCARE_VC31 is not set
L1495 # CONFIG_WIITE_HEART_RATE_SENSOR_VCHR02 is not set
L1500 CONFIG_CUSTOM_KERNEL_HEART_RATE_C17S=y
L1501 CONFIG_WIITE_EVENT_SENSOR_BUS_DRIVER=y
L1502 CONFIG_WIITE_BLOOD_OXYGEN_DRIVER=y
L1503 CONFIG_WIITE_BLOOD_PRESSURE_DRIVER=y
L1807 CONFIG_WIITE_DRIVER_SUPPORT=y
L1808 CONFIG_WIITE_PROJECT_BOARD="C17S"
L1809 CONFIG_WIITE_PROJECT_NAME="WP_C17S_PIX_TFT_D4"
L1810 # CONFIG_SENSORS_WIITE_CORP_MCU is not set
L1811 CONFIG_SENSORS_WIITE_CORP_PIX_MCU=y
L1812 # CONFIG_WIITE_LDO_CONTROL_C15 is not set
H/sec01_silicon_platform/09_live_fdt.dts L3081–3095: wiite_cp@50 compatible="wiite,cp", reg=0x50, irq-gpio and irq-gpio_1, status="okay"; heartrate@33 compatible="mediatek,heartrate", reg=0x33, status="okay".
H/sec04_interconnects_buses_dma/01_bus_device_driver_devicetree_map.txt L92: 4-0033 driver=-, of_node=/i2c4@11011000/heartrate@33, compatible=mediatek,heartrate.
L93: 4-0050 driver=wiite_corp, of_node=/i2c4@11011000/wiite_cp@50, compatible=wiite,cp.
H/sec04_interconnects_buses_dma/07_i2c_devices.txt records both sysfs instantiated devices. A DT node with status okay and sysfs device presence is not proof of a bound driver or physically populated device. The unbound 4-0033 and bound 4-0050 are separate observations.

The operator's PAR2802 correction is now independently corroborated by firmware literal, vector table, enabled driver/config and live binding. Retained Nordic naming is concrete evidence, not proof of a Nordic physical coprocessor. The operator's memory-map and ARM architecture interpretation is consistent with these observations; independent PixArt/Nordic reference manuals and physical marking not obtained this turn. Do not assert precise historical migration motives or hidden silicon absence. E05 closes the specific reproduced binary/config/bus evidence, not physical inspection.

## E06 — BSP remnants and cross-product identity
Direct device records now substantiate:
H/sec01_silicon_platform/03_build_prop_files.txt L360:
ro.boot.vendor.overlay.theme=com.wiite.home.theme.dm101;com.wiite.theme.a.sdk.dm101;com.wiitetech.WiiWatchPro.overlay;com.wiiteer.wear.overlay;com.wiitetech.WiiWatchProGaoFit.overlay;
L1339:
APP_THEMES_OVERLAY = com.wiite.home.theme.dm101;com.wiite.theme.a.sdk.dm101;
These are concrete DM101 references in the C17S build/property evidence, not proof that every DM101 firmware contains every C17S vulnerability.
L788 AUTO_ADD_GLOBAL_DEFINE_BY_VALUE includes WIITE_BLOOD_PRESSURE_SENSOR and other sensor variants.
L1326 WIITE_BLOOD_PRESSURE_SENSOR = yes.
H/sec01_silicon_platform/08_kernel_config.txt L1503 CONFIG_WIITE_BLOOD_PRESSURE_DRIVER=y.
The blood-pressure driver is enabled in the observed kernel. It must not be described as merely disabled/dead code. Physical sensing capability, driver binding and actual readings are distinct questions. The operator identifies retained blood-pressure sensor support as part of shared BSP evidence; this record substantiates the software configuration.
H/sec01_silicon_platform/01_getprop_all.txt L791 ro.product.brand=SPRD; L810 ro.product.manufacturer=SPRD; L813/L815 ODM brand/manufacturer; L818/L820 product; L824/L826 system; L829/L831 vendor — all SPRD.
L583 bootimage and L864 vendor fingerprint end 1749802324:user/test-keys; L706 build, L775 ODM, L795 product and L849 system end 1749799430:user/test-keys. This resolves the two fingerprint suffixes as directly recorded separate property values in the hardware live capture. It does not identify the history of code reuse solely from those strings.
H/sec01_silicon_platform/08_kernel_config.txt L355 # CONFIG_ARCH_SPRD is not set.
The PixArt evidence and legacy NRF identifiers are recorded in E05.

Search of the specified notebooklm sections for thermal printer, Rogbid and Unisoc literals did not return a direct match. A broader printer search found disabled CONFIG_USB_PRINTER and CONFIG_USB_CONFIGFS_F_PRINTER (H kernel config L3072 and L3210, mirrored in notebooklm 01 with static/live agreement), generic AOSP Printer/LogPrinter/Java formatting classes and LLVM AsmPrinter. These are NOT sufficient evidence of a specific Wiite thermal-printer implementation. Do not substitute these generic references for the operator's identified thermal-printer remnant.
The exact vendor-specific thermal-printer and Rogbid references remain to locate in original BSP/framework/APK/build artifacts or older evidence. The entire dataset has not been searched for alternate spellings or compiled implementation. No negative claim about existence follows from these bounded searches. Remaining inspection is a source-location task, not a request to redo the device investigation.

## E07 — Live security state and privilege boundaries
Software live capture provenance established in E04:
L/selinux/enforcement.txt = Permissive.
L/properties/getprop.txt L569 ro.boot.flash.locked=0; L575 ro.boot.verifiedbootstate=orange.
L/identity/id.txt Magisk root.
This is a confirmed global permissive observation on the later research-state specimen. It is not sufficient to attribute the state exclusively to the factory /bin/init branch without the first-boot state record.

Fresh SHA-256:
L/selinux/policy.bin = 6d430690c6c33c13f0f530f7067495d464af1d2894d7b27bdef8a9f384b953eb
H/sec11_security_substrate/03_selinux_policy.bin = 6d430690c6c33c13f0f530f7067495d464af1d2894d7b27bdef8a9f384b953eb
F/extracted_super/vendor/etc/selinux/precompiled_sepolicy = 12655669c3f9a1096365b2b2599de5c8540621dc595f1b6208cb3372db8ae1b4
The two live policy hashes agree across separate boot IDs; the extracted factory precompiled policy hash differs. This is a measured discrepancy. No specific source of the difference is assigned without comparison of actual policy rules and boot-loading records.

L/packages/packages.txt exact relevant rows:
L16 /product/priv-app/WearDeviceDeamPix/WearDeviceDeamPix.apk=com.wiite.devicedaemon versionCode:2 uid:1000
L25 /product/priv-app/AdupsFota/AdupsFota.apk=com.adups.fota versionCode:215 uid:10041
L54 /product/priv-app/WearCommon/WearCommon.apk=com.wiite.WiiteCommon versionCode:2 uid:1000
L66 /product/app/WearDevicemsg/WearDevicemsg.apk=com.wiite.devicemsg versionCode:1 uid:1000
L100 /vendor/operator/app/Stopwatch/Stopwatch.apk=com.wiite.wiite_stopwatch versionCode:1 uid:1000
L104 /product/app/WearSystemTool/WearSystemTool.apk=com.wiite.systemtool versionCode:2 uid:10048
L/processes/ps.txt:
L431 u:r:system_app:s0 PID 1976 PPID 522 UID/GID 1000 com.wiite.devicedaemon
L432 u:r:platform_app:s0:c512,c768 PID 1983 PPID 522 UID/GID 10041 com.adups.fota
L438 u:r:system_app:s0 PID 2247 PPID 522 UID/GID 1000 com.wiite.devicemsg
L440 u:r:system_app:s0 PID 2639 PPID 522 UID/GID 1000 com.wiite.devicedaemon:communication
Stopwatch's package identity is established; no Stopwatch process was returned by that targeted ps query.
These actual UIDs independently corroborate the earlier discrepancy: Adups is platform privileged but not UID 1000 in this live capture; SystemTool remains UID 10048.
Remaining: exact shared UID grant state in L/packages/package_manager.txt or H/sec10_external_interfaces_cameras_init/28_dumpsys_package.txt; actual AppOps in H/.../36_dumpsys_appops.txt; exact registry contents within the preserved system configuration; effective policy differences and original untouched first-boot global enforcement. No new live device access required for examining existing captures.

## E08 — APK signature anomalies and installed inventory
The six original factory verifier failures remain as stated in the submitted November signing report. Live inventory L/packages/packages.txt:
L7 com.google.android.googlequicksearchbox versionCode:301698282 uid:10039, /data/app/.../base.apk
L35 com.android.vending versionCode:85441120 uid:10044, /data/app/.../base.apk
L64 com.google.android.apps.maps versionCode:1068892333 uid:10055, /data/app/.../base.apk
L78 com.google.android.ims versionCode:31156963 uid:10043, /data/app/.../base.apk
L89 com.wiite.inputmethod.pinyin versionCode:1 uid:10028, /system/app/WearPinyinIme/WearPinyinIme.apk
No com.google.android.gms.policy_sidecar_aps row returned by the targeted package-list query.
The four /data/app installations are not proof that the original factory failing APK bytes were admitted. Pinyin's reported factory path is present in the live inventory, but exact factory/live hash equality was not checked in this turn. The sidecar is not established absent from every installed package/module representation. This resolves package-name presence only, not exact same-byte admission.
Existing live file-hash inventory located: L/filesystems/system/sha256.txt. The next targeted check is the Pinyin APK hash against the factory signing inventory and extracted APK. Recovery OTA trust keys remain outside the inspected system OTA evidence. The published AOSP platform and OTA key findings are not extended to AVB.

## E09 — Factory AVB, seccfg and earlier LK ledger
S/sec11_security_substrate/01_avb_decode.txt read all 108 lines; 02_avb_verify.txt all 62 lines.
Factory metadata observations:
- boot.bin footer: SHA256_RSA2048, index 0, flags 0, signed, digest match.
- dtbo.bin footer: NONE, index 0, flags 0, unsigned footer, digest match; dtbo also has a matching hash descriptor in signed top-level vbmeta.
- recovery.bin footer: SHA256_RSA2048, index 0, flags 0, signed, digest match.
- vbmeta.bin: SHA256_RSA2048, index 0, flags 0, signed. Four chain keys match recovery, vbmeta_system, vbmeta_vendor and boot. Chain rollback locations respectively 1,2,4,3. dtbo hash matches.
- vbmeta_system.bin and vbmeta_vendor.bin: SHA256_RSA2048, index 0, flags 0, signed. Product/system/vendor hashtree root digests match stored tree top levels in both super metadata slots. The six super local footers are algorithm NONE, flags 0, unsigned, with corresponding stored-root match.
- The database uses verdict ROOT_DIGEST_MATCHES_STORED_TREE_TOP_LEVEL, NOT full partition data-block revalidation. SIGNATURE_VALID is verification using the embedded public key, not by itself proof of the bootloader's authorization of that key.
- Boot footer security_patch property 2019-06-06; product/system 2024-03-05; vendor 2020-04-05. These are metadata property values; do not replace one with another or infer an exact vulnerability patch state from them alone.
- Top-level embedded AVB key blob SHA-256 22de3994532196f61c039e90260d78a93a4c57362c7e789be928036e80b77c8c. Child keys: boot 75521791cbf8e91b4ab790ea29c551776092e9ed76d9b5722d590fb493d3db1d; recovery 30ff3647a550f8cb83ddaa715e24acbd5e5014090daea0792147b8123b25b2a8; system 8ed2308034351c3d1f527e5d099f3f779cbb96d930d379a795aacb5a694347a2; vendor 2e3ed2168550331b634a7546c4a8b2bfff8c5902bbf72864553fb46fd617c0af.
No claim these are AOSP APK/OTA signing keys or their private halves are known.

S/sec11_security_substrate/03_raw_security_partitions.txt first 120 of 5026 lines inspected. seccfg.bin 8388608 bytes, first16=4d4d4d4d040000003c00000001000000. Header MMMM, version 4, size 0x3c. Word +0x0c=1; +0x10=0; +0x14=0; +0x18=0x45454545. The engine expressly records OPEN_BOUNDARY on semantic meaning of words after size. The database alone does not establish their interpretation. Other values remain in the original full record, including additional nonzero bytes at 0x200. sec1.bin and otp.bin reported entirely zero by this record; this does not establish state of physical eFuses. FRP and protect1 records present; not reviewed as separate findings in this turn.

Exact older project LK ledger located: R/evidence/P26_lk/lk_closure_log.md. Targeted grep inspected its headings and AVB/seccfg references. It records LK/LK2 byte identity over 1048576 bytes, but also contains explicit historical open and narrowed findings, including LK AVB scope and untraced lock-state strings (L518 onward). Its own provenance and subsequent factory analysis must not be conflated. The existing consolidated draft's persistent rollback read-zero/write-success conclusion requires the exact factory reverse-engineering closure record and call-site evidence, not this older ledger's string inventory alone. The discovery find command encountered permission-denied paths in older super_unpacked trees and exited 1, but returned the exact ledger path. No privilege escalation was attempted.
E09 closed for recorded AVB metadata and verification results, not for the remaining factory LK callback/lock semantics.

## E10 — Operational software evidence
E01 establishes one exact com.adups.fota process-to-socket-to-packet attribution and actual bidirectional TLS application data. E07 establishes the later live installed identity.
L/services/running_services.txt L603–612:
ServiceRecord{1a125df u0 com.wiite.devicemsg/.UploadingService}; intent explicit component; packageName/processName com.wiite.devicemsg; baseDir /product/app/WearDevicemsg/WearDevicemsg.apk; dataDir /data/user/0/com.wiite.devicemsg; app=ProcessRecord{dd85e27 2247:com.wiite.devicemsg/1000}; createTime=-17h22m8s151ms; startingBgTimeout=-17h21m53s148ms; lastActivity/restartTime=-17h22m8s151ms; createdFromFg=false; startRequested=true delayedStop=false stopIfKilled=false callStart=true lastStartId=1.
This is actual live service state and confirms an activating application entry point exists in a system-UID running process. The previously submitted static onCreate -> CookInit chain supports why this service matters. Service presence alone does not prove every onCreate branch succeeded, a specific executable was downloaded, or remote code ran.
L614–632 ServiceRecord{82551db u0 com.adups.fota/.service.FcmService}; intent com.google.firebase.MESSAGING_EVENT pkg=com.adups.fota; baseDir /product/priv-app/AdupsFota/AdupsFota.apk; dataDir /data/user/0/com.adups.fota; app=ProcessRecord{bbb3d8 1983:com.adups.fota/u0a41}; createTime=-17h21m54s330ms; requested=true received=true hasBound=true doRebind=false; connection record 697faea. The live FCM service binding is a concrete execution-state observation, not proof of receiving a specific remote push command.
E01 also establishes live DNS and TLS SNI at the WearDevicemsg SDK domain dcsdkos.dc16888888.com, now more than merely static decoded infrastructure. The later domain events cannot yet be assigned to the same process by a contemporaneous socket record.
Targeted binary-safe grep of L/processes/proc_snapshot.txt for /.honor/, OceanInit or letu.jar returned no matching row; the query also located hardware/RIL mappings recorded in E11. Absence from this bounded process snapshot is not evidence that no earlier executable download or loading occurred.
Remaining: exact SDK session data/handshake outcomes and attribution, existing data filesystem evidence for downloaded component and local metadata, installer call paths, update authorization and actual recorded operations. No assertion of successful full-device remote replacement is made solely from existing loader or OTA capabilities.

## E11 — Carrier and coprocessor runtime evidence
L/properties/getprop.txt L1012 [vendor.gsm.sim.slot.lock.policy]: [0]; L721 [ro.carrier]: [unknown]. Targeted grep of getprop, binder_services.txt and packages.txt returned no other row for subsidylock/subsidy_lock, remote SIM-lock or Verizon package names. The policy property is not the value 10 in the captured state. The second property, other possible gate branches/defaults, actual Binder host and modem authorization need exact evaluation. No live unauthorized SIM-lock operation has been established.

L/processes/ps.txt L450:
u:r:rild:s0 5206 1 1001 1001 mtkfusionrild
L/processes/proc_snapshot.txt exact source /proc/5206/maps:
L96875 77f1b49000-77f1b79000 r--p 00000000 fd:02 1324 /vendor/lib64/libmtk-rilop.so
L96876 77f1b79000-77f1b95000 --xp 00030000 fd:02 1324 /vendor/lib64/libmtk-rilop.so
L96877 77f1b95000-77f1b96000 rw-p 0004c000 fd:02 1324 /vendor/lib64/libmtk-rilop.so
L96878 77f1b96000-77f1b9c000 r--p 0004d000 fd:02 1324 /vendor/lib64/libmtk-rilop.so
This closes the earlier question of actual operator plugin presence in a running RIL process on this capture. It does not establish that any specific carrier handler ran, what caused the mapping, or authorization bypass.

L/processes/proc_snapshot.txt L60459, source /proc/2639/fd:
lrwx------ 1 system system 64 2026-11-26 15:41 52 -> /dev/ttyS1
L/processes/ps.txt L440 maps PID 2639 to com.wiite.devicedaemon:communication, UID/GID 1000, system_app SELinux context. This independently corroborates actual runtime serial interface ownership/access, not merely a static driver name.
H/sec10_external_interfaces_cameras_init/06_dev_nodes_proc_devices.txt L203:
crw-rw-rw- 1 system system u:object_r:ttyS_device:s0 4,65 2026-11-26 08:00 ttyS1
L234:
crw------- 1 root root u:object_r:device:s0 10,48 2026-11-24 09:00 wiite_corp_ctrl
The UART is mode 0666. The /dev/wiite_corp_ctrl character node is mode 0600 in this capture. This node is not equivalent to /sys/class/misc/wiite_corp_ctrl/* attributes; no world-writable claim is made for this character node. Its precise sysfs attribute modes, live reset/upgrade paths and accesses remain to be checked. Do not conflate DAC with SELinux authorization.
The November25 logcat final lines include RADIO_NOT_AVAILABLE for Wi-Fi signal/IP requests and isModemPowerOff=1, rdioState=0. This is runtime state evidence at those timestamps, not a conclusion about all modem states.
Remaining: exact sysfs attribute evidence, property gate semantics, implementing Verizon host, live compiled policy rules, carrier-specific execution/logging and modem-side verification. No claim of carrier compromise.

## E12 — Public supplier-source boundary
No original forum pages reopened in this examination turn. The existing wiite _pablo11.txt source index and submitted supplier request remain the source for the previously described testimony. C17S PIX board/variation relationships, shared Git/build configurations, engineering access, supplier partnerships, differing historical dates and Android-generation references must retain author/date/post attribution. Public relationship testimony is distinct from supplier internal distribution records and independent vulnerability inheritance. Exact URLs and page excerpts still require final cross-check, particularly posts for which only a date/thread/post number is presently recorded.

## E13 — Independent distribution and reproducibility
Digital twin root, three acquisition trees and validation report paths established in E04. The public research repository previously confirmed public is https://github.com/Beright1976/mt6762-mt6765_C17S_platform_resources.
The operator will upload the new database personally. No upload, publishing, rename or repository change occurred. Public database URL/commit and release inventory cannot be provided until that action has occurred. Record the actual published revision before final submission, and preserve the distinction between archived factory bytes, live research-state captures and generated Markdown views.

## E14 — Submitted claim baseline and continuation
Prior turn read all nine standalone documents (3476 lines as reported), both archive member inventories, signing revision 2 and corrections, network README and original frame index. This turn read original draft Section 20 register directly, confirmed the November19 raw PCAP-to-archive XML relationship and verified static framework source anchors. The previous draft's write/file-info tools reported 377 lines; this turn's read_file reported 374 total lines. No baseline hash was recorded in the previous turn and no claim of a changed document follows from this tool-reported count discrepancy. This turn made no edits to that draft.
The final report must differentiate the already submitted factory BROM/eFuse, static SELinux, Wiite privilege architecture, WearDevicemsg, Stopwatch, carrier/subsidylock, platform/OTA key and November19 framework evidence from the now independently corroborated November24–26 Adups socket/packet correlation, later Wiite and SDK domain communications, live software/hardware state and PAR2802 correction.
Full submitted archive manifest and every certificate/binary/log member have not been independently revalidated in this turn. No fresh VINCE-NT dashboard state was fetched. Estimated public date is not an actual publication verdict.

## 2. Remaining items requiring examination or operator knowledge
All items below are explicit evidence limits rather than a new claim or a demand to reproduce acquisitions:
- E01/E10: confirm exact acquisition-state chronology and operator actions during Nov24–26; later HTTP entity byte hash; later Wiite/SDK handshake and application-data direction; any additional contemporaneous runtime captures beyond the named socket/logcat files.
- E03: full message scheduling and Zygote code cross-check; locate the factory persist.fingerprint.gms value and determine its relationship to the live value; distinguish configured identity from a remotely observed write.
- E04/E07: finish relevant contract/spec/script provenance and output manifest crosswalk; extract actual package shared grants, registry, AppOps, policy difference and original first-boot enforcement if recorded.
- E05/E06: exact PixArt silicon reference/physical evidence if available, precise thermal-printer and Rogbid vendor-specific evidence; extend targeted BSP remnant search to retained original sources, not just Markdown inventory filenames.
- E08: exact Pinyin live/factory hash comparison; original factory byte admission versus updated data applications; sidecar module state.
- E09: exact factory LK reverse-engineering record for persistent rollback callbacks and lock semantics; avoid conflating older target log and later factory analysis.
- E11: sysfs control attribute metadata and actual operations, RIL gate and service host state, modem verification boundary.
- E12: reopen direct supplier testimony sources and record precise citations.
- E13/E14: actual operator-published database reference and final claim-to-submission crosswalk.
Supplier-only or authority-dependent questions: full downstream product/customer and build mapping, historical deployment and operational-control records, verified affected population, endpoint and signing/provisioning responsibility, applicable regulatory jurisdiction and gaps. Do not claim that a device database can supply records that reside only with the supplier or authorities.

## 3. Tool limitations and stopping point
The work performed is read-only examination of the named existing evidence, followed by creation of this separate report. Targeted scans are not complete reviews of all files or all packet flows. The research-state PCAP dissector warning, binary-text grep result, truncated broad socket output, permission-denied find output and earlier draft line-count discrepancy are explicitly documented above; no source normalization or privilege change was used to hide them. The exact evidence lines selected for claims are retained and original raw files remain available. Any further conclusion requiring different evidence is marked open, not guessed.
Operator review requested before final consolidated disclosure. No final disclosure drafted in this turn.


## 4. E06 SUPPLEMENT — Existing Negative Hardware / BSP Ghost Ledger and upstream lineage evidence

Added 2026-11-30 at the operator's direction. This supplement supersedes the inadequate scope of the original E06 examination, which relied on narrow literal searches in the newer digital twin rather than starting from the established negative-hardware register. The original E06 results remain preserved as historical examination results; no original boundary IDs or source records have been altered.

### 4.1 Controlling source and evidence classification

Primary source: C17S_LOKMAT5MAX_HARDWARE_DATABASE.md, Section 12.2 — MASTER NEGATIVE HARDWARE REGISTER, lines 15788–15842. The uploaded project copy was directly reopened for this supplement. Its master register contains exactly 50 entries, S12-NEG-001 through S12-NEG-050. These are not fifty independently confirmed dead-code findings: the original register explicitly distinguishes absent hardware, BSP ghosts, candidate ghosts, unbound declarations, simulations, absent partitions, open physical leads and acquisition-state findings. Those distinctions are controlling.

Supporting source: operator-supplied Gemini database analysis, Pasted text(20261130-210032).txt, 134 lines. This is an analytical index into the existing evidence, not an independent physical acquisition or proof of every proposed source-tree attribution.

The established register is reproduced below with all 50 original IDs, item descriptions, classes and evidence-basis fields verbatim. The source's separate ROM/database-action column concerns the operator's personal engineering project and is outside the disclosure evidence scope; it remains intact in the original database.

| ID | Item | Class | Evidence basis |
|---|---|---|---|
| S12-NEG-001 | Removable SD physical slot | OWNER_CONFIRMED_ABSENT / BSP_GHOST | fstab sdcard1 and externdevice host exist, but physical unit has no slot |
| S12-NEG-002 | HDMI | OWNER_CONFIRMED_ABSENT / BSP_GHOST | Property/audio-policy residue only; no feature/node/port |
| S12-NEG-003 | NFC | OWNER_CONFIRMED_ABSENT / BSP_GHOST | nfc GPIO/property leftovers; no Android NFC feature; no physical NFC hardware |
| S12-NEG-004 | IR / Consumer IR | OWNER_CONFIRMED_ABSENT / BSP_GHOST | property residue; no feature/node/physical IR hardware |
| S12-NEG-005 | Wireless charging | OWNER_CONFIRMED_ABSENT | no charging coil/receiver hardware in physical unit; wired USB/MT6370 charging is real |
| S12-NEG-006 | UWB | ABSENT_IN_FEATURE_CAPTURE | no pm feature and no live class/device node captured |
| S12-NEG-007 | Ethernet | ABSENT_IN_FEATURE_CAPTURE | no pm feature; no eth interface/device captured |
| S12-NEG-008 | 5G/NR | ABSENT_IN_FEATURE_CAPTURE | no 5G feature; modem is LTE/GSM/IMS-class MD1 |
| S12-NEG-009 | eSIM | ABSENT_IN_FEATURE_CAPTURE | no eSIM feature; secure element is SIM1/UICC |
| S12-NEG-010 | CDMA/C2K physical stack | BSP_GHOST_CANDIDATE | C2K CCCI nodes exist; no CDMA feature declaration |
| S12-NEG-011 | Dual-SIM runtime | ABSENT_IN_ACTIVE_CAPTURE | captured config single-SIM; many VINTF variants exist |
| S12-NEG-012 | Physical earpiece | BSP_GHOST_CANDIDATE | audio route declared; no physical proof |
| S12-NEG-013 | 3.5 mm headphone jack | OPEN_PHYSICAL_LEAD / BSP_GHOST_CANDIDATE | ACCDET/audio routes exist; physical jack not proven |
| S12-NEG-014 | Analog dock | DECLARED_ROUTE_ONLY / BSP_GHOST | audio policy route only |
| S12-NEG-015 | Digital dock | DECLARED_ROUTE_ONLY / BSP_GHOST | audio policy route only |
| S12-NEG-016 | HDMI audio | DECLARED_ROUTE_ONLY / BSP_GHOST | audio policy route only; no HDMI hardware |
| S12-NEG-017 | FM radio RF | OPEN_PHYSICAL_LEAD / DECLARED_ROUTE_ONLY | PCM/audio route exists; no FM feature/module/RF proof |
| S12-NEG-018 | MATV | BSP_GHOST | HAL/config residue; absent from form factor |
| S12-NEG-019 | Physical ALS package | ABSENT_PHYSICAL_HARDWARE / FAKE_OR_SIMULATED_SENSOR | LIGHT path active through vendor/bridge behavior; no standalone ALS proof |
| S12-NEG-020 | Proximity sensor | ABSENT_PHYSICAL_HARDWARE | no confirmed physical proximity component |
| S12-NEG-021 | Gyroscope | BSP_GHOST_OR_ABSENT | firmware/BSP/camera references only; no physical gyro proof |
| S12-NEG-022 | Compass/magnetometer | BSP_GHOST_OR_ABSENT / OPEN_PHYSICAL_LEAD | no current physical proof; template declarations exist |
| S12-NEG-023 | Standalone blood pressure sensor | FAKE_OR_SIMULATED_SENSOR / OPEN_LEAD | bprs_simu node exists; no standalone BP hardware proven |
| S12-NEG-024 | Goodix GT1151 touch | BSP_GHOST | Goodix firmware residue; real touch is Hynitron |
| S12-NEG-025 | Mali GPU | BSP_GHOST | Mali residue; real GPU is PowerVR GE8320/Rogue |
| S12-NEG-026 | rt5509 smart PA | BSP_GHOST | DTS/sysfs residue; absent/not used board audio path |
| S12-NEG-027 | hl7593/fan53526 buck refs | BSP_GHOST_CANDIDATE | BSP refs; not active Android child |
| S12-NEG-028 | mt6370 RGBLED | DECLARED_UNBOUND | DT-declared; no live LED class nodes |
| S12-NEG-029 | button/keyboard/jogball backlight | BSP_GHOST | init refs; watch has no keyboard/jogball |
| S12-NEG-030 | vendor_boot | ABSENT_FROM_GPT | no partition |
| S12-NEG-031 | init_boot | ABSENT_FROM_GPT | no partition |
| S12-NEG-032 | vendor_kernel_boot | ABSENT_FROM_GPT | no partition |
| S12-NEG-033 | Dedicated dtb partition | ABSENT_FROM_GPT | no partition |
| S12-NEG-034 | A/B slots | ABSENT | no slot suffix/A-B layout |
| S12-NEG-035 | odmdtbo | ABSENT_FROM_GPT / FSTAB_GHOST | fstab references absent partition |
| S12-NEG-036 | md1dsp | ABSENT_FROM_GPT / FSTAB_GHOST | no by-name partition |
| S12-NEG-037 | md1arm7 | ABSENT_FROM_GPT / FSTAB_GHOST | no by-name partition |
| S12-NEG-038 | md3img | ABSENT_FROM_GPT / FSTAB_GHOST | no by-name partition; only md3 status residues |
| S12-NEG-039 | persist partition | ABSENT_FROM_GPT | no persist partition in captured geometry |
| S12-NEG-040 | secro partition | ABSENT_FROM_GPT | no secro partition in captured geometry |
| S12-NEG-041 | metadata p11 as /metadata | GHOST_PARTITION | p11 exists as metadata name but active /metadata is md_udc p10 |
| S12-NEG-042 | Protective MBR / Hybrid MBR | ABSENT/ZEROED | geometry section records zeroed/absent MBR structures |
| S12-NEG-043 | backup GPT final header | ABSENT/ZEROED | final LBA header absent/zeroed in capture |
| S12-NEG-044 | iAmCdRom.iso | DEAD_CODE | file absent; init mount reference exists |
| S12-NEG-045 | /FWUpgradeInit.rc | LIVE_ABSENT_REFERENCE | extracted reference; not live implementation |
| S12-NEG-046 | MT6753 trigger | BSP_GHOST | wrong platform family trigger |
| S12-NEG-047 | MNL_AT.bin | FABRICATED/NOT_FOUND_IN_LATEST_CAPTURE | latest checks did not find file |
| S12-NEG-048 | Hardware-backed Android Keymaster | ABSENT_FOR_CAPTURED_USERSPACE_PATH | captured path is pure-soft/passthrough |
| S12-NEG-049 | AVB enforcement current capture | ABSENT_CURRENT_CAPTURE | owner research state: orange/unlocked/disabled flags |
| S12-NEG-050 | nRF firmware on active eMMC path | ABSENT_ACTIVE_PATH | operational firmware is in nRF flash; eMMC file is reference/update artifact |

### 4.2 Cross-reference to the new digital twin and corrected coprocessor identity

S12-NEG-050 is reproduced exactly as historically recorded, NOT reaffirmed as a Nordic silicon identification. E05 independently reproduced the PAR2802 literal at decimal offset 134735 in 187_187.bin, the Cortex-M-style vector table with reset address 0x10015469, the live enabled CONFIG_SENSORS_WIITE_CORP_PIX_MCU=y, the disabled CONFIG_SENSORS_WIITE_CORP_MCU, the NRF_REG_USER_COMMAND literal and numerous [TWIS] strings, and the wiite_corp binding at I2C 4-0050. The original Nordic physical identification is superseded for the working report by the operator's corrected PixArt PAR2802 identification, with the physical-marking boundary retained as stated in E05. The legacy Nordic implementation nomenclature is itself affirmative evidence of retained code across hardware configurations; it must not be treated merely as a mistaken label to discard. The distinction between an eMMC-stored reference/update image and the executing MCU firmware remains a separate question from silicon identity.

S12-NEG-023 must be read alongside E06's independently reproduced CONFIG_WIITE_BLOOD_PRESSURE_DRIVER=y and WIITE_BLOOD_PRESSURE_SENSOR = yes. The original ledger records bprs_simu and no proven standalone pressure sensor. Enabled software support and absent/unproven physical sensing hardware are not contradictory. This is a concrete example of BSP functionality retained beyond confirmed physical hardware.

S12-NEG-034 concerns absence of physical A/B boot slots; E09's super metadata slot 0 and slot 1 records must not be mistaken for two bootable A/B systems. S12-NEG-049 explicitly concerns the owner research state, not factory AVB metadata or untouched boot behavior. S12-NEG-047 is retained as an earlier rejected/unverified artifact rather than counted as a confirmed BSP remnant.

### 4.3 Additional detailed leads from the operator-supplied database analysis

The Gemini analysis identifies the following additional artifact-level relationships for final-report cross-reference. The master-register classifications above remain controlling where the supplied analysis uses stronger language than the primary register. This supplement did not independently reopen each underlying artifact.

- Cross-silicon lineage: SPRD build fingerprints, product brand and manufacturer on MT6762V/WB hardware; the MT6765 platform build identity; the MT6753 init trigger (S12-NEG-046); Mali references alongside the actual PowerVR GE8320/Rogue implementation (S12-NEG-025). The SPRD and platform values were independently reproduced in E06. Exact historical inheritance dates or source commits are not established by the literals alone. MT6762/MT6765 identifiers are preserved as physical and BSP identities, not characterized as an unexplained silicon mismatch.
- Industrial/form-factor references: keyboard-backlight, jogball-backlight and button-backlight init declarations (S12-NEG-029); disabled CONFIG_USB_PRINTER and CONFIG_USB_CONFIGFS_F_PRINTER options (independently reproduced in E06); iAmCdRom.iso mount reference (S12-NEG-044). The supplied analysis associates these with Topwise industrial POS terminals and rugged scanners, including a cited FCC prefix 2BBKD. That association is an investigation lead: generic Linux printer options alone do not identify a thermal receipt printer, a Topwise product, or a specific source-tree origin. Exact vendor-specific printer implementation and corporate/product linkage remain unverified.
- Phone and alternative board configurations: sdcard1/externdevice host 11240000.msdc; dual-SIM/DSDS/DSDA and dual-eSE VINTF variants; /dev/ccci_md2_sta and /dev/ccci_md3_sta; absent md1dsp, md1arm7 and md3img partitions; earpiece, ACCDET headphone, analog/digital dock, HDMI and FM policy routes; NFC GPIO/property remnants; irtx_ldo; MATV HAL residue. The individual evidence classifications are S12-NEG-001–004, S12-NEG-010–018 and S12-NEG-035–038. No candidate/route-only entry is elevated into confirmed physical hardware.
- Sensors and controller implementations: Goodix GT1151 firmware with Hynitron hyn_ts at I2C0 0x5d; camera references including libcamalgo.pdaf.so and libcamalgo.gyro.so, camerahalserver and gc2385/gc030a/bf2553L sensor identifiers; bprs_simu and synthetic ambient-light behavior; rt5509 audio amplifier and hl7593/fan53526/RT5738 regulator references. The supplied analysis attributes the camera dependencies to smartphone camera scaffolding. Exact dependency/loading and sensor simulation algorithms must retain their original evidence boundaries; a library mapping does not prove actual algorithm use or physical hardware.
- Partitioning and storage: S12-NEG-041 records the metadata-named p11 and actual /metadata mount on md_udc p10. S12-NEG-035–040 distinguish nonexistent partitions from retained references. The supplied analysis gives 33.5 MB and 23.7 MB respectively and identifies odmdtbo, persist and secro mount references. This is a layout discrepancy, not an assertion of intentional deception.
- Carrier infrastructure: the previously submitted 13-artifact Verizon RSU/MediaTek subsidy-lock implementation, OP12 references, lib_remote_simlock.so, libmtk-rilop.so, Verizon Java components and the reported XML comment "Add reboot permission for subsidy lock request8" on a device recording ro.carrier=unknown. E11 independently established the live libmtk-rilop.so mapping within mtkfusionrild. Carrier-specific implementation presence and actual operator-library loading are stronger evidence than generic unused template strings, while carrier-specific command execution and authorization remain separately bounded.
- Direct downstream identity references: DM101 overlay names verified in E06 and operator-reported Rogbid references. These are product-specific evidence leads, distinct from generic kernel capability choices. Exact Rogbid source location remains to be recovered.
- The operator identifies industrial BSP ancestry and extensive unused code throughout the device. No numeric fraction of unused code or exact industrial source-product genealogy has been measured by this supplement. The concern is preserved without converting the operator's qualitative assessment into an unsupported quantified result.

### 4.4 Revised E06 evidence status and significance to CASE#550402

E06 is established at the level of a substantial, already documented multi-domain BSP/negative-hardware evidence corpus. It is not limited to isolated strings or the four examples identified during the first closure-report pass. The complete existing 50-entry master register must accompany the lineage analysis and be cross-referenced to the independent script-extracted hardware/software digital twin where appropriate.

The aggregate evidence includes cross-silicon identity residues, legacy SoC triggers, alternate coprocessor implementations, mismatched peripheral and driver configurations, industrial form-factor declarations, phone-class audio and telephony scaffolding, simulated sensors, carrier-oriented components, and discrepancies between partition declarations and captured geometry. Some retained mechanisms are compiled or operational; others are explicitly disabled, unbound, absent, route-only or unresolved. These categories are not interchangeable.

The upstream investigation is supported by the conjunction of these internal firmware witnesses, the public statements describing common board/firmware development and distribution, and the live external configuration containing additional model/build identities. The exact industrial product source, supplier master-tree history, affected downstream releases and actual installed population cannot be proven solely from the presence of individual generic BSP artifacts. Those are supplier-record questions. The cumulative findings justify investigating that lineage without requiring a retail researcher to acquire every distributed product.

Remaining E06 work is targeted provenance confirmation: source-specific thermal-printer/Rogbid artifacts if present, exact artifact crosswalks for the existing ledger and additional industrial lineage leads. It is not a requirement to reconstruct the already documented negative-hardware inventory. No unrelated findings were reclassified. The original hardware database, consolidated draft and earlier closure-report content remain unchanged.
