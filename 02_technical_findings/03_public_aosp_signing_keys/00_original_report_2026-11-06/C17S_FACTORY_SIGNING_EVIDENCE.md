# Factory-State Signing Evidence — LOKMAT 5 MAX (C17S)
i compiled this report to show the signing of the devices apk's with a publicly known test key. 

The finding, at the strength the evidence supports:

* 51 of 51 packages that declare android.uid.system — the entire UID-1000 set — are signed with the AOSP platform test certificate c8a2e9bc…2ab8.

* 109 of 127 APKs (85.8%) across the three images are signed exclusively with AOSP public test keys: 93 platform, 9 testkey, 3 media, 3 shared, 1 networkstack.
* The other 18 are 12 private certificates (mostly Google prebuilts — normal, not a defect) and 6 that fail verification.
* otacerts.zip trusts testkey — a second, different public pair, anchoring OTA verification.

Why it's substantial rather than just untidy?

The severity isn't "signed with a certificate that is publicly known." It's that platform.pk8, the private half, is published in the same AOSP directory. Android gates android.uid.system on signature equality with the platform. All 51 rely on that gate. So anyone on earth who can download that file can produce an APK the package manager treats as signature-identical to the platform — which is the precondition for UID-1000 admission and for sharedUserId sharing with the 41 Wiite/ODM packages, the settings provider, telecom, and the package installer. That is a forgeable trust anchor in a shipped image, not a weak algorithm or a stale certificate.

**Derived exclusively from the factory partition images.**  Every package listed here was
identified by reading its own `AndroidManifest.xml` out of the image.

Date: 2026-11-06 · `apksigner` 0.9 · source: `extracted_super/{system,product,vendor}.img`

## 1. How the UID-1000 set was isolated (no inventory required)

UID 1000 (`SYSTEM_UID`) is not a property you look up in a list; it is declared by the package
itself. Every APK in the three images was enumerated, and its `AndroidManifest.xml` was parsed
for the `sharedUserId` attribute:

aapt2 dump xmltree --file AndroidManifest.xml <apk> | grep sharedUserId


`sharedUserId="android.uid.system"` is the declaration that places a package in UID 1000.
`framework-res.apk` (package `android`) carries the same declaration — it was not assumed, it
was read. No package was added to this set by any other means.

All `sharedUserId` values present across the 127 APKs in the images:

| APKs | sharedUserId |
|---|---|
| 51 | `android.uid.system` |
| 10 | `android.uid.phone` |
| 3 | `android.media` |
| 2 | `com.google.uid.shared` |
| 2 | `android.uid.networkstack` |
| 2 | `android.uid.shared` |
| 1 | `android.uid.systemui` |
| 1 | `android.uid.se` |
| 1 | `android.uid.bluetooth` |
| 1 | `android.uid.shell` |
| 1 | `android.uid.mms` |
| 1 | `com.google.android.apps.maps` |
| 51 | *(none declared)* |

Only `android.uid.system` maps to UID 1000. `android.uid.phone`, `.systemui`, `.bluetooth`,
`.se`, `.mms`, `.shell` and `.networkstack` are **different** UIDs and are excluded.

## 2. Result


APKs in the three images                    : 127
Packages declaring android.uid.system        : 51
Signed with the AOSP platform test key       : 51
Signed with any other certificate            : 0

All 51 carry the identical certificate:


c8a2e9bccf597c2fb6dc66bee293fc13f2fc47ec77bc6b2b0d52c11f51192ab8


| # | package | APK path in image | sharedUserId | signer SHA-256 |
|---|---|---|---|---|
| 1 | `com.wiite.agingtest` | `/product/app/WearAgingTest/WearAgingTest.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 2 | `com.wiite.wiitestore` | `/product/app/WearAppDialStore/WearAppDialStore.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 3 | `com.wiite.freezeapp` | `/product/app/WearAppFreeze/WearAppFreeze.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 4 | `com.wiite.breathtraining` | `/product/app/WearBreath/WearBreath.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 5 | `com.wiite.mycalender` | `/product/app/WearCalendar/WearCalendar.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 6 | `com.wiite.camera` | `/product/app/WearCamera/WearCamera.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 7 | `com.wiite.cleantask` | `/product/app/WearCleanTaskPro/WearCleanTaskPro.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 8 | `com.android.deskclock` | `/product/app/WearClock/WearClock.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 9 | `com.wiite.dev` | `/product/app/WearConfig/WearConfig.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 10 | `com.wiite.devicemsg` | `/product/app/WearDevicemsg/WearDevicemsg.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 11 | `com.wiite.dbf.androidp_contacts` | `/product/app/WearDialerContacts/WearDialerContacts.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 12 | `com.wiite.filemanager` | `/product/app/WearFileManager/WearFileManager.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 13 | `com.sprots.wiiteer.fitness` | `/product/app/WearFitnessUart/WearFitnessUart.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 14 | `com.android.gallery3d` | `/product/app/WearGallerySquare/WearGallerySquare.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 15 | `com.wiite.wearhealthuart` | `/product/app/WearHealthStepUart/WearHealthStepUart.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 16 | `com.wiite.wiite_heartrate` | `/product/app/WearHeartRateUart/WearHeartRateUart.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 17 | `com.wiite.dbf.wiitedesktopsettings` | `/product/app/WearHomeSettings/WearHomeSettings.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 18 | `com.wiite.home` | `/product/app/WearHomeSportDM101/WearHomeSportDM101.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 19 | `com.wiite.power` | `/product/app/WearInChargingUi/WearInChargingUi.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 20 | `com.wiite.wearlanguagesettings` | `/product/app/WearLanguageSettings/WearLanguageSettings.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 21 | `com.wiite.dbf.wiitemms` | `/product/app/WearMms/WearMms.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 22 | `com.android.music` | `/product/app/WearMusic/WearMusic.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 23 | `com.wiite.wear.dy.recorder` | `/product/app/WearRecorder/WearRecorder.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 24 | `com.wiite.reliabletest` | `/product/app/WearReliableTest/WearReliableTest.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 25 | `com.wiite.screenrecorder` | `/product/app/WearScreenRecord/WearScreenRecord.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 26 | `com.wiite.wearuart` | `/product/app/WearSdkUart/WearSdkUart.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 27 | `com.wiite.wiite_sleep` | `/product/app/WearSleepUart/WearSleepUart.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 28 | `com.wiite.wiite_bloodoxygen` | `/product/app/WearSpoUart/WearSpoUart.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 29 | `com.wiite.bluetoothvcard` | `/product/app/WearSyncContact/WearSyncContact.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 30 | `com.wiite.wearthirdappadater` | `/product/app/WearThirdPartAppAdapter/WearThirdPartAppAdapter.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 31 | `com.android.watchweather` | `/product/app/WearWeather/WearWeather.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 32 | `com.mediatek.omacp` | `/product/priv-app/Omacp/Omacp.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 33 | `com.wiite.WiiteCommon` | `/product/priv-app/WearCommon/WearCommon.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 34 | `com.wiite.devicedaemon` | `/product/priv-app/WearDeviceDeamPix/WearDeviceDeamPix.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 35 | `com.ss.oobe` | `/product/priv-app/WearOOBE/WearOOBE.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 36 | `com.android.settings` | `/product/priv-app/WearSettings/WearSettings.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 37 | `com.wiite.systemmode` | `/product/priv-app/WearSystemMode/WearSystemMode.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 38 | `com.mediatek.batterywarning` | `/system/app/BatteryWarning/BatteryWarning.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 39 | `com.android.keychain` | `/system/app/KeyChain/KeyChain.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 40 | `com.signal.main` | `/system/app/WearFactoryMode/WearFactoryMode.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 41 | `fdy.wiitter.com` | `/system/app/WearScreenLock/WearScreenLock.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 42 | `android` | `/system/framework/framework-res.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 43 | `com.mediatek` | `/system/framework/mediatek-res.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 44 | `com.android.dynsystem` | `/system/priv-app/DynamicSystemInstallationService/DynamicSystemInstallationService.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 45 | `com.android.location.fused` | `/system/priv-app/FusedLocation/FusedLocation.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 46 | `com.android.inputdevices` | `/system/priv-app/InputDevices/InputDevices.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 47 | `com.mediatek.location.lppe.main` | `/system/priv-app/LPPeService/LPPeService.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 48 | `com.wapi.wapicertmanager` | `/system/priv-app/WapiCertManager/WapiCertManager.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 49 | `com.android.providers.settings` | `/system/priv-app/WearSettingsProvider/WearSettingsProvider.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 50 | `com.android.server.telecom` | `/system/priv-app/WearTelecom/WearTelecom.apk` | `android.uid.system` | `c8a2e9bccf59…` |
| 51 | `com.wiite.wiite_stopwatch` | `/vendor/operator/app/Stopwatch/Stopwatch.apk` | `android.uid.system` | `c8a2e9bccf59…` |

## 3. Whole-image sweep (all 127 APKs)

| verdict | APKs |
|---|---|
| AOSP platform test key | 93 |
| other signer | 28 |
| no signer / verification error | 6 |

Of the 28 non-platform signers, 16 are other **AOSP public test keys** (testkey, media,
shared, networkstack) and 8 are private certificates:

| APKs | certificate SHA-256 | note |
|---|---|---|
| 4 | `f0fd6c5b410f…` | non-AOSP |
| 2 | `5fa42212ad40…` | non-AOSP |
| 1 | `1a97a9c02f66…` | non-AOSP |
| 1 | `8a2978953e44…` | non-AOSP |
| 1 | `bf62231e28f0…` | non-AOSP |
| 1 | `d14a5a7cea1e…` | non-AOSP |
| 1 | `d45f076fe23a…` | non-AOSP |
| 1 | `184605095be6…` | non-AOSP |

Six APKs fail signature verification with `JAR signature … indicates the APK is signed
using APK Signature Scheme v2 but no such signature was found. Signature stripped?` — their
v2 signature block is absent while the v1 manifest still asserts it. Full list in
`C17S_FACTORY_APK_SIGNATURES.tsv` (verdict `NO_SIGNER_OR_ERROR`) and the raw verifier output
in `C17S_FACTORY_APK_SIGNATURES.log`.

## 4. OTA verification anchor (from the images)


extracted_super/system/system/etc/security/otacerts.zip
testkey.x509.pem -> SHA-256 a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc (testkey)


## 5. Reference key provenance

The AOSP certificates were downloaded from
`android.googlesource.com/platform/build/+/refs/heads/main/target/product/security/` and hashed
on this host with `keytool -printcert`. Digests are recorded in
`C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv`. The `platform` private key (`platform.pk8`) is published
in that same directory.

## 6. Reproduction


cd C17S_LOKMAT5MAX_FACTORY_STATE
# 1. isolate UID 1000 from the images, no inventory
find extracted_super -name '*.apk' -print0 | while IFS= read -r -d '' a; do
  s=$(aapt2 dump xmltree --file AndroidManifest.xml "$a" | grep -c 'android.uid.system')
  [ "$s" -gt 0 ] && echo "$a"
done
# 2. signature of each
apksigner verify --print-certs <apk>


## 7. Artifacts in this directory

| File | Contents |
|---|---|
| `C17S_FACTORY_UID1000_APPS.tsv` | the 51 UID-1000 packages with sharedUserId and signer |
| `C17S_FACTORY_APK_SIGNATURES.tsv` | all 127 APKs: package, size, APK SHA-256, cert, v1/v2/v3, verdict |
| `C17S_FACTORY_APK_SIGNATURES.log` | raw `apksigner` output for every APK |
| `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv` | the eight AOSP certs with locally computed digests |

### SHA-256 of the data artifacts

| File | SHA-256 |
|---|---|
| `C17S_FACTORY_UID1000_APPS.tsv` | `f5043b19bd362a8bcbac1298eb0a9bed0ef834eae119348775ff0da93e0bf1ec` |
| `C17S_FACTORY_APK_SIGNATURES.tsv` | `0d2d9681225f9ce9f104a9bdb9ecf0425e73c512edab568585747c094f240349` |
| `C17S_FACTORY_APK_SIGNATURES.log` | `8c2299e733ed4d50bc3facf62a5547e1572b33e2589c6d6f3afb037995f37d47` |
| `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv` | `40b5a7bd82d8f92e8f2d37dcd0fedaa0aaec47628489544d9bf895bda9be1845` |
