# WearDevicemsg.apk — Static Firmware Security Findings and Capability Disclosure

**Subject:** LOKMAT APPLLP 5 MAX (C17S)  
**Application:** `com.wiite.devicemsg`  
**Installed APK path:** `/product/app/WearDevicemsg/WearDevicemsg.apk`  
**Evidence source:** Preserved factory-state firmware  
**Analysis methodology:** Static examination of the original APK, signing certificate, Android manifest, DEX implementation, decoded constants, and recovered control flow  
**Assessment date:** October 26, 2026

## Executive finding

The factory firmware contains `WearDevicemsg.apk`, a preinstalled Android application whose implementation combines:

- Android system-UID configuration and a publicly reproducible AOSP platform signing identity.
- Debugging enabled in the production APK.
- An exported service capable of initializing the embedded SDK.
- Device fingerprint construction and device-information reporting.
- Configured remote communication endpoints.
- Server-directed acquisition of executable software.
- Loading and invocation of that software through Android's `DexClassLoader`.
- An HTTPS POST implementation that disables certificate-chain validation.
- Executable commands that weaken permissions on an application storage directory.
- Obfuscation of infrastructure addresses, executable-loading parameters, and other configuration strings.

These capabilities are established by code distributed inside the APK. Their existence does not depend on demonstrating malicious intent, successful exploitation, historical server activity, or execution of a particular downloaded payload.

The principal security concern is the combination of privileged application identity, publicly reproducible signing credentials, and remotely extensible executable behavior.

The APK also implements an independent device-information collection and reporting system.

## Original evidence identity

| Property | Verified value |
|---|---|
| Filename | `WearDevicemsg.apk` |
| Package name | `com.wiite.devicemsg` |
| Installed partition | `/product` |
| APK size | 8,172,512 bytes |
| SHA-256 | `4a67d6186fbe54c487d816ab9000788722376722149a543f69a1969d05dfccb0` |
| Executable DEX files | `classes.dex`, `classes2.dex` |
| Native `.so` files | None found in the APK archive |
| Application version | `1.0` |
| Version code | `1` |
| Minimum SDK | `24` |
| Target SDK | `30` |
| Compile SDK | `32` |

The SHA-256 value was recalculated from the preserved factory APK during this assessment.

The decoded application consists of the `com.wiite.devicemsg` package and an embedded SDK principally organized under `com.nasa.cook` and `com.nasa.memory`.

The original APK and its decompiled contents are the primary evidence for the findings below.

## Public AOSP platform signing key and system identity

### Verified certificate identity

The APK contains the signing certificate in `META-INF/CERT.RSA`.

Certificate inspection produced:

| Property | Value |
|---|---|
| Subject | `C=US, ST=California, L=Mountain View, O=Android, OU=Android, CN=Android, emailAddress=android@android.com` |
| Issuer | Same as subject |
| Serial | `B3998086D056CFFA` |
| SHA-1 | `27196E386B875E76ADF700E7EA84E4C6EEE33DFA` |
| SHA-256 | `C8A2E9BCCF597C2FB6DC66BEE293FC13F2FC47EC77BC6B2B0D52C11F51192AB8` |
| Public key | RSA, 2048 bits |
| Certificate validity | April 15, 2008–September 1, 2035 |
| Certificate signature algorithm | `md5WithRSAEncryption` |

The extracted certificate's SHA-256 fingerprint was compared directly with Google's publicly hosted AOSP `platform.x509.pem`.

**Result: Exact fingerprint match.**

The corresponding `platform.pk8` private key is publicly distributed in the AOSP source repository.

This proves that the APK uses the publicly available AOSP platform test signing identity rather than a device-manufacturer-exclusive production signing key.

### APK signature verification

Java's JAR signature verifier reported:

`jar verified, with signer errors.`

The signer errors included the self-signed certificate and the absence of a trusted certification path. The verifier also reported missing timestamp information and Java JAR-reader inconsistencies for individual entries.

These diagnostic details are preserved separately from the Android certificate identity finding. Java's JAR verifier is not a substitute for independent verification of every Android APK signing scheme.

### Shared system identity

The manifest declares:

`android:sharedUserId="android.uid.system"`

The earlier research specimen independently established UID 1000 execution for the installed application.

This is not root UID 0. It is Android's system identity, which provides materially different privilege and application-isolation properties from an ordinary application UID.

### Security consequence

Android uses signing certificates to establish application signing identity, evaluate compatible updates, and authorize qualifying shared-UID relationships.

A publicly distributed private signing key cannot provide exclusive publisher authentication.

Consequently, the signing identity used by this privileged application is reproducible by parties who possess the public AOSP key.

A party with that key can sign an APK using the same cryptographic identity. Whether any particular APK can be installed, replace an existing system application, or join a shared UID depends on the applicable Android installation and signing rules.

The demonstrated defect is the use of publicly available test signing credentials as the signing identity of a privileged factory application.

### Independent debugging exposure

The same manifest declares:

`android:debuggable="true"`

This deliberately enables the application's Android debugging configuration.

It does not independently enable remote debugging or bypass device authorization, but it enlarges the attack and inspection surface when an authorized debugging interface is available.

**Combined finding:** The factory firmware distributes a system-UID application with debugging enabled and a signing identity reproducible using publicly available AOSP development credentials.

## Remotely directed executable-code acquisition and loading

This is the APK's most consequential functional implementation.

### Code ownership

The relevant recovered implementation is:

| Class | Recovered source name | Function |
|---|---|---|
| `com.nasa.cook.CookInit` | `CookInit` | SDK entry point |
| `com.nasa.memory.tool.h` | `CoreHelper.java` | Initialization, remote metadata, version handling and download coordination |
| `com.nasa.memory.tool.l` | `HttpUtils.java` | Network requests and file download |
| `com.nasa.memory.tool.o` | `MD5.java` | Local file digest computation |
| `com.nasa.memory.tool.n` | `LegendCore.java` | Executable loading and reflective invocation |
| `com.nasa.memory.tool.s` | `SDKTools.java` | Local storage and file preparation |

### Initialization

`UploadingService.onCreate()` invokes:

`CookInit.init(this, "WIITE001001")`

`CookInit.init()` delegates to the embedded SDK's `CoreHelper` implementation.

The string `WIITE001001` is the configured SDK channel identifier in this application.

### Remote bootstrap

`CoreHelper` calls the network implementation with the decoded SDK bootstrap address:

`https://dcsdkos.dc16888888.com/sdkbin`

The bootstrap request includes application and device information constructed by the SDK.

The response-processing implementation expects a JSON object containing a `data` field.

The nested object is parsed for:

- `versionNo`
- `url`
- `md5`

These identifiers are not interpretations of an undocumented protocol. They were recovered directly from the APK's encoded constants and the corresponding JSON parsing statements.

### Server-directed component selection

The version-management implementation compares the received version number against a locally stored version value.

The implementation subsequently uses the supplied URL and MD5 value to determine whether a local executable component should be downloaded or updated.

Local version and retry information is maintained through the SDK's preferences implementation.

### Executable download

`HttpUtils.java` contains an HTTP GET implementation that:

- Opens a connection to the supplied URL.
- Writes the downloaded response into a temporary file.
- Uses a local destination associated with the SDK's executable component.
- Renames the temporary file to the intended destination.

The code checks the HTTP response status and contains exception-handling paths.

### File integrity comparison

The SDK's `MD5.java` implementation calculates a file digest using:

`MessageDigest.getInstance("md5")`

`CoreHelper` compares the resulting digest with the MD5 value supplied in the remote metadata.

This establishes file-integrity comparison against the metadata provider's expected digest.

It does not establish independent authentication of the executable's publisher.

### Executable-code loading

`LegendCore.java` uses reflection to construct:

`dalvik.system.DexClassLoader`

The following relevant parameters were decoded directly from the APK:

| Purpose | Decoded value |
|---|---|
| Executable class loader | `dalvik.system.DexClassLoader` |
| Class-loading method | `loadClass` |
| Loaded class | `com.sun.galaxy.lib.OceanInit` |
| Initialization method | `init` |
| Executable file extension | `.jar` |
| Component identifier | `letu` |
| Optional embedded resource | `/com/ocean/zoe/letu.jet` |

After obtaining the class, the code uses reflection to locate and invoke the initialization method.

The implementation passes an Android `Context` and an identifying string to the loaded code.

### Alternative embedded-resource path

The SDK checks for an embedded resource at:

`/com/ocean/zoe/letu.jet`

If available, its code provides a path for preparing that resource for subsequent loading.

The inspected APK ZIP listing did not identify that resource.

The missing resource is a distinct observation; it does not invalidate the separately implemented remote download path.

### Security consequence

The executable implementation of the application is not necessarily limited to the code present in the original APK.

The APK contains a mechanism for acquiring additional executable software and invoking that software within the hosting application's execution context.

The corresponding private signing key for the hosting application is public, and the installed application's process identity is system UID 1000 on the original specimen.

The examined executable-loading path verifies an MD5 digest obtained from the remote metadata. No separate publisher-signature verification operation was identified in the traced download-and-load sequence.

**Finding:** The APK implements remotely directed executable-code acquisition and dynamic execution inside a privileged Android application.

This finding stands independently of whether a particular remote component was observed or recovered.

### Exact boundary

The specific contents and additional functions of a remotely supplied executable are not established by the original APK alone.

The report therefore makes no claims about instructions present only in unavailable downloaded components.

That limitation does not affect the finding that the APK implements a remotely extensible executable-code mechanism.

## HTTPS certificate-validation weakness

### Implementation

`com.nasa.memory.tool.l`, recovered as `HttpUtils.java`, contains a custom `X509TrustManager`.

Its implementations of the following methods have empty bodies:

`checkClientTrusted(...)`

`checkServerTrusted(...)`

For HTTPS POST connections, the code constructs an `SSLContext`, initializes it using that trust manager, and installs the resulting socket factory on the connection.

### Security consequence

The installed trust manager does not perform certificate-chain validation.

Therefore, the affected HTTPS POST implementation does not establish server trust through normal certificate-chain verification.

This removes a fundamental authentication property from those connections and can expose affected communications to interception or modification where an adversary can influence the network connection.

### Scope of this finding

The downloaded-file GET path was inspected separately.

That implementation does not explicitly install the same custom trust manager in the examined code.

Accordingly, this finding applies to the confirmed HTTPS POST implementation. It is not extended to every HTTP operation within the SDK.

The absence of certificate-chain validation also does not, by itself, establish that hostname verification is disabled.

**Finding:** The APK contains an HTTPS POST implementation that intentionally substitutes a certificate-chain trust manager with empty validation methods.

## Device identification and persistent fingerprint construction

### Implementation

The APK embeds `DeviceIdUtil.java`, recovered as:

`com.nasa.memory.tool.j`

Its fingerprint construction concatenates:

`Build.BRAND + Build.MODEL + p.b(context) + s.a(context) + "SDKO"`

The resulting value is passed through an MD5 function.

The SDK then checks for a locally cached device identity and creates that cache when required.

### Data sources

The recovered code attempts to obtain:

- Android device brand.
- Android device model.
- Network interface hardware address.
- Android ID through `Settings.System.getString(...)` using the key `android_id`.
- A static SDK-origin marker, `SDKO`.

These operations support the construction of a persistent identifier incorporating device-specific information.

The exact value returned by an Android settings lookup is device-dependent; the disclosure concerns the implemented collection operation.

### MAC address acquisition

`MacUtil.java`, recovered as `com.nasa.memory.tool.p`, includes implementations that access:

- `/sys/class/net/wlan0/address`
- `/sys/class/net/eth0/address`
- `NetworkInterface.getHardwareAddress()`
- `WifiManager` information through reflection or helper methods
- The `wifi.interface` system property

The SDK includes filtering and fallback logic for unavailable or placeholder MAC values.

Two distinctions are important:

The fingerprint and report code directly examined use `p.b(context)`, which selects a fallback MAC value.

A separate `p.a(context)` method can assemble multiple MAC values separated by `|`. Its existence does not prove that this multi-value representation is used by every reporting path.

`MacUtil.java` also contains a Wi-Fi scan/BSSID lookup method. The presence of that method establishes the capability, but the examined `ReportBean` construction does not establish that the resulting BSSID is transmitted.

### Security consequence

The implementation can establish persistent device identification and associate records with a device-specific identity.

This is especially relevant because the same SDK implements remote network reporting.

**Finding:** The factory APK includes persistent device-fingerprinting logic based on Android device properties and network identifiers.

## Device-information reporting and remote submission

### Implementation

`com.nasa.memory.tool.i`, recovered as `DataReporter.java`, constructs `ReportBean` objects.

The complete recovered `ReportBean` field set is:

| Field | Implemented purpose |
|---|---|
| `uploadKey` | Report classification |
| `uploadValue` | Report value |
| `ext1` | Additional metadata |
| `ext2` | Additional metadata |
| `ext3` | Additional metadata |
| `deviceId` | Generated or cached device identity |
| `channel` | SDK channel identifier |
| `terminalVersion` | SDK version |
| `androidVersion` | Android API level |
| `androidModel` | Device model |
| `androidBrand` | Device brand |
| `macAddress` | Network hardware address value |
| `androidId` | Android settings identifier |
| `terminalTime` | Report timestamp |

The report object is serialized and submitted through the SDK's network transport.

### Reporting destination

The direct reporting calls examined reference:

`https://dcsdkos.dc16888888.com/reportcompbin`

The address was recovered by decoding the APK's original obfuscated constant, not by observing network activity.

### HTTP implementation

The network transport explicitly configures:

`POST`

`Content-Type: application/json`

It also configures request headers including:

`channel`

`version`

The implementation writes the prepared request body to the connection's output stream and reads the response.

### Asynchronous reporting

`BuryingCache.java`, recovered as `com.nasa.memory.tool.f`, creates a `HandlerThread` named:

`burying_loop_s`

The queue uses a delayed handler message with a delay of:

`5000` milliseconds.

This establishes an asynchronous, batched reporting implementation.

The inspected queue is memory-based. The presence of that queue alone does not establish durable persistence of unsent reports across device restarts.

### Rate limiting

`DataReporter.java` includes timestamp-based deduplication using a 900,000-millisecond interval.

A separate counter in `CoreHelper.java` limits repeated component-download attempts based on locally stored values.

These are distinct mechanisms and must not be combined into a generalized assertion that every report is limited to ten transmission attempts.

### Security consequence

The application implements the assembly, serialization, queuing, and outbound submission of device-associated data records.

This is an affirmative capability of the installed APK.

**Finding:** The APK includes a configured remote device-information reporting subsystem using persistent identifiers and device metadata.

## Encoded infrastructure and configuration

### Implementation

`com.nasa.memory.tool.g`, recovered from `Constants.java`, contains byte arrays that are decoded through the `StringFogImpl.java` implementation.

The decoder uses repeating-key XOR.

The encoded values were independently reconstructed from the original byte arrays and their embedded keys.

### Recovered endpoint constants

| Constant | Decoded value |
|---|---|
| `g.a` | `http://dcsdk.100ulife.com/sdkbin` |
| `g.b` | `https://dcsdk.100ulife.com/sdkbin` |
| `g.c` | `http://dcsdk.100ulife.com/reportcompbin` |
| `g.d` | `https://dcsdk.100ulife.com/reportcompbin` |
| `g.e` | `http://dcsdkos.dc16888888.com/sdkbin` |
| `g.f` | `https://dcsdkos.dc16888888.com/sdkbin` |
| `g.g` | `http://dcsdkos.dc16888888.com/reportcompbin` |
| `g.h` | `https://dcsdkos.dc16888888.com/reportcompbin` |

The bootstrap code examined references `g.f`.

The reporting code examined references `g.h`.

The other entries are confirmed embedded endpoint constants. Their presence must not be equated with proof that each is used by an executable call path.

### Additional recovered constants

| Value | Purpose |
|---|---|
| `dalvik.system.DexClassLoader` | Executable class loader |
| `loadClass` | Class-loading operation |
| `com.sun.galaxy.lib.OceanInit` | Target executable class |
| `init` | Initialization entry point |
| `showAdvert` | Exposed SDK method |
| `kill` | Exposed SDK method |
| `getClassLoader` | Reflection operation |
| `letu` | Executable component identifier |
| `.jar` | Executable filename suffix |
| `/com/ocean/zoe/letu.jet` | Optional embedded resource |
| `AES` | Cryptographic transformation identifier |
| `KEY_SHELL_BURY` | Embedded reporting-related constant |

### Security consequence

Infrastructure addresses, executable-loading details, and SDK configuration are intentionally stored in encoded form rather than directly readable string constants.

This complicates ordinary inspection but does not prevent recovery.

**Finding:** The APK implements systematic static-string obfuscation over security-relevant executable-loading and communication parameters.

## Transport encryption and embedded cryptographic key

### Implementation

`com.nasa.memory.tool.a`, recovered as `AESUtil.java`, initializes encryption and decryption operations using:

`Cipher.getInstance("AES")`

It also contains a statically embedded key string:

`DE252F9AC7624D723212E7E70972134D`

The code passes the string's bytes into a `SecretKeySpec`.

These are the string bytes, not evidence that the string is first parsed as hexadecimal key material.

### Transport processing

The SDK includes GZIP compression and AES processing.

The reporting submission path compresses its prepared data before applying its encryption routine.

The bootstrap request and response handling also use the AES implementation.

### Security consequence

The original APK contains the cryptographic material and implementation needed to reconstruct its transport-data transformation.

This is a confidentiality design weakness if the embedded material is intended to remain secret from parties possessing the application.

The transformation also makes captured application data less immediately readable without constituting proof of secure end-to-end data protection.

**Finding:** The APK embeds its transport encryption key material and includes reversible processing routines for its application-layer communications.

## Local storage and access permissions

### Hidden application storage

`SDKTools.java` creates or accesses:

`<application files directory>/.honor`

The SDK uses this directory in its storage and executable-component preparation operations.

The leading period is a filesystem naming convention. Its presence does not provide an access-control boundary.

### Filesystem permission changes

The same class contains:

`Runtime.getRuntime().exec("chmod 777 " + str)`

Its `.honor` directory function invokes this permission-changing helper.

The intended resulting mode `0777` permits read, write, and execute access to owner, group, and other users at the Unix discretionary-permission layer.

Actual access may also depend on parent-directory traversal rights, SELinux policy and other platform controls.

### File transformations

The SDK implements a repeating-key XOR operation on byte arrays.

The implementation uses this operation during certain asset and local-file preparation paths.

The code does not establish that every stored file is encrypted through the same mechanism.

### Security consequence

The application creates local storage and explicitly attempts to make that directory broadly accessible through Unix permissions.

That is an unnecessary expansion of discretionary filesystem access for a component that also handles device identifiers and executable files.

**Finding:** The APK includes explicit world-writable application-directory permission handling and encoded local-file preparation operations.

## Exposed application components and SDK initialization

### Manifest configuration

The manifest declares:

| Component | Exported | Relevant configuration |
|---|---|---|
| `MainActivity` | `true` | Activity entry point |
| `BootReceiver` | `true` | `BOOT_COMPLETED`, priority `1000` |
| `UploadingService` | `true` | Enabled, no component-specific permission requirement |
| `InitializationProvider` | `false` | AndroidX initialization provider |

### Exported service

`UploadingService` is explicitly exported.

It contains:

`onCreate() → CookInit.init(this, CHANNEL_NUMBER)`

Consequently, the exported component presents an SDK-initialization entry point to callers eligible to start that service under Android's component and background-execution rules.

Its manifest declaration does not impose a component-specific caller permission.

### Boot initialization design

`BootReceiver.onReceive()` checks for:

`android.intent.action.BOOT_COMPLETED`

It then starts `UploadingService`.

This establishes the intended boot-triggered initialization sequence.

The manifest also declares `android.permission.RECEIVE_BOOT_COMPLETED` on the receiver as a sender permission requirement, while the decoded `<uses-permission>` entries do not independently request that permission.

This distinction is preserved. The APK implements the boot-receiver path, but the current static manifest analysis alone is not used to assert that the broadcast must be delivered in every configuration.

### Public SDK operations

`CookInit.java` exposes:

- `init(Context, String)`
- `init(Context, String, ITrackCallback)`
- `showAdvert(Context, Object)`
- `kill()`

`ITrackCallback` provides `step`, `success`, and `fail` methods.

The advertising and termination calls delegate into the dynamically obtained SDK implementation.

The existence of the interfaces is established. The exact implementation of those functions within an unavailable loaded component is not attributed to the original APK.

### User interface

`MainActivity.java` contains a minimal activity that calls `setContentView()` with `activity_main`.

The principal device-identification, network, and executable-loading functionality resides in the embedded SDK rather than the activity's implementation.

**Finding:** The APK exposes service-based SDK initialization and includes a separate boot-triggered initialization design.

## Retry, update and version management

The executable-loading system includes additional supporting mechanisms:

- Persistent SDK version tracking.
- Comparison of remote and locally stored version numbers.
- Retry scheduling through Android handlers.
- Download failure handling.
- File-existence checks.
- MD5 comparison following download.
- Local-file deletion or replacement during updates.
- Retry counters limiting repeated retrieval operations.

`RequestRetryUtil.java` contains a delayed retry handler with a 60,000-millisecond interval and a counter boundary of 30.

These operations demonstrate that executable-component acquisition is implemented as a managed subsystem rather than a single isolated class-loading instruction.

## Requested Android permissions and build configuration

The manifest declares the following permissions:

| Permission | Implementation significance |
|---|---|
| `INTERNET` | Network requests |
| `ACCESS_NETWORK_STATE` | Network state inspection |
| `ACCESS_WIFI_STATE` | Wi-Fi state inspection |
| `READ_PHONE_STATE` | Declared telephone-state access request |
| `WRITE_EXTERNAL_STORAGE` | Declared external-storage write access |
| `READ_EXTERNAL_STORAGE` | Declared external-storage read access |

The manifest's permission declarations do not themselves prove that every associated API is used.

In particular, the source paths inspected for this disclosure do not substantiate a claim that the SDK directly retrieves IMEI, IMSI, SMS content, call logs, or contacts.

Additional application settings:

| Setting | Value |
|---|---|
| `debuggable` | `true` |
| `allowBackup` | `true` |
| `extractNativeLibs` | `false` |
| `sharedUserId` | `android.uid.system` |

`allowBackup="true"` permits backup functionality subject to the Android version, available backup mechanisms, backup rules and system configuration.

The actual device's backup-access conditions are not established solely by this declaration.

## Google malware classification evidence

The researcher reports that Google directly classified or blocked this APK as malware.

The earlier June 9, 2026 research report records Google Drive's malware-scanner blocking of the APK.

The original Google notification, scanner verdict identifier, or other primary classification record was not independently examined in this assessment.

Accordingly, the classification is preserved as reported historical evidence. It is not used as a substitute for the APK's independently demonstrated functionality.

The technical findings above remain supported by the APK regardless of the external classification.

## Combined security exposure

The application combines several independently significant properties:

**Privileged identity:** The package declares `android.uid.system`, with UID 1000 execution previously established on the original research specimen.

**Reproducible signing credential:** The APK uses Google's publicly available AOSP platform signing key pair.

**Debugging enabled:** The manifest explicitly sets `debuggable="true"`.

**Remotely extensible executable implementation:** The SDK can obtain server-specified executable components and load them using `DexClassLoader`.

**Remote reporting:** The SDK constructs device-associated records and implements their submission to a configured remote endpoint.

**Weak certificate validation:** The HTTPS POST implementation installs a trust manager that does not validate certificate chains.

**Broad local storage permissions:** The SDK executes `chmod 777` against its application storage directory.

**Obfuscated configuration:** Remote endpoint URLs and executable-loading details are encoded in the original APK.

These properties establish a substantial attack surface and a mechanism for remotely extending behavior in a privileged application.

They do not establish the identity, intention, or historical conduct of any individual or organization.

The security consequences arise from the implementation and its trust boundaries, irrespective of the developer's intent.

## Historical report discrepancies and revised findings

The June 9, 2026 report contained conclusions that are now more precisely supported or bounded by the factory APK inspection.

| Historical assertion | Current verified disposition |
|---|---|
| No server endpoints can be statically recovered | Superseded: all eight encoded endpoint constants were decoded |
| All system permissions automatically follow from UID 1000 | Not retained as a blanket claim; privileges depend on applicable Android enforcement |
| Successful telemetry transmission occurs on every boot | Replaced with the exact boot-initiation, reporting, and network-submission implementation |
| The APK contains a remote executable loader | Confirmed with version, URL, MD5, download, class loading and reflection code |
| Google classification conclusively proves every claimed behavior | External classification recorded separately; behavior established from APK code |
| All MAC addresses are necessarily transmitted | Narrowed to the exact MAC fallback and reporting functions |
| Wi-Fi BSSID is necessarily included in reports | BSSID helper is present; direct use in the examined report construction is not established |
| Every stored item is XOR-encrypted | Narrowed to the specific file-processing implementations |
| Data upload is capped at ten attempts | Distinguished from the separate SDK download-retry counter |
| The downloaded payload's complete functionality is known | Not asserted; the original APK establishes the loader and invocation contract |
| All network traffic disables certificate verification | Narrowed to the confirmed HTTPS POST implementation |

These adjustments preserve the underlying observations while ensuring that the final claims match the directly recovered code.

## Evidence reference index

The following files within the decompiled APK support the material findings:

| Evidence file | Principal finding |
|---|---|
| `AndroidManifest.xml` | System UID, debuggability, declared permissions and exposed components |
| `com/wiite/devicemsg/BootReceiver.java` | Boot-receiver service start |
| `com/wiite/devicemsg/UploadingService.java` | SDK initialization with `WIITE001001` |
| `com/wiite/devicemsg/MainActivity.java` | Minimal user-facing activity |
| `com/nasa/cook/CookInit.java` | SDK public entry points |
| `com/nasa/cook/ReportBean.java` | Complete report field declarations |
| `com/nasa/cook/ITrackCallback.java` | SDK callbacks |
| `com/nasa/memory/tool/h.java` | Remote metadata, version and download coordination |
| `com/nasa/memory/tool/n.java` | DexClassLoader and reflective execution |
| `com/nasa/memory/tool/l.java` | GET/POST transport, TLS trust manager and downloads |
| `com/nasa/memory/tool/o.java` | MD5 calculation |
| `com/nasa/memory/tool/g.java` | Encoded infrastructure and configuration |
| `com/nasa/memory/tool/v.java` | String decoder interface |
| `com/nasa/memory/tool/w.java` | Repeating-key XOR decoder |
| `com/nasa/memory/tool/i.java` | Device-report construction and submission |
| `com/nasa/memory/tool/j.java` | Device fingerprint construction and cache |
| `com/nasa/memory/tool/p.java` | Network hardware address retrieval |
| `com/nasa/memory/tool/a0.java` | Wi-Fi information and reflection helpers |
| `com/nasa/memory/tool/x.java` | Android ID lookup |
| `com/nasa/memory/tool/s.java` | Local storage, XOR and chmod operations |
| `com/nasa/memory/tool/a.java` | AES operations and embedded key |
| `com/nasa/memory/tool/k.java` | GZIP implementation |
| `com/nasa/memory/tool/f.java` | Asynchronous report queue |
| `com/nasa/memory/tool/r.java` | Request retry management |
| `com/nasa/memory/tool/e.java` | SDK build and version constants |
| `META-INF/CERT.RSA` | Embedded signing certificate |
| `META-INF/CERT.SF` and `META-INF/MANIFEST.MF` | JAR signing metadata |

The original DEX and smali instructions remain authoritative where JADX reports incomplete or incorrect decompilation.

### External reference for the public signing key

Official Android Open Source Project:

`https://android.googlesource.com/platform/build/+/refs/heads/main/target/product/security/platform.x509.pem`

`https://android.googlesource.com/platform/build/+/refs/heads/main/target/product/security/platform.pk8`

Android's signing documentation:

`https://source.android.com/docs/core/ota/sign_builds`

These sources establish that the key pair is publicly distributed. The factory APK certificate's exact fingerprint match establishes its use by WearDevicemsg.

## Explicit evidentiary limits

This disclosure establishes the capabilities contained in the distributed APK.

It does not claim:

- That an identified person deliberately introduced malicious functionality.
- That every embedded endpoint was contacted.
- That Google owns or operates the configured endpoint domains.
- That a particular externally hosted executable was retrieved or executed.
- That the downloaded implementation contains instructions not available in the original APK.
- That all Android security controls are bypassed by UID 1000.
- That debugging is remotely available without device authorization.
- That any arbitrary APK can be installed without normal package-manager restrictions.
- That the identified TLS defect applies to network operations that do not use the affected SSL implementation.
- That the application reads contacts, SMS messages, IMEI or IMSI solely because it requests `READ_PHONE_STATE`.
- That the application invokes unrelated firmware components or kernel drivers.

These are not requirements for substantiating the disclosed static implementations.

## Final technical conclusion

`WearDevicemsg.apk` is a factory-installed Android application containing an embedded device-identification, remote-reporting and remotely extensible executable-code subsystem.

The SDK's implementation allows a remote metadata service to identify an executable component, supply its location and expected MD5 digest, and direct the application to acquire and load that component through `DexClassLoader`.

The installed application additionally uses the publicly distributed AOSP platform signing identity, declares Android system shared UID, enables debugging, and exposes SDK initialization through an exported service.

Its reporting transport includes a certificate-chain validation bypass, while its local storage implementation explicitly changes directory permissions to `0777`.

**The combined result is a privileged, remotely extensible application with reproducible signing credentials, device-information reporting capabilities, and independent security-control weaknesses.**

These findings are substantiated by functionality present in the original factory APK.

No conclusion about developer intent or historical exploitation is necessary to establish the existence and security consequences of that implementation.

---

**Evidence status:** The principal technical findings are suitable for a static-code-based disclosure accompanied by the original APK and its decompiled DEX/smali evidence. Claims concerning unavailable downloaded executable contents or independently unexamined third-party scanner records remain explicitly outside the verified code evidence.
