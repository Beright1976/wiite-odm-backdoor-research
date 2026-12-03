Stopwatch.apk factory capability disclosure

  Package com.wiite.wiite_stopwatch. Version 1.0, version code 1. Factory specimen examination dated 2026-10-26.

Purpose and evidence scope

  This report explains the security-relevant configuration and implemented capabilities of the factory Stopwatch.apk, followed by the forensic evidence supporting each finding. It includes only Stopwatch and the factory framework implementations directly relevant to its identity, debugging configuration, component access, and background-broadcast treatment.

Principal findings

  Stopwatch is configured for the Android system shared identity, and its signature matches the factory platform reference. Its signer also matches the public AOSP platform test certificate. The factory framework maps that shared identity to numeric UID 1000.

  The application explicitly enables debugging. The factory application parser and process launcher translate that setting into debugging flags, including the flag named DEBUG_ENABLE_JDWP. This is independently significant for an application configured with system authority.

  The APK implements a general shell-command runner and contains internal call chains into it for interface-address retrieval, a root check, and a network check. The inspected direct-call graph has not connected those chains to Stopwatch's own application entry points.

  MyService is exported without a declared permission guard. Its returned Binder does not implement a remote command dispatcher. The inspected binding mechanism does not expose ShellUtils to an external caller.

  The APK configures a FileProvider root at the filesystem root and implements file reading, writing, truncation, and deletion. The provider is not exported, and external use remains subject to URI access and operating-system checks.

  The package name satisfies a factory framework classification that receives a specific background-broadcast exception. This is direct framework treatment; it is not evidence that all platform restrictions are disabled.

Evidence identity and integrity

  The examined APK is Stopwatch.apk (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/Stopwatch.apk`), extracted from the factory vendor.img (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/vendor.img`), filesystem member /operator/app/Stopwatch/Stopwatch.apk. Its device path is /vendor/operator/app/Stopwatch/Stopwatch.apk.

  Stopwatch.apk is 4,762,084 bytes. Its SHA-256 is 371a2701e301c3394797a3035144f2fa0e071d3e2236f0fb3feae0fcea08a61f.

  vendor.img is 291,250,176 bytes. Its SHA-256 is 6a93250778215e11163ccb2651cb93f03a1e7a0820ef5e81ee18ecb9da6a10f3.

  The framework evidence comes from the factory system.img (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/system.img`), which is 1,288,351,744 bytes. Its SHA-256 is 9c2c798558378893c20c18de587f240ab478a91186672ec765b1f58f7fb32823.

  The system-image member /system/framework/framework.jar is 27,049,274 bytes. Its SHA-256 is eb3f404e58eb94e6bb15ea96a80b55ba61d93008cd815d844890fd195db77760.

  The system-image member /system/framework/services.jar is 12,562,456 bytes. Its SHA-256 is 795ae46cb860b42805389d8a6133b8d88ece311051b002ec62a01c24e41c08d1.

  The system-image member /system/framework/framework-res.apk is 37,883,706 bytes. Its SHA-256 is 4e8b775892fa4709db817cba30344d140345a93489758420c4f3b919e9e9ba74.

  During preparation of this report, each of these four members was read directly from its source image using debugfs without write mode. Each complete byte sequence equalled the corresponding research or extracted-filesystem copy. The image hashes above were recomputed during the same examination.

  The APK contains 785 ZIP entries with 785 unique names. ZIP CRC verification reported no failing member. classes.dex is 7,634,884 bytes, SHA-256 a39e9bef598643cc52c7d888f8a29f24c1fa696b7445ae7bcd047339cb5bb4d9. classes2.dex is 625,528 bytes, SHA-256 a84f0a62dbbe18ff2ddd066d2bcb2ae2eaa56245a7c4644e9115350a41565755. Both DEX stored file sizes, SHA-1 signatures, and Adler32 checksums matched recomputation.

System shared identity and direct framework authority

  Stopwatch is built to participate in the system shared identity. Its single individual uses-permission declaration does not describe the complete permission state associated with that identity.

  Forensic analysis

  The manifest (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/resources/AndroidManifest.xml:3`) declares android:sharedUserId="android.uid.system". The factory PackageManagerService constructor (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/pm/PackageManagerService.smali:1591`) associates that name with 0x3e8, decimal 1000. Stopwatch and the factory framework-res.apk have the same verified signing certificate.

  PackageSetting.getPermissionsState() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/pm/PackageSetting.smali:202`) returns the SharedUserSetting permission-state object when a shared user exists. This is the specific mechanism making an individual package's short permission list an incomplete description of the shared authority.

  The factory ActivityManager.checkComponentPermission() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali/android/app/ActivityManager.smali:446`) obtains the caller app ID. For app ID 1000, it returns the permission-granted value before the component's exported and required-permission checks. This establishes a substantial component-access advantage for code executing under that identity.

  Practical implication and claim boundary

  A code-execution weakness in this application would involve a system-identity host, with the component-access advantage described above. This report establishes the shipped declaration, signing relationship, and framework mechanism. It does not substitute a booted package-registration capture for the factory evidence, enumerate every effective permission, or assert unrestricted root authority.

  Shared UID does not automatically merge Java objects, class loaders, or process address spaces. The factory service process lookup (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/am/ActiveServices.smali:1796`) uses process name and UID. The UID 1000 branch in ProcessList.getProcessRecordLocked() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/am/ProcessList.smali:6244`) still selects the requested process name.

Public AOSP platform test signing identity

  Stopwatch is signed using the publicly distributed AOSP platform test signing identity. This undermines the exclusivity that platform signing is intended to provide.

  Forensic analysis

  The APK v2 signed-data signature, APK content digest, and equality of the signing public key with the certificate public key were verified for Stopwatch.apk and the factory framework-res.apk. The verified algorithm was 0x0103, RSA PKCS1 v1.5 with SHA-256. The existing offline verifier (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/verify_apk_v2.py:1`) was inspected and rerun for these two factory inputs.

  Both signer certificates have SHA-256 c8a2e9bccf597c2fb6dc66bee293fc13f2fc47ec77bc6b2b0d52c11f51192ab8.

  The public [AOSP Android 10 platform certificate](https://android.googlesource.com/platform/build/+/refs/tags/android-10.0.0_r1/target/product/security/platform.x509.pem) was obtained from the official source repository, decoded, and hashed in DER form. Its fingerprint matches the two factory signer certificates exactly. The certificate is an external comparison reference; the device findings come from the factory APK bytes.

  Four trailing zero bytes, 00000000, remain after the parsed signed-data fields in each inspected signer. They are covered by the verified signature and were preserved in the verification result. This verification covers the selected APK v2 signature and content digest; it is not a verdict on every signing scheme or package-installation policy.

  Practical implication and claim boundary

  AOSP explicitly warns that publicly known test keys can let others sign APKs with the same identity and potentially replace or hijack system applications. It instructs manufacturers to use private release keys. The exposure here is the publicly available signing identity, rather than the mere fact that Stopwatch shares a signer with a platform component. [AOSP release-signing guidance](https://source.android.com/docs/core/ota/sign_builds).

  Whether a particular replacement APK can be installed depends on the receiving package-manager checks and installation access. The public-key identity finding itself is established cryptographically and does not require a replacement installation or proof of past exploitation.

Debugging enabled in the privileged application configuration

  Stopwatch explicitly enables application debugging. The factory launcher recognizes that setting and prepares the process with debugging flags.

  Forensic analysis

  The application element in the manifest (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/resources/AndroidManifest.xml:15`) contains android:debuggable="true". The compiled manifest inspection reports the attribute as boolean type 0x12 with value 0xffffffff.

  In the factory application parser (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali/android/content/pm/PackageParser.smali:14874`), the debuggable attribute enables ApplicationInfo flag 0x2. The factory ProcessList launch branch (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/am/ProcessList.smali:11277`) tests that flag and adds runtime flags 0x1, 0x100, and 0x2. That inspected branch has no UID 1000 exclusion.

  The factory Zygote constants (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali_classes3/com/android/internal/os/Zygote.smali:25`) identify those values as DEBUG_ENABLE_JDWP, DEBUG_JAVA_DEBUGGABLE, and DEBUG_ENABLE_CHECKJNI. These are instructions and constants from this firmware, not behavior inferred solely from a generic SDK reference.

  Practical implication and claim boundary

  Debugging increases the exposure of application internals when a debugger can reach and attach to the process. The system-identity configuration makes the authority of that process relevant to the impact. Android's security guidance directs developers to disable application debugging when shipping an application. [Android debugging guidance](https://developer.android.com/privacy-and-security/risks/android-debuggable).

  This finding establishes the debug configuration and the factory launch branch. It does not assert that USB debugging is enabled, that ADB authentication is bypassed, or that an arbitrary installed application can attach to this process. Those are separate access conditions.

General shell-command execution and internal command calls

  Stopwatch contains executable code that launches a command interpreter and submits supplied command text. The APK also contains internal callers that use this capability for network-interface information, a root check, and a ping check.

  Forensic analysis

  [ShellUtils.execCmd(String[], boolean, boolean)](ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali/com/blankj/utilcode/util/ShellUtils.smali:191) selects "su" when isRooted is true and "sh" otherwise. It invokes Runtime.exec(), obtains the child process's output stream, writes command bytes and line separators, flushes the stream, submits exit, waits for completion, and optionally collects standard output and error.

  UtilsBridge.execCmd(String, boolean) (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali/com/blankj/utilcode/util/UtilsBridge.smali:381`) forwards its arguments to ShellUtils. This is an executable forwarding edge, not a class-name inference.

  DeviceUtils.getMacAddressByFile() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali/com/blankj/utilcode/util/DeviceUtils.smali:374`) submits "getprop wifi.interface". After a successful result containing an interface name, it constructs "cat /sys/class/net/" plus that returned name plus "/address" and submits the result. Both invocations pass false for the rooted flag.

  AppUtils.isAppRoot() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali/com/blankj/utilcode/util/AppUtils.smali:1707`) submits "echo root" with the rooted flag true. This requests the su branch. A successful grant by a particular su implementation is not established by that request.

  NetworkUtils.isAvailableByPing(String) (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali/com/blankj/utilcode/util/NetworkUtils.smali:1601`) substitutes 223.5.5.5 for an empty argument, formats "ping -c 1 %s", and submits it with the rooted flag false. The method inserts the supplied string without validating it as an IP address or escaping shell syntax.

  An exact-invocation reverse trace across both smali trees covered 40,892 declared methods. Starting from ShellUtils command methods reached MAC-address helpers, the device-comparison helper, the root check, network-availability helpers, and asynchronous worker methods. It reached no method in com.wiite.wiite_stopwatch. A separate scan of asynchronous entry calls found internal overload forwarding without an application caller. This is a bounded direct-call result, not a complete resolution of reflection or every callback.

  Practical implication and claim boundary

  The command runner accepts supplied command text rather than enforcing a fixed set of stopwatch operations. If a path supplies untrusted text to it, command selection becomes security-relevant. The ping wrapper likewise makes the origin of its string argument important.

  The capability and its internal callers are established. Execution from Stopwatch's own startup, UI, or service entry points has not been established by the completed call trace. The evidence does not demonstrate that these commands execute during ordinary stopwatch use or that an outside caller controls their input.

Exported MyService and the actual Binder interface

  MyService is exposed without a declared service permission guard. Its implemented Binder interface does not expose an arbitrary command operation.

  Forensic analysis

  The service declaration (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/resources/AndroidManifest.xml:26`) sets enabled=true and exported=true. Neither the application nor the service specifies android:permission.

  The factory component-permission implementation (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali/android/app/ActivityManager.smali:446`) permits an exported component with no required permission through that check for a non-isolated caller. Other service-resolution and platform checks remain separate.

  MyService.onBind() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali_classes2/com/wiite/wiite_stopwatch/MyService.smali:290`) constructs and returns MyService$MsgBinder. The entire MsgBinder class (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali_classes2/com/wiite/wiite_stopwatch/MyService$MsgBinder.smali:1`) declares only its constructor and getService(), which returns the stored MyService Java reference. It does not override onTransact or decode a remote command request.

  The inspected factory binding chain passes through ActiveServices and ActivityThread, publishes the returned Binder, and delivers the handle to the connection. BinderProxy.queryLocalInterface() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali_classes2/android/os/BinderProxy.smali:486`) returns null. The presence of an ordinary getService() method does not make it a remotely dispatched operation.

  The inherited Binder.onShellCommand() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali_classes2/android/os/Binder.smali:1317`) prints "No shell command implementation." It does not launch sh or call ShellUtils.

  MyService.onCreate() registers EventBus, obtains a notification manager, and schedules a timer task every 10 milliseconds. The separate MessengerUtils$ServerService is declared exported=false and must not be assigned MyService's exposure.

  Practical implication and claim boundary

  The missing permission guard makes service access a legitimate exposure to document. The inspected interface does not substantiate external binding as an arbitrary UID 1000 command-execution mechanism. Executing selected operations on another caller's behalf would be sufficient to create such a risk, but that dispatcher is not present in the inspected MsgBinder.

FileProvider configured with the filesystem root

  Stopwatch's file-sharing configuration includes the filesystem root. Its provider implementation supports operations with consequences beyond reading a stopwatch database.

  Forensic analysis

  The provider-path configuration (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/resources/res/xml/util_code_provider_paths.xml:3`) declares root-path with name root_path and an empty path. The bundled FileProvider implementation (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/androidx/core/content/FileProvider.java:35`) defines DEVICE_ROOT as new File("/") and selects that root when parsing root-path. It also supports application files, cache, and external-storage roots.

  The manifest declares authority com.wiite.wiite_stopwatch.utilcode.provider, exported=false, and grantUriPermissions=true. FileProvider.attachInfo() rejects an exported provider and requires grantUriPermissions. Those protections are present.

  FileProvider.openFile() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/androidx/core/content/FileProvider.java:118`) resolves a URI and calls ParcelFileDescriptor.open() with the translated mode. Its mode parser implements r, w, wt, wa, rw, and rwt. delete() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/androidx/core/content/FileProvider.java:113`) resolves the supplied URI and calls File.delete(). The path strategy performs canonical-path processing.

  Practical implication and claim boundary

  The configured provider root is broader than an application-specific directory. If a caller obtains an applicable access grant, the provider has file operations that can read, create, alter, truncate, or delete permitted targets, subject to the operation and access checks.

  The manifest does not expose unrestricted filesystem access to every application. URI authorization, the provider process's filesystem access, and SELinux remain relevant. No arbitrary external write grant or external root-filesystem access chain has been established in this report.

Direct framework classification and background-broadcast exception

  Stopwatch's package name qualifies for special treatment in a specific factory background-broadcast branch.

  Forensic analysis

  The factory Configuration.isSpecialApp(String) (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali/android/content/res/Configuration.smali:1345`) returns true for several name tests. Its substring branch (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/framework_smali/smali/android/content/res/Configuration.smali:1965`) accepts names containing "com.wiite.". The literal package com.wiite.wiite_stopwatch satisfies that condition.

  In BroadcastQueue.processNextBroadcastLocked() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/framework_integration/services_smali/smali/com/android/server/am/BroadcastQueue.smali:9893`), a non-null callerPackage accepted by isSpecialApp() jumps past the local background-check violation and skip assignment. A separate action-name branch accepts actions containing "com.wiite".

  The earlier app-start-mode-3 path already sets skip. The exception branch preserves the existing skip value and continues to later checks. The finding therefore concerns the specific local restriction, not every broadcast rule.

  Practical implication and claim boundary

  When a broadcast reaches this branch with Stopwatch as callerPackage, its package name qualifies for the exception. This establishes how the framework would treat that caller; it does not establish that Stopwatch emits a particular broadcast during normal operation.

  This report does not characterize Stopwatch as universally unkillable, exempt from all power management, or enrolled in every Wiite permission-grant mechanism. Those broader claims require their own implementation evidence.

Device identifiers and network-interface information

  The APK implements access to Android ID, subscriber identity, network-interface information, and Wi-Fi information. Several telephony helpers explicitly disable their own device-ID retrieval on SDK 29 and later.

  Forensic analysis

  DeviceUtils.getAndroidID() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/DeviceUtils.java:52`) reads Settings.Secure android_id. Its MAC retrieval includes network interfaces, Wi-Fi information, and the shell/file fallback described above. getUniqueDeviceIdReal() uses Android ID when available and otherwise supplies an empty identifier to its save routine.

  PhoneUtils.getIMSI() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/PhoneUtils.java:152`) invokes TelephonyManager.getSubscriberId(). On SDK 29 and later, it first performs a call protected by a SecurityException handler; on that exception path it returns an empty string.

  PhoneUtils.getDeviceId() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/PhoneUtils.java:21`) and getImeiOrMeid() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/PhoneUtils.java:61`) immediately return an empty string when SDK_INT is at least 29. getIMEI() and getMEID() delegate to getImeiOrMeid(). Lower-SDK retrieval branches do not establish successful IMEI/MEID acquisition on the guarded branch.

  NetworkUtils (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/NetworkUtils.java:385`) implements SSID and scan-result access as well as IP/DHCP information helpers. It also implements WifiManager.setWifiEnabled() calls.

  Practical implication and claim boundary

  These routines provide identifiable data-access and network-control capabilities, conditional on their entry paths and the receiving services' checks. The completed direct invocation inventory did not connect PhoneUtils, DeviceUtils, or NetworkUtils to Stopwatch's own application code. This report does not claim an established IMEI/IMSI collection pipeline or substitute method names for successful information access.

Network connection helpers

  The APK implements DNS lookup, ping, and an HTTPS connection path. No identifier-to-destination transmission chain has been established for Stopwatch.

  Forensic analysis

  NetworkUtils.isAvailableByDns(String) (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/NetworkUtils.java:124`) uses www.baidu.com when its argument is empty and calls InetAddress.getByName(). The ping default and command construction are documented in the shell section.

  FileUtils.getFileLength(String) (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/FileUtils.java:743`) has a URL branch that creates a URL, opens a connection, casts it to HttpsURLConnection, sets Accept-Encoding to identity, connects, and reads content length on response code 200. It is a supplied-URL connection helper, not an identified upload operation.

  Practical implication and claim boundary

  These instructions establish implemented network operations. They do not by themselves establish periodic reporting, a command-and-control service, an identifier upload, or an encrypted exfiltration channel. Establishing such a chain would require tracing the relevant data into a transmitting operation; captured exfiltration is not imposed as a prerequisite.

Cryptographic processing helpers

  The APK can process supplied data using encryption, hashing, and message-authentication routines.

  Forensic analysis

  EncryptUtils (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/EncryptUtils.java:324`) implements AES, DES, 3DES, RSA, digest, HMAC, and RC4 helpers. The underlying smali contains cipher creation, key construction, initialization, and doFinal calls.

  RSA encryption constructs an X509EncodedKeySpec from supplied public-key bytes; decryption uses PKCS8EncodedKeySpec for supplied private-key bytes. The implementation processes supplied buffers and handles block sizing.

  The raw symmetric-operation method (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali/com/blankj/utilcode/util/EncryptUtils.smali:2535`) selects encryption mode 1 or decryption mode 2 according to the boolean argument. An ordinary Java decompilation misrepresented one branch. The simple-mode reconstruction (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx_simple/EncryptUtils.java:502`) and raw instructions preserve the distinction.

  Practical implication and claim boundary

  Cryptographic capability is present, but a specific recipient key, collection format, or encrypted reporting pipeline has not been identified. The strings rsaKey, secretKey, and desKey appearing as variable names do not independently establish embedded operational keys.

Package installation requests and package enumeration

  The APK includes helpers that request installation or removal through Android activities and enumerate installed packages. The inspected installApp implementation does not directly implement silent package installation.

  Forensic analysis

  AppUtils.installApp(File) (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/AppUtils.java:48`) obtains an installation intent and starts an activity. IntentUtils (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/IntentUtils.java:29`) creates an android.intent.action.VIEW request with application/vnd.android.package-archive. On SDK 24 and later it uses the application's FileProvider and adds read-URI permission. It also adds the new-task flag.

  uninstallApp() uses an android.intent.action.DELETE intent. getAppsInfo() calls PackageManager.getInstalledPackages(0) and converts the returned records into application-information objects.

  Practical implication and claim boundary

  The implementation can initiate package-management workflows. Whether the factory receiver requires confirmation or provides a silent path has not been resolved here. The method name installApp, the system identity, and the presence of a general command runner do not substitute for that receiving control flow.

Clipboard access helpers

  The APK implements reading and modifying clipboard content and registering for clipboard changes.

  Forensic analysis

  ClipboardUtils (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/ClipboardUtils.java:39`) reads primary clipboard text and implements clipboard modification and change-listener operations.

  Practical implication and claim boundary

  Clipboard access can involve information copied by the user. The routines are implemented, but their activation from Stopwatch's own behavior and acceptance by the factory clipboard service have not been established.

Display settings and activity-view capture

  The APK implements display-setting changes and capture of a supplied activity's view.

  Forensic analysis

  BrightnessUtils (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/BrightnessUtils.java:41`) writes brightness-related settings and can change a supplied window's brightness. ScreenUtils (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/ScreenUtils.java:151`) renders a supplied activity's decor view into a bitmap and implements a screen-off-timeout setting write.

  Practical implication and claim boundary

  The setting changes depend on their receiving service checks and an activating caller. The screenshot implementation is limited to the supplied activity view. A whole-device screen-capture path has not been established.

Audio volume control

  The APK implements changing the volume of a supplied audio stream.

  Forensic analysis

  VolumeUtils.setVolume() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/VolumeUtils.java:13`) forwards the supplied stream type, volume, and flags to AudioManager.setStreamVolume().

  Practical implication and claim boundary

  This is an audio-setting capability. Its activation and service authorization have not been established. The inspected method does not implement microphone recording.

Camera-backed flashlight control

  The APK implements flashlight control through a camera interface.

  Forensic analysis

  FlashlightUtils.setFlashlightStatus() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/FlashlightUtils.java:30`) opens a camera and configures flashlight parameters and preview operations.

  Practical implication and claim boundary

  This establishes camera-interface use for flashlight control. Its activation and camera-service authorization have not been established. The inspected routine does not establish photograph or video recording.

Application startup and boot handling

  The inspected application entry points initialize stopwatch state and UI behavior.

  Forensic analysis

  App.onCreate() (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/wiite/wiite_stopwatch/App.java:21`) initializes utilities and logging, opens stopwatch-db through its database helper, and initializes missing stopwatch preferences. Utils.init() registers lifecycle support and a display-adaptation preload path.

  BootBroadcastReceiver (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/apktool/smali_classes2/com/wiite/wiite_stopwatch/BootBroadcastReceiver.smali:1`) logs the action and, for BOOT_COMPLETED, resets BTN_STATUS, CURRENT_TIME, LAST_TIME, and START_TIME. That method does not start MyService. MainActivity (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/wiite/wiite_stopwatch/MainActivity.java:70`) contains the explicit service-start and binding path.

  Practical implication and claim boundary

  These entry points provide a concrete starting point for activation tracing. The inspected boot receiver performs state resets. Vendor-image placement is established by extraction; reinstall-on-every-boot and factory-reset-survival behavior have not been derived from the reset or package-restoration implementations in this report.

Concealed manufacturer-information screen

  A concealed multi-click gesture opens a manufacturer-information screen.

  Forensic analysis

  MainActivity.initData() installs a ten-click listener on the time display. ClickUtils.OnMultiClickListener (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/blankj/utilcode/util/ClickUtils$OnMultiClickListener.java:28`) uses a default interval of 666 milliseconds between consecutive clicks. On the configured count, MainActivity$2 starts CompanyActivity.

  CompanyActivity (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx/sources/com/wiite/wiite_stopwatch/CompanyActivity.java:1`) selects activity_company and has empty initView() and initData() bodies. The layout displays a logo and the company_name value http://www.wiiteer.com. Displaying this text does not establish a connection to the address.

  Practical implication and claim boundary

  The concealed screen is an established UI path. Its inspected activity body displays manufacturer information and does not substantiate a hidden command console.

Backup eligibility declaration

  The application manifest permits participation in Android backup handling.

  Forensic analysis

  The application element declares android:allowBackup="true". This is a shipped manifest setting. The application's factory backup eligibility rules and transport behavior have not been traced.

  Practical implication and claim boundary

  The setting is relevant when assessing access to application data. No successful backup export, authorization bypass, or data-recovery path is claimed from the attribute alone.

Forensic method and limitations

  The Java view was generated using JADX 1.5.0. Raw Dalvik disassembly was generated using Apktool 2.5.0-dirty with resource decoding disabled. Readable resource XML comes from the JADX resource output. The smali trees contain 4,559 and 310 class definitions, matching their respective DEX class counts, for 4,869 total classes.

  The initial JADX log records two errors. An explicit undecompiled placeholder was identified in JsonReader.skipUnquotedValue(); a targeted simple-mode run produced a reconstruction. The second counted error was not attributed to a separate identified method. A fallback-mode attempt failed because of an unavailable decompiler pass. These diagnostics remain in jadx.log (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx.log`), jadx_fallback.log (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx_fallback.log`), and jadx_simple.log (`ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/APK_RESEARCH/STOPWATCH_RESEARCH/jadx_simple.log`). Raw instructions control conclusions where a Java reconstruction is ambiguous or wrong.

  The targeted decompiler log reports loading an API 34 reference index. That index is not treated as the factory framework implementation. The framework relationships in this report are supported by the factory framework.jar and services.jar disassembly.

  The bounded APK packaging inspection found no lib/ or assets/ entries, native method declarations, ELF members, extra DEX members under other filenames, or nested ZIP members identified by their initial signatures. Direct scans did not identify an APK-internal DexClassLoader or native loadLibrary path. Those observations do not exclude encoded resource content, reflection, or behavior supplied by the external platform.

  File and method links identify the exact research artifacts used for review. Line numbers are navigation aids into those disassemblies and reconstructions; the image and APK hashes anchor the underlying evidence.

  No APK-derived code was installed or executed on an Android device for this report. No identified application endpoint was contacted. The official AOSP certificate was retrieved only as a public signing-identity comparison reference. No source images, original APKs, earlier analyses, or synced project sources were modified.

Disclosure implications

  The principal security exposure is the combination within this application of public platform test signing identity, system shared-identity configuration, and enabled application debugging. Each has its own evidence above. The broad FileProvider configuration and permissionless exported service add distinct interfaces that should be assessed according to their actual access conditions.

  The shell runner and the additional helpers establish capabilities beyond timing and lap display. Their presence is documented without assuming that every helper executes during normal use. Their risk depends on the paths that invoke them and the authority available at those operations.

  The direct factory framework relationship establishes system-identity treatment and the specific package-name-based broadcast exception. This report makes no finding of a remote command channel through MyService, a proven silent installer, an established identifier-exfiltration chain, an identified operator, or a motive for including the code. Those claims are not required to substantiate the findings presented here.

