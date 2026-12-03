Subject: CASE#550402 — Request to Add Wiite as Upstream BSP and Firmware Supplier


This is my first coordinated vulnerability disclosure, and I need some guidance on how to participate in the collaboration for CASE#550402.

I am a retiree, and this work began as a personal project to build TWRP for my device. I was not conducting a planned security assessment. I used my years of computer and technical experience, and continued persistent investigation to understand and document what I encountered. As the evidence accumulated, I felt I needed to report it. I have very little experience with the disclosure and coordination process itself.

My main concern is making sure the full technical scope is understood. The original report and the hardware and software digital twin databases contain substantial evidence, but they do not contain everything I have since established.

There is also an important addition to the evidence provenance. The original submission describes an earlier research device that was modified during the investigation. I have since traced the relevant findings into a separate factory device that has not been booted since I opened it new. I want to make sure the additional factory-device evidence is clearly distinguished from the earlier research captures and considered in the case.

The upstream Wiite/C17S BSP and firmware distribution remain my central concern. My tracing work identifies connections spanning several watch brands and several years. and possibly other device classes . this should be included in the investigation to determine which products may be compromised with the  bsp and firmware mechanisms. purely because of the scope of the bsp wiite identifiers across devies.

I believe this may represent a much larger supply-chain security failure. I cannot independently determine its full distribution, and I am asking for help establishing that scope through the responsible upstream suppliers, firmware integrators, and downstream vendors.

Could you explain how you would like me to participate from here, how you want the additional factory-device evidence submitted, and whether the upstream BSP and downstream distribution investigation are included in the case scope?
I am requesting that CISA identify, contact, and include Wiite / Wiiteer, and Shenzhen Topwise Communication Co., Ltd. as the upstream board and firmware developer,and the contracted board manufacturer. as  Supplier participants in CASE#550402. i have included all the identiy information i could locate in the devcie and publicly. Along with anythig i thought mght help identify the bsp and firmware 

Upstream Supplier Identity

Shenzhen Wiite Intelligent Technology
Known names: Wiite, Wiiteer, Wiitee
Historical website: https://www.wiiteer.com
Role under investigation: Board design, BSP development, firmware integration, and upstream firmware supply.
Official Corporate Name: Shenzhen Wiite Intelligent Technology Co., Ltd (深圳市威特智能科技有限公司)
Official Web Domain: They operate under Wiiteer, which aligns with their Android package naming structures.
Play Store Developer Handle: Wiite Intelligent Technology Ltd., Coz-Wiite
App Packages Owned by Wiite:
com.wiiteer.wear (WiiWear newer versions)
com.wiitetech.wear (Legacy WiiWear)
com.wiitetech.wiiwatch (WiiWatch)
com.wiiteer.gaofit (GaoFit, their more modern smartwatch companion app)

These records independently establish an identifiable smartwatch-technology company. They are corporate-attribution evidence, not independent proof of C17S BSP ownership.

Direct Device and Firmware Provenance

The following identifiers are recorded in my forensic databases, extracted firmware, and independent factory-state specimen.

Board and product identifiers

- Commercial device: LOKMAT APPLLP 5 MAX
- Device family: C17S
- Board: WP_C17S_PIX_TFT_D4
- Product: full_WP_C17S_PIX_TFT_D4
- ro.product.board=WP_C17S_PIX_TFT_D4
- ro.product.device=WP_C17S_PIX_TFT_D4
- ro.product.name=full_WP_C17S_PIX_TFT_D4
- Recorded build brand and manufacturer: SPRD

Physical hardware and BSP identity

- Physical processor: MT6762V/WB
- Hardware code: 0x766
- Physical hardware property: ro.hardware=mt6762
- Boot hardware property: ro.boot.hardware=mt6762
- Software BSP: MT6765
- ro.board.platform=mt6765
- ro.vendor.mediatek.platform=MT6765
- Recorded bootloader platform argument: androidboot.hardware=mt6765
- Build target: TARGET_BOARD_PLATFORM=mt6765
- Bootloader board target: TARGET_BOOTLOADER_BOARD_NAME=WP_C17S_PIX_TFT_D4
- Kernel: 4.9.190+
- Kernel source lineage: alps/kernel-4.9

Firmware and BSP lineage

- ro.fota.oem=wiiteer6762_10.0
- ro.fota.platform=MTK6762_10.0
- MTK branch: alps-mp-q0.mp1
- MTK release: alps-mp-q0.mp1-V9.48
- Additional BSP release identifier recorded in the original submission: ENDalps-mp-q0.mp1-V9.48_k62v1.64.bsp
- Firmware build: APPLLP_5_MAX_LMT_WTC17S_EN_480_640_V1.5_20250613
- Modem configuration: C17S_LWTG_20210120

Recorded build fingerprint:

SPRD/full_WP_C17S_PIX_TFT_D4/WP_C17S_PIX_TFT_D4:10/QP1A.190711.020/1749799430:user/test-keys



 /system/build.prop contains:

- Line 22: ro.build.display.id=APPLLP_5_MAX_LMT_WTC17S_EN_480_640_V1.5_20250613
- Line 36: ro.build.user=dengjun
- Line 37: ro.build.host=wtsv
- Line 134: ro.fota.platform=MTK6762_10.0
- Line 138: ro.fota.oem=wiiteer6762_10.0
The factory preloader binary contains 13 occurrences of dengjun within embedded development-source paths. One complete path recovered from the boot0 image is:
/home/share/dengjun/mtk_10.0/alps/alps/vendor/mediatek/proprietary/bootable/bootloader/preloader/platform/mt6765/src/drivers/circbuf.c
The same 13 occurrence offsets were independently observed in the preserved boot1 image.

The build-user and source-path identifiers provide specific leads for locating the original development environment and matching the released preloader to upstream source records. They do not, by themselves, identify an individual developer or establish an employer.


Wiite Implementation Connections:

The original submitted report and software digital twin additionally document Wiite integration in multiple Android execution layers:

- Framework: android.content.res.Configuration.isSpecialApp() contains Wiite-specific package-name classification.
- System services: com.android.server.pm.WiitePackageManagerUtil implements registry-driven permission-grant handling.
- Task management: com.wiite.cleantask.AbSharedUtil.isInsideApp() consumes the framework's package classification.
- Privileged applications: Firmware includes com.wiite.devicemsg, com.wiite.devicedaemon, com.wiite.WiiteCommon, and additional Wiite-namespaced system applications.
- Kernel and hardware integration: The device tree and runtime research identify wiite_cp@50, wiite_corp_ctrl, and Wiite-specific sensor and coprocessor-control interfaces.
- Vendor initialization: The examined init.mt6762.rc and init.mt6765.rc configurations contain permissions and ownership settings for the Wiite coprocessor-control interfaces.

The original research-device captures and independent factory-state acquisitions are maintained as separate evidence sources.

Independent Public Attribution to Wiite

On March 26, 2026, a Full Android Watch technical-support collaborator using the name pablo11 publicly stated that:

- Wiite designed the C17S PIX board.
- Topwise was contracted to manufacture the board.
- The same board design, or variations of it, appeared in other smartwatch products.
- The collaborator and his associates were Wiite technical-support partners.
- He possessed the relevant source code and had built firmware from it.

Original discussion:
https://discourse.fullandroidwatch.org/t/lokmat-appllp-5-max-dev-talk/74600

This is identifiable public testimony from a technical collaborator claiming direct knowledge and source-code access. It offers CISA a potential route to the upstream development organization.

The reported distinction is important: Wiite designed the board and supplied the firmware solution; Topwise was contracted to manufacture the board; LOKMAT distributed the branded product.
The precise contractual and legal responsibilities should be established through the suppliers' records.

PUBLISHED TECHNICAL RESOURCES:

Main platform research:
https://github.com/Beright1976/mt6762-mt6765_C17S_platform_resources

WearDevicemsg analysis:
https://github.com/Beright1976/wiite-odm-backdoor-research/blob/6610599dfa8d80d59f8457df0425f64613643885/01_security_findings/weardevicemsg_apk_analysis.md

Stopwatch analysis:
https://github.com/Beright1976/wiite-odm-backdoor-research/blob/6610599dfa8d80d59f8457df0425f64613643885/01_security_findings/stopwatch_apk_analysis.md

AdupsFota analysis:
https://github.com/Beright1976/wiite-odm-backdoor-research/blob/6610599dfa8d80d59f8457df0425f64613643885/01_security_findings/adupsfota_analysis.md


SPECIFIC COORIDINATION REQUESTS.:

Add Wiite's authorized upstream BSP and firmware representatives as Supplier participants in CASE#550402, or explain how their direct participation will be pursued if they are not yet registered in VINCE-NT.

Confirm whether the current investigation includes upstream firmware development and downstream distribution, rather than being limited to the LOKMAT-branded product.

Identify Topwise's manufacturing and security-provisioning responsibilities separately, where relevant, without conflating those responsibilities with upstream BSP/software development.


]
My concern is that the underlying reported mechanisms could remain unresolved if coordination is confined to the downstream retail brand. The affected firmware architecture and its distribution are the subject of the report.

I can provide preserved binaries, exact byte offsets, hashes, build configuration, decompiled implementation paths, device acquisition logs, and additional factory-specimen evidence for independent technical verification.

This request is not intended to remove LOKMAT from the coordination. LOKMAT remains relevant to product distribution and remediation. I am requesting that the upstream organization responsible for the firmware and BSP also participate, so the technical findings can be addressed at their source.

Please confirm whether Wiite has already been contacted and whether the supplier-participation request can be acted upon.

Thank you,

Albert Pittman
beright1976
Reporter — CASE#550402
