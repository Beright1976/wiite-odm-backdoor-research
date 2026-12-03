# Factory-State Signing Evidence — LOKMAT 5 MAX (C17S)
i compiled this report to show the signing of the devices apk's with a publicly known test key. 

Revision 2 · 2026-11-07. Supersedes the 2026-11-06 revision, which is preserved unchanged in
`00_original_report_2026-11-06/`. Every change is listed in
`C17S_FACTORY_SIGNING_EVIDENCE_CORRECTIONS.md`.

Specimen: the untouched, never-booted factory-state LOKMAT 5 MAX (C17S) unit. Every result in
this report comes from that unit's factory partition images. It is a different physical unit
from the one used to build the C17S hardware and software databases.

The finding, at the strength the evidence supports:

* 51 of 51 packages that declare android.uid.system — the entire UID-1000 set — are signed with the AOSP platform test certificate c8a2e9bc…2ab8. For all 51, the certificate bytes extracted from the APK's own signing block are byte-identical (`cmp`) to AOSP `platform.x509.pem` (Section 2a).
* The published AOSP `platform.pk8` is the private key of that certificate: the public key derived from it is byte-identical to the public key in the certificate that signs the device framework (`framework-res.apk`, package `android`), and a signature made with `platform.pk8` verifies under that device certificate (Section 2b).

* 109 of 127 APKs (85.8%) across the three images are signed exclusively with AOSP public test keys: 93 platform, 9 testkey, 3 media, 3 shared, 1 networkstack.
* The other 18 are 12 APKs signed with 8 distinct private certificates (10 Google prebuilts by package name — normal, not a defect — plus `com.wiite.faceunlocklauncher` and `com.miui.calculator`) and 6 that fail verification.
* otacerts.zip trusts testkey — a second, different public pair, anchoring OTA verification. Its private half, `testkey.pk8`, is published in the same AOSP directory and is proven to match the device's OTA certificate (Section 4).

Why it's substantial rather than just untidy?

The severity isn't "signed with a certificate that is publicly known." It's that platform.pk8, the private half, is published in the same AOSP directory. Android gates android.uid.system on signature equality with the platform. All 51 rely on that gate. So anyone on earth who can download that file can produce an APK the package manager treats as signature-identical to the platform — which is the precondition for UID-1000 admission and for sharedUserId sharing with all 51 UID-1000 packages: the framework itself (`android`), the 41 packages shipped under Wear*/Stopwatch paths (these 41 include the settings provider `com.android.providers.settings` and telecom `com.android.server.telecom`), and 9 further MediaTek, AOSP and WAPI packages. The same published key also signs 42 platform-signed packages that are not UID 1000, among them the package installer (`com.android.packageinstaller`), SystemUI (`com.android.systemui`, `android.uid.systemui`) and `com.adups.fota`; an APK signed with that key carries a signature identical to theirs. That is a forgeable trust anchor in a shipped image, not a weak algorithm or a stale certificate.

**Derived exclusively from the factory partition images.**  Every package listed here was
identified by reading its own `AndroidManifest.xml` out of the image.

Original evidence date: 2026-11-06 · revision-2 artifacts generated 2026-11-07 · `apksigner` 0.9 · `aapt2` 2.19-debian · OpenSSL 3.0.2 · Python 3.10.12 · source: `extracted_super/{system,product,vendor}.img`

## 1. How the UID-1000 set was isolated (no inventory required)

UID 1000 (`SYSTEM_UID`) is not a property you look up in a list; it is declared by the package
itself. Every APK in the three images was enumerated, and its `AndroidManifest.xml` was parsed
for the `sharedUserId` attribute:

aapt2 dump xmltree --file AndroidManifest.xml <apk> | grep sharedUserId


`sharedUserId="android.uid.system"` is the declaration that places a package in UID 1000.
`framework-res.apk` (package `android`) carries the same declaration — it was not assumed, it
was read. No package was added to this set by any other means.

All `sharedUserId` values present across the 127 APKs in the images (per-APK values:
`C17S_FACTORY_APK_SHAREDUSERID.tsv`; raw `aapt2` line for every APK:
`C17S_FACTORY_APK_SHAREDUSERID.log`):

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

The 51 packages carrying `android.uid.system` in this sweep are the same 51 packages listed in
`C17S_FACTORY_UID1000_APPS.tsv` (sorted package lists compared with `cmp`: identical).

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

### 2a. Certificate byte comparison (all 51)

The signing certificate of every UID-1000 APK was extracted as raw DER from the APK Signing
Block (`tools/extract_apk_signing_cert.py`, every v2/v3 signer block present) and compared
byte-for-byte with AOSP `platform.x509.pem` converted to DER:

```
UID-1000 APKs with >=1 certificate extracted : 51 of 51
certificate blocks extracted                 : 101 (v2 and/or v3)
cmp IDENTICAL to AOSP platform.x509.der      : 101 of 101 (1196 bytes each)
```

Per-file results: `C17S_FACTORY_PLATFORM_KEY_PROOF.log`, Section C2. Extracted certificates:
`02_device_extracted_certs/uid1000_all51/`.

### 2b. The published private key belongs to the device certificate

```
public key derived from AOSP platform.pk8              : 292 bytes
public key in device framework-res.apk v3 certificate  : 292 bytes
cmp                                                    : IDENTICAL
message 04_signature_roundtrip/message.txt signed with platform.pk8,
verified with the device framework-res.apk certificate : Verified OK
```

Full record: `C17S_FACTORY_PLATFORM_KEY_PROOF.log`, Sections D and E. `platform.pk8` provenance:
same log, Section B (AOSP `platform/build` commit `045a3d6a3e359633a14853a5a5e1e4f2a11cbdae`;
re-fetched at that pinned commit, `cmp` identical).

## 3. Whole-image sweep (all 127 APKs)

| verdict | APKs |
|---|---|
| AOSP platform test key | 93 |
| other signer | 28 |
| no signer / verification error | 6 |

Of the 28 non-platform signers, 16 APKs are signed with other **AOSP public test keys**
(testkey, media, shared, networkstack) and 12 APKs are signed with 8 distinct private
certificates:

| APKs | AOSP key | certificate SHA-256 |
|---|---|---|
| 9 | testkey | `a40da80a59d1…` |
| 3 | media | `465983f7791f…` |
| 3 | shared | `28bbfe4a7b97…` |
| 1 | networkstack | `e1dbadce60dc…` |

| APKs | certificate SHA-256 | note | package(s) |
|---|---|---|---|
| 4 | `f0fd6c5b410f…` | non-AOSP | `com.google.android.gms`, `com.google.android.gsf`, `com.google.android.configupdater`, `com.google.android.onetimeinitializer` |
| 2 | `5fa42212ad40…` | non-AOSP | `com.google.android.networkstack`, `com.google.android.networkstack.permissionconfig` |
| 1 | `1a97a9c02f66…` | non-AOSP | `com.wiite.faceunlocklauncher` (`/product/app/FaceUnlockLauncher/`) |
| 1 | `8a2978953e44…` | non-AOSP | `com.google.android.gms.location.history` |
| 1 | `bf62231e28f0…` | non-AOSP | `com.google.android.modulemetadata` |
| 1 | `d14a5a7cea1e…` | non-AOSP | `com.google.android.ext.shared` |
| 1 | `d45f076fe23a…` | non-AOSP | `com.miui.calculator` (`/system/app/WearCalculator/`) |
| 1 | `184605095be6…` | non-AOSP | `com.google.android.ext.services` |

Ten of the twelve carry Google package names. Two do not: `com.wiite.faceunlocklauncher`, and
`com.miui.calculator`, a MIUI package name shipped under a Wear* path in this image. The owners
of certificates `1a97a9c02f66…` and `d45f076fe23a…` were not determined: OPEN_BOUNDARY.

Six APKs fail signature verification with `JAR signature … indicates the APK is signed
using APK Signature Scheme v2 but no such signature was found. Signature stripped?` — their
v2 signature block is absent while the v1 manifest still asserts it. Full list in
`C17S_FACTORY_APK_SIGNATURES.tsv` (verdict `NO_SIGNER_OR_ERROR`) and the raw verifier output
in `C17S_FACTORY_APK_SIGNATURES.log` (the message occurs 6 times). The six:

| package | APK path in image |
|---|---|
| `com.google.android.apps.maps` | `/product/app/Maps/Maps.apk` |
| `com.google.android.ims` | `/product/priv-app/CarrierServices/CarrierServices.apk` |
| `com.google.android.gms.policy_sidecar_aps` | `/product/priv-app/GmsCore/m/independent/AndroidPlatformServices.apk` |
| `com.android.vending` | `/product/priv-app/Phonesky/Phonesky.apk` |
| `com.google.android.googlequicksearchbox` | `/product/priv-app/Velvet/Velvet.apk` |
| `com.wiite.inputmethod.pinyin` | `/system/app/WearPinyinIme/WearPinyinIme.apk` |

This specimen has never been booted, so whether the package manager admits these six on a
running device was not tested: OPEN_BOUNDARY.

Platform-signed APKs that are not UID 1000: 93 − 51 = 42. Among them are
`com.android.packageinstaller` (no `sharedUserId`), `com.android.systemui`
(`android.uid.systemui`) and `com.adups.fota` (no `sharedUserId`). Per-APK values:
`C17S_FACTORY_APK_SHAREDUSERID.tsv`.

Note on the `v1` / `v2` / `v3` columns of `C17S_FACTORY_APK_SIGNATURES.tsv`: they record
apksigner's "Verified using vN scheme" lines, which are not the same as signature-block
presence. Example: `framework-res.apk` (`sdkVersion:'29'`) reports v2 = false, while a v2
signer block is present in the file and its certificate was extracted
(`02_device_extracted_certs/framework-res.v2.cert0.der`, byte-identical to AOSP platform).

## 4. OTA verification anchor (from the images)


extracted_super/system/system/etc/security/otacerts.zip
testkey.x509.pem -> SHA-256 a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc (testkey)

```
otacerts.zip                                             : 1089 bytes, 1 entry: testkey.x509.pem (1675 bytes)
device testkey.x509.pem vs AOSP testkey.x509.pem         : cmp IDENTICAL (PEM 1675 bytes; DER 1196 bytes)
public key from AOSP testkey.pk8 vs device OTA cert      : cmp IDENTICAL (292 bytes)
message signed with testkey.pk8, verified with device OTA cert : Verified OK
```

Full record: `C17S_FACTORY_OTACERTS.log`; copy of the device file and its extracted certificate:
`03_otacerts/`. Scope: the system-partition `otacerts.zip` only. Whether the recovery image
carries its own OTA verification keys, and which, was not examined: OPEN_BOUNDARY.


## 5. Reference key provenance

The AOSP certificates were downloaded from
`android.googlesource.com/platform/build/+/refs/heads/main/target/product/security/` and hashed
on this host with `keytool -printcert`. Digests are recorded in
`C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv`. The `platform` private key (`platform.pk8`) is published
in that same directory.

Revision 2: `platform.x509.pem`, `platform.pk8`, `testkey.x509.pem`, `testkey.pk8`,
`shared.x509.pem`, `media.x509.pem` and `networkstack.x509.pem` were downloaded again into
`01_aosp_reference_keys/`. `refs/heads/main` resolved to commit
`045a3d6a3e359633a14853a5a5e1e4f2a11cbdae`; the four platform/testkey files were fetched a
second time at that pinned commit and are `cmp` identical. The SHA-256 of each re-downloaded
certificate (DER) equals its digest in `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv`
(`C17S_FACTORY_PLATFORM_KEY_PROOF.log`, Sections B and F).

## 6. Reproduction

```
cd C17S_LOKMAT5MAX_FACTORY_STATE
# 1. isolate UID 1000 from the images, no inventory (match the quoted value)
find extracted_super -name '*.apk' -print0 | while IFS= read -r -d '' a; do
  s=$(aapt2 dump xmltree --file AndroidManifest.xml "$a" | grep -c '="android.uid.system"')
  [ "$s" -gt 0 ] && echo "$a"
done
# 2. signature of each (example: the framework)
apksigner verify --print-certs extracted_super/system/system/framework/framework-res.apk
# 3. certificate bytes from the signing block vs AOSP platform certificate
python3 cisa_collaboration/tools/extract_apk_signing_cert.py extracted_super/system/system/framework/framework-res.apk framework-res
openssl x509 -in cisa_collaboration/01_aosp_reference_keys/platform.x509.pem -outform DER -out platform.x509.der
cmp framework-res.v3.cert0.der platform.x509.der
# 4. published private key vs device certificate
openssl pkey -inform DER -in cisa_collaboration/01_aosp_reference_keys/platform.pk8 -pubout -outform DER -out platform.pk8.public.der
openssl x509 -inform DER -in framework-res.v3.cert0.der -pubkey -noout -out framework-res.cert.public.pem
openssl pkey -pubin -in framework-res.cert.public.pem -outform DER -out framework-res.cert.public.der
cmp platform.pk8.public.der framework-res.cert.public.der
openssl dgst -sha256 -sign cisa_collaboration/01_aosp_reference_keys/platform.pk8 -keyform DER -out message.sig cisa_collaboration/04_signature_roundtrip/message.txt
openssl dgst -sha256 -verify framework-res.cert.public.pem -signature message.sig cisa_collaboration/04_signature_roundtrip/message.txt
```

The 2026-11-06 revision's step 1 used `grep -c 'android.uid.system'`. That pattern also matches
`android.uid.systemui` and returns 52 APKs (the extra one is
`extracted_super/product/priv-app/WearSystemUIWithLegacyRecents/WearSystemUIWithLegacyRecents.apk`);
the quoted pattern above returns 51. Record: `C17S_FACTORY_REPRODUCTION_CHECK.log`.

## 7. Artifacts in this directory

| File | Contents |
|---|---|
| `C17S_FACTORY_SIGNING_EVIDENCE.md` | this report (revision 2) |
| `C17S_FACTORY_SIGNING_EVIDENCE_CORRECTIONS.md` | every change from the 2026-11-06 revision, original text and revised text |
| `C17S_FACTORY_UID1000_APPS.tsv` | the 51 UID-1000 packages with sharedUserId and signer (unchanged) |
| `C17S_FACTORY_APK_SIGNATURES.tsv` | all 127 APKs: package, size, APK SHA-256, cert, v1/v2/v3, verdict (unchanged) |
| `C17S_FACTORY_APK_SIGNATURES.log` | raw `apksigner` output for every APK (unchanged) |
| `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv` | the eight AOSP certs with locally computed digests (unchanged) |
| `C17S_FACTORY_APK_SHAREDUSERID.tsv` | all 127 APKs: path, package, sharedUserId, cert, verdict (new) |
| `C17S_FACTORY_APK_SHAREDUSERID.log` | raw `aapt2` sharedUserId line for every APK (new) |
| `C17S_FACTORY_PLATFORM_KEY_PROOF.log` | key provenance, certificate byte comparison 51/51, private-key match, signature round trip (new) |
| `C17S_FACTORY_OTACERTS.log` | otacerts listing, byte comparison, testkey private-key match, signature round trip (new) |
| `C17S_FACTORY_REPRODUCTION_CHECK.log` | original vs corrected Section 6 step-1 pattern, 52 vs 51 (new) |
| `C17S_CISA_ARTIFACT_MANIFEST.tsv` | SHA-256 and byte size of every other file in this directory (new) |
| `00_original_report_2026-11-06/` | the superseded 2026-11-06 report, unchanged |
| `01_aosp_reference_keys/` | AOSP certificates and private keys as downloaded, DER conversions, derived public keys |
| `02_device_extracted_certs/` | certificates extracted from device APK signing blocks; `uid1000_all51/` holds all 51 |
| `03_otacerts/` | `cmp`-identical copy of the device `otacerts.zip` and its extracted certificate |
| `04_signature_roundtrip/` | the test message and the two signatures (platform.pk8, testkey.pk8) |
| `tools/extract_apk_signing_cert.py` | APK Signing Block certificate extractor used in Sections 2a, 2b and 6 |

The four unchanged data artifacts are `cmp` identical to the copies in
`APK_RESEARCH/C17S_LOKMAT_5_MAX_apk_test_key_signing/`.

### SHA-256 of the data artifacts

| File | SHA-256 |
|---|---|
| `C17S_FACTORY_UID1000_APPS.tsv` | `f5043b19bd362a8bcbac1298eb0a9bed0ef834eae119348775ff0da93e0bf1ec` |
| `C17S_FACTORY_APK_SIGNATURES.tsv` | `0d2d9681225f9ce9f104a9bdb9ecf0425e73c512edab568585747c094f240349` |
| `C17S_FACTORY_APK_SIGNATURES.log` | `8c2299e733ed4d50bc3facf62a5547e1572b33e2589c6d6f3afb037995f37d47` |
| `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv` | `40b5a7bd82d8f92e8f2d37dcd0fedaa0aaec47628489544d9bf895bda9be1845` |

SHA-256 and byte size of every file in this directory, the new artifacts included:
`C17S_CISA_ARTIFACT_MANIFEST.tsv`.
