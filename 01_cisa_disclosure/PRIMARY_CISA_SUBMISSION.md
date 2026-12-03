WIITE/C17S BSP SUPPLY-CHAIN SECURITY REPORT — FRAMEWORK-LEVEL PACKAGE EXEMPTIONS, PRIVILEGED APPLICATION INTEGRATION, PERMISSION-GRANT MACHINERY, AND PREINSTALLED GOOGLE-CLASSIFIED MALWARE

PRIMARY REPORT AND REQUEST FOR CISA COORDINATION

I am reporting security findings in the Wiite/C17S Android firmware integration examined on the LOKMAT APPLLP 5 MAX. The findings span the Android framework, system services, package-permission machinery, privileged applications, task-management policy, and hardware-control configuration.

The central subject is the BSP and firmware integration connecting these components. The examined implementation contains Wiite-specific framework classification, cleanup exemptions that consume that classification, registry-driven permission-grant machinery, and multiple applications installed under Android system UID 1000. That privileged application set includes WearDevicemsg.apk, which Google classified as malware and blocked on Google Drive, as documented in my June 9, 2026 primary report.

Stopwatch belongs in this platform report because its package, com.wiite.wiite_stopwatch, matches the same framework classification as WearDevicemsg. Its manifest declares the Android system shared UID, debugging, and an exported service. It also bundles utilities for shell execution, device-information access, application management, and IPC. The examined application code separately establishes genuine stopwatch functionality. Its broader operational role must be determined from the actual invocation paths, rather than assumed from either its display name or its bundled libraries.

AdupsFota is connected to the cleanup policy through an explicit package-name exemption. Its primary report documents update/reporting endpoints and push-command handling.

These are specific relationships within the supplied firmware. They warrant investigation of the upstream integration and distribution chain.

I request CISA coordination to identify the responsible software suppliers and firmware integrators, obtain the corresponding BSP and firmware release history, determine which downstream products received the affected implementations, and coordinate remediation across those products.

The central case objective is upstream BSP and firmware distribution. Individual APK removal on one watch does not establish that the framework mechanisms, privileged integration, or downstream distribution have been resolved.

EXAMINED PLATFORM AND IDENTIFIERS

Examined product: LOKMAT APPLLP 5 MAX.
Device/platform designation: C17S.
Board identifier: WP_C17S_PIX_TFT_D4.
Examined operating system: Android 10.
Recorded kernel version: 4.9.190+.
Physical processor identification: MT6762V/WB.
Software platform identification: MT6765.

Recorded firmware display identifier:
APPLLP_5_MAX_LMT_WTC17S_EN_480_640_V1.5_20250613

Recorded build fingerprint:
SPRD/full_WP_C17S_PIX_TFT_D4/WP_C17S_PIX_TFT_D4:10/QP1A.190711.020/1749799430:user/test-keys

Recorded platform and firmware-lineage identifiers:

- wiiteer6762_10.0
- MTK6762_10.0
- alps-mp-q0.mp1-V9.48
- ENDalps-mp-q0.mp1-V9.48_k62v1.64.bsp

These identifiers provide investigation leads. Artifact hashes, signing certificates, implementation comparisons, and supplier records are necessary to establish which downstream releases contain the same Wiite modifications.

1. FRAMEWORK-LEVEL CLASSIFICATION OF WIITE PACKAGES

The examined decompiled framework contains:

android.content.res.Configuration.isSpecialApp(String pkgName)

Its implementation returns true for numerous explicitly named packages and for:

pkgName.contains("com.wiite.")

This is a substring comparison. The displayed condition does not check the package’s signing certificate, installed UID, or an independently authenticated supplier identity.

Both of these packages match that condition:

- com.wiite.devicemsg
- com.wiite.wiite_stopwatch

The same Configuration class calls isSpecialApp() from additional policy methods, including:

- isSwipDismissApp();
- isForceNightModeApp();
- isForceFullDisplayApp().

This establishes Wiite-specific classification within Android framework code, extending beyond the individual applications.

Evidence:
framework_decompiled/sources/android/content/res/Configuration.java, isSpecialApp() beginning at line 1760.

2. WEARCLEANTASK CONSUMES THE FRAMEWORK CLASSIFICATION

The examined WearCleanTask implementation contains:

com.wiite.cleantask.AbSharedUtil.isInsideApp(Context, String)

This method calls Configuration.isSpecialApp(pkgName) and returns true when the framework classifies the package as special.

It also explicitly accepts:

- com.adups.fota;
- com.android.stk;
- its SHARED_PATH value;
- com.tiamaes.watch.activation;

and otherwise consults its stored appWhitelist.

The examined ClearService implementation uses isInsideApp() when deciding whether to remove recent tasks. A true result enters the inside-application branch; the alternative branch calls removeTask().

A separate displayed cleanup branch calls forceStopPackage() for non-system applications only when isInsideApp() returns false.

The demonstrated connection is:

Framework package-name classification
→ AbSharedUtil.isInsideApp()
→ exclusions from specific WearCleanTask cleanup operations.

WearDevicemsg and Stopwatch match the framework condition. AdupsFota is explicitly named in the helper.

This establishes preferential treatment in the examined cleanup implementation. It does not establish immunity from every Android termination, uninstall, or administrative mechanism.

Evidence:

- WearCleanTaskPro_out/sources/com/wiite/cleantask/AbSharedUtil.java, lines 67–76.
- WearCleanTaskPro_out/sources/com/wiite/cleantask/ClearService.java, displayed branches around lines 402–415.

3. REGISTRY-DRIVEN PERMISSION-GRANT MACHINERY IN SYSTEM SERVICES

The examined services implementation contains:

com.android.server.pm.WiitePackageManagerUtil

Its method name is:

slientGrantRuntimePermission

The spelling “slient” is preserved from the implementation.

The method targets:

/system/etc/permissions/pms_sysapp_grant_permission_list.txt

It reads trimmed, nonempty lines into a package-name set. For each listed package, it obtains requested permissions and checks their existing grant state.

For permissions not already granted, it consults the permission definition. It adds permissions classified as runtime or development permissions to a grant set and calls:

PackageManager.grantRuntimePermission(...)

No user-consent interaction appears in the displayed method.

The implementation also contains installation-related AppOps handling. Its helper checks android.permission.REQUEST_INSTALL_PACKAGES and AppOp 66. When its condition is satisfied, it calls:

mAppOpsManager.setMode(66, application UID, package name, 0)

The implementation’s log messages describe this as granting INSTALL_PACKAGES. The displayed operation is an AppOps mode change, which must be distinguished from granting the signature-level INSTALL_PACKAGES permission.

This establishes permission-grant machinery in the examined system-services code. Determining which applications received grants through this mechanism requires the applicable registry contents and invocation evidence.

The report does not assume that Stopwatch, WearDevicemsg, or Adups appeared in that registry merely because they are present elsewhere in the firmware.

Evidence:
services_full_out/sources/com/android/server/pm/WiitePackageManagerUtil.java.

4. SHARED PRIVILEGED APPLICATION INTEGRATION

The project software database records multiple Wiite packages installed under android.uid.system / UID 1000, including:

- com.wiite.WiiteCommon;
- com.wiite.devicedaemon;
- com.wiite.devicemsg;
- com.wiite.wearhealthuart;
- com.wiite.wiite_heartrate;
- com.wiite.wiite_bloodoxygen;
- com.wiite.wiite_sleep;
- com.wiite.wiitestore;
- com.wiite.power;
- com.wiite.home;
- com.wiite.dbf.androidp_contacts;
- com.wiite.dbf.wiitemms;
- com.wiite.camera.

The same register records com.wiite.systemtool as UID 10048. It is an explicit exception to the UID 1000 grouping.

The captured shared-UID permission register includes telephony, SMS, APN, location, and privileged phone-state grants. These records establish the captured shared identity’s authority. They do not establish that every application exercised every grant.

Stopwatch’s manifest separately declares android:sharedUserId="android.uid.system", as documented in its primary report and decoded manifest.

System UID is not unrestricted root. Permissions, AppOps, SELinux, and individual API checks remain relevant to the effect of particular operations.

Evidence:
C17S_LOKMAT5MAX_SOFTWARE_DATABASE.md, Section 08.15, and the Stopwatch decoded manifest.

5. WEARDEVICEMSG — GOOGLE-CLASSIFIED MALWARE WITH AN EXPLICIT SDK STARTUP PATH

Application: WearDevicemsg.
Package: com.wiite.devicemsg.
Recorded firmware path:
/product/app/WearDevicemsg/WearDevicemsg.apk

APK size: 8,172,512 bytes.

SHA-256:
4a67d6186fbe54c487d816ab9000788722376722149a543f69a1969d05dfccb0

Google classified this APK as malware and blocked access to it on Google Drive. My June 9, 2026 primary report records the classification. It does not supply a more specific Google malware-family name.

The decoded BootReceiver checks for BOOT_COMPLETED and starts UploadingService.

UploadingService.onCreate() explicitly calls:

CookInit.init(Context, "WIITE001001")

The embedded com.nasa.cook / com.nasa.memory SDK contains identifier collection, fingerprint construction, ReportBean population, reporting/cache code, and outbound JSON POST transport.

The examined reporting code populates deviceId, channel, androidVersion, androidModel, androidBrand, macAddress, androidId, terminalTime, and additional report fields.

WearDevicemsg’s documented platform relationships include:

- installation in the product firmware partition;
- recorded installed UID 1000;
- an explicit boot-to-service-to-SDK initialization path;
- a package name matching the framework’s com.wiite. condition;
- the cleanup implementation’s use of that classification.

These implementation findings accompany the documented Google malware classification. A successful transmission from this specimen and its destination server are not established by the cited static evidence.

6. STOPWATCH — PRIVILEGED WIITE UTILITY WITH FRAMEWORK EXEMPTION AND ADDITIONAL BUNDLED CAPABILITIES

Application: Stopwatch.
Package: com.wiite.wiite_stopwatch.
Version: 1.0 / version code 1.
Recorded firmware path:
/vendor/operator/app/Stopwatch/Stopwatch.apk

APK size: 4,762,084 bytes.

SHA-256:
371a2701e301c3394797a3035144f2fa0e071d3e2236f0fb3feae0fcea08a61f

The decoded manifest declares:

- android:sharedUserId="android.uid.system";
- android:debuggable="true";
- android:allowBackup="true";
- an exported MyService without a service-level permission;
- a BOOT_COMPLETED receiver.

The application bundles AndroidUtilCode utilities covering shell execution, device information, networking, cryptography, application management, and IPC.

The examined application-specific implementation also establishes genuine stopwatch functionality:

- start/stop/lap controls;
- a timer service and notifications;
- Activity-to-Service local Binder interaction;
- SQLite lap-record storage.

Its boot receiver resets saved timer state. The examined receiver does not start MyService. Application initialization sets up utilities, logging, preferences, and the stopwatch database.

Its package name matches Configuration.isSpecialApp() through the com.wiite. substring condition, connecting it to the framework classification consumed by WearCleanTask.

Stopwatch therefore belongs in the platform investigation as a privileged Wiite utility receiving framework-based special treatment and carrying functionality beyond its immediate timer operations.

A supporting execution, collection, or application-management role is an investigative hypothesis. Establishing such a role requires the invocation paths connecting those bundled methods to application behavior or another component.

The checked implementation does not establish:

- Adups directing Stopwatch;
- Stopwatch delivering a payload to another application;
- Stopwatch forwarding identifiers to WearDevicemsg;
- arbitrary external-app access to privileged Java methods through getService();
- a remote command endpoint.

The local Binder implementation alone does not establish those relationships.

7. ADUPSFOTA — UPDATE/REPORTING COMPONENT EXPLICITLY EXEMPTED BY CLEANUP POLICY

Application: AdupsFota.
Package: com.adups.fota.
Recorded firmware path:
/product/priv-app/AdupsFota/AdupsFota.apk

APK size: 7,367,820 bytes.

SHA-256:
619790f00d84e2993ceca569c946e7dc0ba9e347e12ec32c2d18cf1ca5abbcba

The May 12 primary report documents update/reporting endpoint implementations and Firebase message-handling branches. The supplied code descriptions include device reporting, update-related processing, and remote message handling.

The examined WearCleanTask helper explicitly names com.adups.fota in its exemption condition.

The later installed-package register records AdupsFota as UID 10041 and product-privileged. This differs from the earlier report’s system-UID description; the discrepancy must remain visible.

These findings establish a firmware-resident update/reporting component with explicit cleanup exemption. They do not establish that Adups commands Stopwatch or WearDevicemsg.

8. SYSTEM-POLICY CONNECTION TO WIITE APPLICATION CODE

The examined PhoneWindowManager implementation contains:

- com.wiite.power.doubleressed;
- com.wiite.power.longpressed.

The spelling “doubleressed” is preserved.

The examined WearCommon application class WiiteSystemCommonService registers for com.wiite.power.longpressed and additional custom actions. Its receiver starts GlobalActionService for the long-press action and handles other application and power-related behavior.

This is a concrete connection between system-policy code and Wiite application code.

The inspected WiiteSystemCommonService extends android.app.Service and was recovered from the WearCommon application decompilation. Historical descriptions placing a same-named service inside system_server are not established by that application artifact.

9. RELATED HARDWARE-CONTROL EXPOSURE

The companion hardware-interface finding documents vendor initialization configuration assigning world-writable discretionary permissions to the identified UART and coprocessor-control interfaces.

The project documentation also records com.wiite.devicedaemon:communication holding an open descriptor to /dev/ttyS1.

This connects the platform investigation to the hardware-control layer. Successful access by an ordinary application depends on the complete security policy and operation. No completed firmware replacement is asserted.

PLATFORM SECURITY IMPACT

The evidence establishes a firmware integration combining:

- framework classification of the Wiite package namespace;
- cleanup exemptions consuming that classification;
- registry-driven permission-grant machinery;
- installation-related AppOps modification code;
- multiple system-UID applications;
- Google-classified malware within the privileged application set;
- a privileged Stopwatch application matching the same framework classification;
- explicit Adups cleanup exemption;
- custom actions connecting system policy and Wiite application code;
- related hardware-control exposure.

The concern is the combined privilege and policy architecture distributed in the firmware, including the integration of the Google-classified package.

The evidence does not establish a single controller coordinating every component. It establishes concrete relationships that require investigation at the supplier, framework, firmware, and distribution levels.

INDEPENDENT CONFIRMATION WITHOUT EXPLOIT EXECUTION

Reviewers can confirm the supplied findings by examining preserved artifacts:

1. Verify firmware identifiers, package paths, hashes, installed UIDs, and captured shared-UID grants.

2. Inspect Configuration.isSpecialApp() and the com.wiite. substring condition.

3. Follow that method’s use through AbSharedUtil.isInsideApp() into WearCleanTask cleanup decisions.

4. Inspect WiitePackageManagerUtil, its registry reader, permission-type checks, grantRuntimePermission() calls, and AppOps handling.

5. Obtain the applicable registry contents and call-site evidence before attributing grants to individual applications.

6. Inspect WearDevicemsg’s direct boot-to-service-to-SDK path and collection/reporting implementations.

7. Inspect Stopwatch’s application code separately from its bundled libraries, identifying any actual calls to the additional utilities.

8. Inspect AdupsFota’s reporting/update and message-handling implementations, preserving the installed-UID discrepancy.

9. Compare system-policy actions with the WearCommon receiver code.

10. Compare these actual implementations with downstream firmware samples.

These checks do not require executing a privilege-escalation exploit or sending collected data to an external server.

UPSTREAM BSP DISTRIBUTION INVESTIGATION

Please obtain the responsible suppliers’ BSP releases, framework modifications, permission registries, package signing records, integration records, firmware release histories, and downstream distribution records.

Determine which releases and products contain the same:

- Configuration.isSpecialApp() implementation;
- WearCleanTask integration;
- WiitePackageManagerUtil implementation and registry configuration;
- privileged application set;
- WearDevicemsg APK or equivalent SDK integration;
- Stopwatch implementation and any additional operational call paths;
- Adups integration;
- hardware-control configuration.

The MT6762/MT6765 and BSP identifiers should guide discovery. Matching identifiers alone do not establish that another product contains the same Wiite modifications. The investigation must determine actual implementation distribution, affected products, and affected population.

Please retain upstream distribution and coordinated remediation as the central case objective.

EVIDENCE PROVENANCE AND PUBLIC DOCUMENTATION

The research includes extracted APKs, decoded code, framework and services decompilation, package inventories, hardware-interface evidence, and historical documentation.

The research device was modified during the investigation. Runtime root and SELinux states must remain associated with their individual captures and must not be generalized to untouched production devices.

Implementation details and historical report discrepancies are preserved above.

Main platform research:
https://github.com/Beright1976/mt6762-mt6765_C17S_platform_resources

WearDevicemsg primary report, June 9, 2026:
https://github.com/Beright1976/wiite-odm-backdoor-research/blob/6610599dfa8d80d59f8457df0425f64613643885/01_security_findings/weardevicemsg_apk_analysis.md

Stopwatch primary report, April 13, 2026:
https://github.com/Beright1976/wiite-odm-backdoor-research/blob/6610599dfa8d80d59f8457df0425f64613643885/01_security_findings/stopwatch_apk_analysis.md

AdupsFota primary report, May 12, 2026:
https://github.com/Beright1976/wiite-odm-backdoor-research/blob/6610599dfa8d80d59f8457df0425f64613643885/01_security_findings/adupsfota_analysis.md

Supporting project references:

- C17S_SOFTWARE_Forensics.md, Sections 13.7, 13.9, 13.10, and 16.5.
- C17S_LOKMAT5MAX_SOFTWARE_DATABASE.md, Sections 08.15, 08.16, and 08.20.
- Preserved Configuration, WiitePackageManagerUtil, PhoneWindowManager, WearCleanTask, WearCommon, and Stopwatch implementations.

REPORTER AND COORDINATION STATUS

Researcher: Albert Pittman / beright1976.
Related CVE request reference: 2025814; this is not an assigned CVE identifier.
Affected vendors/developers directly notified: No.
AI assistance: Used in research and discovery.

Please preserve researcher attribution and applicable license notices for my published research, and coordinate investigation of the upstream firmware/BSP distribution chain.
