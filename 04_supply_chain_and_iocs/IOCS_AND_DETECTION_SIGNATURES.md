# Indicators of Compromise (IOCs) & Firmware Audit Signatures

Actionable network, cryptographic, binary, framework, and APK signatures extracted from the factory-state and live-captured **LOKMAT APPLLP 5 MAX (`C17S`)** to help security analysts, SOC teams, and researchers hunt for shared **Wiite / MTK BSP** infrastructure across other consumer, enterprise, or industrial Android devices.

---

## 1. Network Indicators (Defanged)

### 1.1 Confirmed Live Network Activity (Nov 19 & Nov 24–26 Captures)

| Indicator | Type | Observed IP(s) | Source Component | Notes |
|---|---|---|---|---|
| `hxxp://www[.]weitetech[.]cn/version/check.xml` | URL (HTTP/80) | `47.83.14.42` | `services.jar` (`NewNetworkTimeUpdateService`) | Unauthenticated HTTP remote reboot (`Handler 99`) & identity-property control; 617-byte XML SHA-256 `19e1069800cf88cbf3811126452120a290ab82e957179615c6af36303b108d44` |
| `fota5p[.]adups[.]com` | Domain (TLS/443) | `119.28.184.101` | `com.adups.fota` (`PID 2029`, `UID 10041`) | Direct process-to-socket attribution; bidirectional encrypted TLS app-data records |
| `dcsdkos[.]dc16888888[.]com` | Domain (TLS/443) | `46.165.199.7`, `46.165.199.9`, `64.62.203.97`, `64.62.203.98`, `85.17.70.16`, `85.17.70.38`, `85.17.155.52`, `85.17.155.53`, `178.162.202.96`, `178.162.202.97` | `com.wiite.devicemsg` (`com.nasa` SDK) | Live DNS + TLS SNI `ClientHello` attempts (sinkholed / TCP RST during Nov 26 capture); publicly associated with Vo1d/Mzmess/BadBox infrastructure |

### 1.2 Statically Decoded / Obfuscated Endpoints (Factory APKs)

| Indicator | Source Component | Obfuscation Method |
|---|---|---|
| `hxxps://dcsdkos[.]dc16888888[.]com/sdkbin` | `WearDevicemsg.apk` (`com.nasa.memory.tool.g.f`) | Repeating-key XOR (`StringFogImpl`) — remote DEX/JAR bootstrap |
| `hxxps://dcsdkos[.]dc16888888[.]com/reportcompbin` | `WearDevicemsg.apk` (`com.nasa.memory.tool.g.h`) | Repeating-key XOR — device fingerprint/telemetry POST (empty `X509TrustManager`) |
| `hxxp://dcsdkos[.]dc16888888[.]com/sdkbin` | `WearDevicemsg.apk` (`g.e`) | Repeating-key XOR |
| `hxxp://dcsdkos[.]dc16888888[.]com/reportcompbin` | `WearDevicemsg.apk` (`g.g`) | Repeating-key XOR |
| `hxxp://dcsdk[.]100ulife[.]com/sdkbin` & `hxxps://...` | `WearDevicemsg.apk` (`g.a`, `g.b`) | Repeating-key XOR |
| `hxxp://dcsdk[.]100ulife[.]com/reportcompbin` & `hxxps://...` | `WearDevicemsg.apk` (`g.c`, `g.d`) | Repeating-key XOR |
| `hxxps://fota5p[.]adups[.]com/otainter-5.0/fota5/{detectSchedule,fullDetectSchedule,submitReport,fcmReport}.do` | `AdupsFota.apk` (`ServerApi.java`) | Character-array assembly |
| `hxxps://fota5p[.]adups[.]cn` | `AdupsFota.apk` (`ServerApi.java`) | Character-array assembly |
| `hxxps://fruet[.]adups[.]com/euft/repsta` | `AdupsFota.apk` (`ServerApi.java`) | Character-array assembly |

### 1.3 Additional Server-Returned Targeting Strings (`check.xml`)
- `<model>` values: `QG`, `X390`
- `<build>` values: `saga_x6_5091s_v12_20160612`, `MW101_D26CH_V1.8_20251227`, `MW101_D26CH_V2.2_20260128`, `MW101_D26CH_V2.4_20260208`, `MW101_D26CH_V2.5_20260314`, `MW101_D26CH_V2.7_20260327`, `MW101_D26CH_V3.0_20260402`, `MW101_D26CH_V3.2_20260420`

---

## 2. Cryptographic Signing & Trust-Anchor Indicators

| Artifact | SHA-256 Digest | Significance |
|---|---|---|
| Public AOSP `platform.x509.pem` (DER) | `c8a2e9bccf597c2fb6dc66bee293fc13f2fc47ec77bc6b2b0d52c11f51192ab8` | Signs **51/51** UID-1000 APKs and **93/127** total APKs (`platform.pk8` is public in AOSP) |
| Public AOSP `testkey.x509.pem` (DER) | `a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc` | Sole certificate in `/system/etc/security/otacerts.zip` and 9 APKs (`testkey.pk8` is public in AOSP) |
| Public AOSP `media.x509.pem` (DER) | `465983f7791f...` *(full digest in `03_public_aosp_signing_keys/`)* | Signs 3 factory APKs |
| Public AOSP `shared.x509.pem` (DER) | `28bbfe4a7b97...` | Signs 3 factory APKs |
| Public AOSP `networkstack.x509.pem` (DER) | `e1dbadce60dc...` | Signs 1 factory APK |

---

## 3. Factory Binary & APK SHA-256 Hashes (C17S Specimen #2)

| Factory Artifact Path | Size (bytes) | SHA-256 |
|---|---:|---|
| `/system/bin/init` (`security_setenforce(0)`) | 734,296 | `f02c418a06e4a2220615609924b647dddacd476756e74d4221f2bfe73a08bef3` |
| `/system/framework/services.jar` | 12,562,456 | `795ae46cb860b42805389d8a6133b8d88ece311051b002ec62a01c24e41c08d1` |
| `/system/framework/framework.jar` | 27,049,274 | `eb3f404e58eb94e6bb15ea96a80b55ba61d93008cd815d844890fd195db77760` |
| `/system/framework/framework-res.apk` | 37,883,706 | `4e8b775892fa4709db817cba30344d140345a93489758420c4f3b919e9e9ba74` |
| `/product/app/WearDevicemsg/WearDevicemsg.apk` | 8,172,512 | `4a67d6186fbe54c487d816ab9000788722376722149a543f69a1969d05dfccb0` |
| `/vendor/operator/app/Stopwatch/Stopwatch.apk` | 4,762,084 | `371a2701e301c3394797a3035144f2fa0e071d3e2236f0fb3feae0fcea08a61f` |
| `/product/priv-app/AdupsFota/AdupsFota.apk` | 7,367,820 | `619790f00d84e2993ceca569c946e7dc0ba9e347e12ec32c2d18cf1ca5abbcba` |
| `/system/lib64/lib_remote_simlock.so` | — | `b6e8777008ecb076a9acc16ca80700d83731b0d51037fc4a10f6de59686b14a5` |
| `/system/lib/lib_remote_simlock.so` | — | `2503522bdfa33e30dde38e8ac523b582b76b02722a5505fed015fcf3f30fbbab` |
| `/vendor/lib64/libmtk-rilop.so` | — | `c4c7e722717d5a3e8d200d45b2fdfdbc056a77c61da0c29a47b42d1362d18fb6` |
| `/vendor/lib64/libmtk-ril.so` | — | `aaaafff66ff5fdbeeee0f82b9932874f5c1c17bee759421c32093d3055996399` |
| `/vendor/lib64/vendor.mediatek.hardware.mtkradioex@1.0.so` | — | `089ea1272d83b5b370a6e03c8ac8264fb23905c4d9a7b753daeb408099e14916` |
| `/system/firmware/187_187.bin` (`PAR2802` MCU) | — | `56b9c5256d5e4a3da34fd710be7c6a3e63fe7f8de433d3700d59e35d06577b0c` |

---

## 4. Firmware, Code & BSP Fingerprints

- **Build / BSP Properties:** `ro.fota.oem=wiiteer6762_10.0`, `ro.fota.platform=MTK6762_10.0`, `ro.build.user=dengjun`, `ro.build.host=wtsv`, `ro.product.brand=SPRD` on MT6762/MT6765 silicon, `persist.fingerprint.gms=Xiaomi/olive/olive:...`
- **Framework Symbols:**
  - `android.content.res.Configuration.isSpecialApp(String)` matching `pkgName.contains("com.wiite.")`
  - `com.android.server.pm.WiitePackageManagerUtil.slientGrantRuntimePermission` *(exact typo)* reading `/system/etc/permissions/pms_sysapp_grant_permission_list.txt`
  - `com.android.server.NewNetworkTimeUpdateService` (`CheckVersionTask`, `CHECKPATH`, `0x63` -> `PowerManager.reboot("reboot")`)
  - `com.android.internal.os.ZygoteConnection` (`com.eg.android.AlipayGphone`, `persist.sys.pay_info`, default `"OPPO:OWW221"`)
- **SDK / Loader Markers (`WearDevicemsg`):** `com.nasa.cook.CookInit`, channel `"WIITE001001"`, `com.nasa.memory.tool.*`, `com.sun.galaxy.lib.OceanInit`, `letu.jar`, `/com/ocean/zoe/letu.jet`, `<filesDir>/.honor`, hardcoded AES key string `DE252F9AC7624D723212E7E70972134D`
- **Carrier RSU Markers (on `ro.carrier=unknown`):** `SubsidyLockAdaptation`, `com.verizon.modemvendor.mediatek`, `AT+ESLBLOB`, `AT+ESMLRSU`, `AT+EATTSLB`, `AT+ETMOSLB`

---

## 5. Quick Triage Commands for Auditing Another Suspected Wiite/MTK Device

Run read-only checks against an extracted firmware tree or ADB-connected target:

```bash
# 1. Check platform signing certificate against public AOSP platform.x509.pem (c8a2e9bc...2ab8)
apksigner verify --print-certs /path/to/framework-res.apk

# 2. Check OTA verification certificate against public AOSP testkey (a40da80a...f5dc)
unzip -p /path/to/system/etc/security/otacerts.zip | openssl x509 -outform DER | sha256sum

# 3. Check for Wiite permission registry & framework/BSP identifiers
ls -la /path/to/system/etc/permissions/pms_sysapp_grant_permission_list.txt
grep -E 'wiite|dengjun|wtsv|persist\.fingerprint\.gms|SPRD' /path/to/system/build.prop /path/to/vendor/build.prop

# 4. Check for Verizon/MTK subsidy-lock stack on non-carrier device
readelf -d /path/to/system/lib64/lib_remote_simlock.so | grep mtkradioex

# 5. Check live ADB device properties & SELinux enforcement
adb shell getenforce
adb shell getprop ro.fota.oem
adb shell getprop persist.fingerprint.gms
adb shell pm list packages | grep -E 'wiite|adups|verizon'
```
