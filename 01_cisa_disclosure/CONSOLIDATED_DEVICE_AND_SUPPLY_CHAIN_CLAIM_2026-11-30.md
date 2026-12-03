# CISA CASE#550402 — Consolidated Device and Upstream Firmware Supply-Chain Security Claim Report

**Product:** LOKMAT APPLLP 5 MAX (C17S)  
**Subject:** Systemic device security failures, privileged remote operational capabilities, upstream firmware distribution and regulatory accountability  
**Date:** November 30, 2026  
**Status:** Final submission: by Beright1976 (albert pittman)

***This is meant to be a Final complete consolidated report of my claims. I have also added new network and device side captures. I have also compiled and published new full device foresic grade machine searchable and human readable hardware and software database. including a security firmware SBOM. all in the new repo cited below.

***All claims and evidence can be verified live against whole device foresic databases compiled from Lokmat 5 Max Factory binary images and live runtime:
https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase,
Pittman, A. (Beright1976). (2026). LOKMAT APPLLP 5 MAX (C17S / MT6762 / MT6765) — Android 10 Full-Stack Forensic Digital Twin (Tag v1.0.0-cisa-baseline, commit cc54ea6b3ccf122f98ce89a99cbaaacc0119436d). GitHub. https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline

## Statement of claim

I am reporting a combination of fundamental security failures and privileged operational mechanisms identified in the commercially distributed LOKMAT APPLLP 5 MAX. The investigation encompasses the hardware security configuration, boot chain, Android operating system, custom framework, privileged applications, firmware update infrastructure, modem and peripheral control, and external network communications.

The C17S is a full Android computing platform with cellular, Wi-Fi and Bluetooth connectivity. It is not merely a peripheral smartwatch. It contains an application processor, an independent embedded execution domain, a cellular modem, persistent storage and the software infrastructure necessary to communicate with external services and execute privileged code.

My findings establish that this product was distributed with compromised foundational trust boundaries, publicly reproducible privileged signing identities, factory code that requests weakened mandatory access control, manufacturer-specific privilege and policy exceptions, remotely extensible executable functionality and externally controlled framework behavior.

The significance of these findings is not confined to the LOKMAT retail brand. The product contains extensive evidence of a shared upstream board support package (BSP) and firmware development lineage. The supplier relationships documented during this investigation, the retained implementations for alternative hardware and product configurations, and the additional model and firmware identifiers returned by an active remote configuration service collectively establish substantial grounds for an upstream supply-chain investigation.

My claim is that the security of the upstream firmware architecture and its distribution must be investigated as a whole. The examined product establishes the presence of these mechanisms in commercially distributed firmware. The supplier's wider product portfolio, historical firmware releases, downstream distribution and operational control relationships determine the extent to which the same security failures may affect other products.

## Product and firmware identity

The confirmed product is the LOKMAT APPLLP 5 MAX, based on the C17S board platform, identified in the firmware as WP_C17S_PIX_TFT_D4. The device runs Android 10, API level 29, with a Linux 4.9.190-series kernel and a MediaTek ALPS Android 10 BSP. Its application processor is the MediaTek MT6762V/WB, with MT6765 platform definitions used by the firmware. The firmware identifies the OEM platform as wiiteer6762_10.0 and carries Wiite-specific board, build and software integration identifiers.

The retail firmware identifies its brand and manufacturer as SPRD, despite the device's MediaTek hardware. This is part of the wider body of retained platform and product identities discussed below.

The investigation distinguishes original factory firmware acquired before normal Android operation from subsequent live observations in the research environment. The original factory software establishes what was distributed; live observations establish actual operational behavior in the corresponding examined state. Findings from an owner-modified boot environment are not represented as untouched factory observations.

## Hardware security provisioning

The examined factory device lacks provisioning of the documented MediaTek hardware security controls required to establish an authenticated foundational boot and download trust boundary.

Repeated Boot ROM acquisitions established that Secure Boot Check, Serial Link Authentication, Download Agent Authentication and the documented memory-read and memory-write authentication controls were disabled. The additional security flags returned by the target configuration were likewise clear. Independent examination of the corresponding eFuse configuration confirmed that the secure-boot enable field and the documented public-key hash were unprovisioned.

These findings are not conclusions derived solely from an unlocked Android bootloader or a modified operating system. They describe the original silicon security configuration established before normal Android operation. The low-level acquisition surface was demonstrated against the device itself.

The absence of these controls undermines the hardware foundation on which subsequent firmware authentication depends. A software verification mechanism operating later in the boot sequence is not equivalent to a hardware-enforced root of trust. Physical access to the low-level boot and download interfaces presents a separate security exposure from remote Android application execution.

The responsibility for provisioning these controls, and the extent to which the same provisioning configuration was used in other production devices, are matters for investigation of the upstream design, manufacturing and production process.

## Boot-chain verification and persistent trust

The device does contain an Android Verified Boot implementation. Examination of the factory firmware established signed verification metadata, valid embedded-key signatures, matching boot and recovery image hashes, consistent chained verification keys and matching stored hashtree roots for the logical operating-system partitions.

Reverse engineering of the Little Kernel bootloader identified authentication-required behavior and a verification failure path in the normal boot and recovery sequence. The previously documented bootloader analysis also identified rollback-index callbacks that return zero when reading and report success without persisting a new rollback value. This behavior undermines the purpose of persistent rollback protection at that implementation boundary.

The existence of correctly structured and signed verification metadata does not negate the absence of the documented hardware root-of-trust provisioning. Nor does signature verification against an embedded public key independently establish that every earlier stage of the boot chain was authenticated.

The hardware provisioning, bootloader implementation, operating-system verification and signing architecture must therefore be assessed together while retaining their separate security properties. The publicly available Android platform and OTA signing credentials identified in this investigation are not asserted to be the private signing keys for Android Verified Boot.

The investigation also identified an unconventional storage and encryption configuration. The partition designated as the Android metadata partition is not the partition used for the active metadata mount; that function is assigned to a partition identified as modem-related storage. The investigated Android key-management path uses a software implementation rather than establishing hardware-backed key protection for that path. Recovery research demonstrated automatic access to encrypted storage in the examined configuration.

These findings are relevant to the actual security properties of the device, rather than the security properties ordinarily associated with the Android version or the presence of familiar partition names.

## Publicly available platform and OTA signing credentials

The factory firmware uses publicly distributed Android Open Source Project test signing keys for its production software trust architecture.

Of 127 factory APKs examined, 93 carried the AOSP platform signing identity and 109 were signed using publicly available AOSP test-key identities. All 51 packages declaring the Android system shared UID carried the AOSP platform certificate. All 101 extracted certificate blocks associated with those packages matched the public AOSP platform certificate.

The affected system shared-UID population includes the Android framework, settings and telephony-related components, and numerous Wiite-integrated applications and services. Other platform-signed packages include SystemUI, the package installer and AdupsFota.

The private key corresponding to the platform certificate is publicly available. Its relationship to the device's trusted signing identity was independently established cryptographically. The system OTA certificate store likewise contains the publicly reproducible AOSP test-key identity, with the corresponding published private key independently confirmed.

This is a failure of production credential exclusivity. The cryptographic identity accepted by the platform is not exclusive to the manufacturer or any authorized software publisher. A signature made with publicly available signing material cannot, by itself, distinguish authorized manufacturer software from software signed by another party using that same identity.

The exposure includes the potential admission of software under trusted signing identities, compatible replacement of existing platform-signed packages, eligibility for signature-protected permissions and participation in the Android system shared UID where the applicable installation and admission conditions are satisfied. The public OTA signing identity similarly undermines the exclusivity of the system's package-verification trust anchor. These are separate trust failures, not a claim that possessing a public test key alone provides a remote installation channel or bypasses every other boot and update check.

The signing investigation also identified six factory APK signature-verification anomalies involving a claimed verification scheme without the corresponding signature recognized by the verifier. Five of the associated package identities were present in a subsequent installed-package inventory, including four installed from the data partition. Package presence is not equivalent to verification of the original factory APK bytes.

The scope of public signing-key reuse across other firmware releases and products supplied through the same upstream development process is of particular concern.

## Custom Android framework and privileged application architecture

The factory Android framework contains manufacturer-specific changes that provide special treatment to selected application identities.

The framework's special-application classification accepts numerous package names and recognizes the Wiite package namespace by name. In the examined classification branch, this decision is not conditioned on verification of a manufacturer-exclusive signing identity. The classification is consumed by other parts of the software, including application cleanup, display behavior and background execution policy.

Wiite's cleanup implementation exempts selected applications from particular task-removal and force-stop operations. AdupsFota is explicitly included in that preferential treatment. The modified Android broadcast implementation contains exceptions for qualifying package identities and Wiite-specific broadcast actions. These exceptions affect the operation of Android's normal background execution restrictions.

The custom package-management implementation contains a registry-driven permission-grant mechanism capable of granting qualifying requested runtime and development permissions without a user-consent interaction in the examined path. An associated installation-policy helper can allow package-installation requests through Android's AppOps mechanism. This is distinct from an unconditional grant of the signature-level package installation permission.

A substantial population of Wiite components shares Android's system UID. The factory framework implements the shared-user permission state and special component-access treatment associated with that identity. Live observations confirmed that WearDevicemsg, Stopwatch, WearCommon and the device communication daemon were installed under UID 1000. The communication daemon and WearDevicemsg were observed executing in the system application domain.

The architecture also connects manufacturer-specific power-button events to privileged application service behavior through the modified framework and WearCommon integration.

These mechanisms establish a manufacturer-controlled privilege and policy architecture extending beyond the ordinary permissions of an independently installed consumer application. The significance is amplified by the publicly reproducible platform signing identity and the weakened SELinux enforcement configuration. System UID is not identical to root, and the demonstrated exceptions do not constitute a universal exemption from every Android access-control mechanism.

## SELinux enforcement modification

The factory Android initialization executable contains a modification that checks the current SELinux enforcement state and explicitly requests global permissive mode when enforcement is active.

The compiled factory policy contains no individually permissive types. That does not contradict the initialization modification: a global permissive request affects enforcement independently of individual permissive domain declarations.

Live research captures established that the operating system was operating in global permissive mode. The captured live policy was consistent across separate research-state acquisitions and differed from the extracted factory precompiled policy. The observed live enforcement state is distinguished from the independently established factory initialization code; the finding does not depend on attributing every later policy difference to the factory executable.

Global permissive operation removes enforcement of SELinux policy denials while retaining the policy and its associated audit behavior. It therefore materially weakens the isolation expected between Android applications, privileged services, native components and device interfaces. Other access-control mechanisms may still apply.

The presence of the factory initialization modification is especially consequential when considered alongside the custom privilege architecture and the system-UID applications capable of extending their functionality through externally supplied code.

## WearDevicemsg: privileged executable loading and device reporting

WearDevicemsg, identified as com.wiite.devicemsg, is a factory-preinstalled, platform-signed application declaring the Android system shared UID. It is debuggable and backup-enabled and exposes an UploadingService without a component-specific permission requirement.

The application integrates a reporting and executable-loading SDK under the com.nasa.cook and com.nasa.memory namespaces. Its service initialization invokes the SDK. The implementation includes boot-related service startup behavior, persistent device identification, background reporting and an externally directed component retrieval mechanism.

The executable-loading path is established by the implemented code, not merely by the presence of a class-loading library. Remote bootstrap information supplies a component version, download location and expected digest. The SDK can retrieve an executable Java component, prepare it for loading, load it through Android's dynamic class-loading facilities and invoke its entry point.

The examined sequence does not establish an independent publisher-signature verification requirement for the retrieved executable. A digest supplied by the same remote metadata source is not an independent authorization credential. Additionally, the examined HTTPS reporting path uses a certificate trust manager that does not perform certificate-chain validation. This weakness is specific to the examined connection implementation and is not generalized to every networking operation in the application.

The reporting implementation constructs device identifiers and records containing device and Android identifiers, MAC-address information, model, brand, software and terminal information, timestamps and additional report fields. It implements queued and retried transmission, encoded endpoint configuration, encryption and compression, and local reporting state. The local component and reporting infrastructure also contains permissive discretionary file-mode handling.

The service was observed running in the system application domain under UID 1000. Subsequent network captures established repeated DNS activity and TLS connection attempts to dcsdkos.dc16888888.com, the same SDK infrastructure identified in the factory code. The running service, implemented network paths and observed external endpoint activity establish that the mechanism is operationally relevant, rather than merely an unused library in the shipped firmware.

The claim is the presence of a privileged, remotely extensible executable environment combined with reporting capabilities and defective trust validation. The executed functionality can potentially be changed by supplying different executable content without requiring the original application to contain that functionality. It is not necessary to identify every possible future payload to establish the resulting security exposure.

The captured encrypted traffic does not identify the exact remotely supplied content or establish execution of a particular additional executable. The finding is not presented as proof that every data category accessible to the host application was collected or transmitted.

## Stopwatch: privileged identity and extensive implemented capabilities

The factory Stopwatch application, com.wiite.wiite_stopwatch, is a platform-signed, system shared-UID application that is debuggable and backup-enabled. Its declared purpose is ordinary stopwatch and timer functionality, which is genuinely implemented.

The application also contains an exported service without a declared component-specific permission, a separate internal messaging implementation, a broad filesystem-root FileProvider configuration and a substantial utility library extending far beyond stopwatch functionality.

The implemented utilities include shell execution, root and network checks, device identification, subscriber-related access, network and Wi-Fi operations, package enumeration and installation-related requests, cryptography, clipboard access, display and system settings, activity-view capture, audio controls and flashlight control.

The factory framework's debugging configuration does not exclude the application from the examined debugging flag behavior because it uses the system shared UID. Its provider implements file reading and modification operations subject to applicable URI grants and operating-system access restrictions. The application also receives preferential treatment through the manufacturer-specific framework and cleanup mechanisms.

The security concern is the combination of the application's trusted identity, broad implemented capabilities, debugging and backup configuration, component interfaces and custom system-policy treatment. These characteristics are disproportionate to its declared consumer function and must be considered in the context of the entire privileged software architecture.

The exported service is not established as a remote shell-command dispatcher. The separate messaging service is not exported, and the shell-execution utilities are not established as reachable from the Stopwatch application entry points through the examined direct call paths. Likewise, the utility inventory is not a claim that every implemented capability is routinely exercised. No independent Stopwatch command-and-control or identifier-upload channel is asserted.

## AdupsFota: privileged firmware management and confirmed external communications

The factory firmware includes AdupsFota, com.adups.fota, as a platform-signed privileged application. It implements firmware update scheduling and detection, device reporting, remote messaging, notification, cache-management, update and analysis functions. Its infrastructure includes the Adups firmware and reporting service domains and Firebase messaging integration.

The application does not declare the Android system shared UID. Live acquisition confirmed its distinct application UID and privileged platform application domain. Its explicit protection from the examined manufacturer cleanup operations remains a separate part of the framework finding.

The November 24–26 network and runtime investigation established actual communication between AdupsFota and fota5p.adups.com. The application process was correlated directly with its network socket and the corresponding traffic in separate device-side and network-side captures. Application logs establish activity from the same process immediately before and after the connection. The captured session contains bidirectional encrypted application data.

Subsequent live software examination also confirmed that the application's Firebase messaging service was bound in its running process.

These findings establish that AdupsFota's external communication and messaging infrastructure is not merely an inactive factory implementation. The application participates in actual bidirectional network communications and possesses implemented firmware-management and remote-message processing functionality.

The security consequences of update infrastructure are broader than the behavior of the original application inventory. Software distribution and firmware update mechanisms can change the code and configuration delivered to a device within the authority granted by their implementation. The identity and authorization of the controlling service, the actual update-distribution history and the extent of that infrastructure's authority across the supplier's product population are consequently central investigation matters.

The encrypted communications do not, by themselves, establish a particular remote instruction or a completed unauthorized firmware replacement. The significance is the demonstrated active communication channel combined with the implemented update and control functionality and the device's compromised trust architecture.

## Remote framework configuration and conditional system reboot

The factory Android system framework contains a modified network-time service that also retrieves remote device configuration from www.weitetech.cn. The configuration endpoint is assembled from fragmented constants embedded directly in the Android framework, rather than being implemented solely in a removable third-party application.

The service retrieves the configuration using unencrypted HTTP. Its implementation parses remotely supplied model and firmware build lists, compares them with the running device's identity and dispatches a privileged system reboot when a matching entry is encountered.

The mechanism is implemented within the system framework and invokes Android's power-management reboot functionality. It does not require a conventional user-facing application interaction. The remote response is not authenticated by a cryptographic mechanism in the examined path.

The first normal Android boot and first network connection of the factory specimen on November 19, 2026 produced actual communication with this service. Two captured HTTP transactions returned the same configuration content. The original network payloads were independently verified as byte-identical to one another and to the corresponding submitted response content.

The returned configuration contained two additional model identifiers and eight additional firmware build identifiers that did not identify the examined C17S product. These identifiers were active elements of the remote configuration consumed by the implemented targeting mechanism.

This is direct network evidence that the configuration infrastructure maintains targeting information beyond the examined retail product. It is separate from historical identifiers left in compiled firmware. It establishes a live relationship between the examined framework's remote configuration implementation and a server response containing other model and firmware identities.

Renewed communication with the same configuration service was observed during the subsequent November 24–26 network capture.

The security finding is an externally controlled mechanism capable of causing a privileged system reboot based on remotely supplied targeting criteria, delivered over an unauthenticated transport. Repeated activation across successive boots or applicable service executions could result in sustained loss of device availability. The initial observed responses did not select the examined C17S for reboot; the finding does not depend on claiming that a remote-induced reboot occurred.

The other model and firmware identifiers are not treated as proof that every associated product has already been independently examined. They are affirmative grounds for investigating the distribution of the targeting implementation and the population for which the configuration infrastructure maintains entries.

## Remote device identity and application-specific identity modification

The same modified framework service implements remotely directed modification of a persistent GMS fingerprint property and a persistent application-specific identity configuration property.

The Android process-creation framework contains a corresponding Alipay-specific branch that reads the configured identity information and modifies the brand and model presented within the targeted application process. This constitutes deliberate application-specific identity substitution within the manufacturer-modified framework.

The investigated device also carried a persistent GMS fingerprint presenting a Xiaomi/olive identity, separate from its actual LOKMAT product and MediaTek board identity. That configured identity was directly observed in live software and build-property records.

The remote configuration returned during the initial November 19 exchanges contained fingerprint and payment-identity examples in comments, rather than as active instructions. Those responses are therefore not asserted to have caused the observed fingerprint value. The identity-substitution implementation and the actual configured foreign identity are independently established findings.

The security issue is that the platform contains manufacturer-specific mechanisms for changing how a device identifies itself to external software and for presenting selected applications with altered device identity information. These behaviors are controlled through the modified Android framework, including an externally supplied configuration path.

The purpose, distribution and authorized use of these identity mechanisms warrant investigation, particularly where device identity informs service admission, integrity decisions, payment application behavior or other trust determinations.

## Carrier-specific remote SIM-lock and modem-control infrastructure

The factory firmware of the carrier-unassigned LOKMAT device contains a substantial Verizon Remote SIM Lock implementation integrated with MediaTek's proprietary extended-radio interface and subsidy-lock infrastructure.

The implementation includes Verizon-named Java service and management components, native adapters, permission and feature declarations, and interfaces for remote SIM-lock operations. Reverse engineering established a seven-operation Java interface, native subsidy-lock property checks, a modem-directed blob-write path and corresponding MediaTek extended-radio interface operations.

The operator-specific RIL implementation also contains functionality and command formats associated with multiple carrier configurations, including Verizon, AT&T, KDDI and T-Mobile. The different carrier references represent different implementation surfaces and are not asserted to constitute a single universal carrier-control service.

The investigation identified executable logging paths capable of formatting modem-returned values designated sharedKey and lockData into debug output. It also identified policy definitions permitting relevant radio and application domains to modify specified subsidy-lock or connectivity properties.

The subsequent runtime examination confirmed that the operator RIL library was mapped into the active MediaTek radio-interface process. This establishes operational integration of that library, rather than merely its presence as an unused file. The device nevertheless reported an unknown carrier and a captured SIM-lock policy value of zero.

The finding concerns the distribution of carrier-specific control infrastructure in a retail product that is not identified as a carrier-subsidized device, its integration into the proprietary MediaTek modem interface and its presence in the running radio process. This warrants investigation of the source, authorization and distribution of the implementation.

It is not an assertion that Verizon, another named carrier or its infrastructure was compromised, or that an unauthorized SIM-lock modification was observed.

## Independent embedded execution domain and hardware control

The C17S contains a PixArt PAR2802 coprocessor implementation supporting functions separate from the main MediaTek Android application processor, including embedded Bluetooth Low Energy and peripheral control.

The corrected coprocessor identification is supported by the factory embedded firmware, its processor vector structure, PixArt-specific build configuration and the corresponding live driver binding. The alternate coprocessor driver configuration is disabled, while the PixArt implementation is enabled.

The software retains extensive Nordic nRF-oriented naming and protocol identifiers despite this PixArt implementation. This includes firmware register nomenclature, communication log terminology and Android-side control interfaces. The retained naming provides direct evidence of code and interface reuse across alternative embedded hardware configurations; it does not establish the presence of a separate Nordic processor on the examined device.

The Android integration includes a dedicated coprocessor bus interface, serial communications, reset and firmware-upgrade control. The Wiite device daemon runs a communication process under Android's system UID. Live observations confirm that this process holds the serial interface used for the embedded control domain.

The serial device is exposed with world-readable and world-writable discretionary permissions. The separate coprocessor control character device is restricted to root in the captured state. These interfaces have different access properties and must not be conflated.

The investigation also identified a heart-rate device-tree declaration that was instantiated but unbound to a driver, alongside the actual bound Wiite coprocessor implementation.

Research into the device's low-power sports operating mode established that Android system services and the manufacturer communication infrastructure could remain active while the Android Wi-Fi and Bluetooth interfaces and cellular radio were disabled. The independent embedded Bluetooth domain therefore cannot be assessed solely through the state of Android's standard Bluetooth interface.

The coprocessor is an additional execution and control surface within the product. Its firmware-management and communication interfaces, relationship to privileged Android software and independent operation are relevant to the overall device security assessment. A complete unauthorized external Bluetooth-to-modem control chain is not asserted.

## Extensive BSP remnants and shared firmware lineage

The C17S firmware contains substantial implementation material extending beyond the confirmed hardware and functional configuration of the product. This is not limited to a handful of unused application libraries or obsolete identifiers.

The investigation has documented fifty individual negative-hardware, retained BSP, inactive configuration and hardware-declaration findings. They distinguish physical absence, compiled support, unbound devices, simulated sensors, inactive interfaces, absent partitions and acquisition-state discrepancies.

The principal findings include:

- Retained Spreadtrum/Unisoc branding and build identities in the MediaTek-based firmware, legacy MT6753 initialization triggers and alternative graphics implementations, including Mali references in a platform using PowerVR graphics.
- Nordic-specific embedded implementation nomenclature retained in the PixArt coprocessor architecture, demonstrating reuse of hardware-control software across different embedded processor configurations.
- Alternative board and peripheral implementations, including Goodix touchscreen firmware alongside the actual Hynitron touch implementation, smart audio amplifier configurations, external power regulator references and inactive LED configurations.
- Phone-class and industrial form-factor configuration, including keyboard, button and jogball backlight declarations, printer-related kernel configuration and retained virtual CD-ROM mounting behavior.
- Removable storage, multiple SIM configurations, CDMA and additional modem interfaces, NFC, infrared, HDMI, analog television and other hardware declarations or implementations that do not correspond to the confirmed active C17S configuration.
- Audio routing definitions for earpieces, headphone connections, docks, HDMI and FM-related paths beyond the confirmed physical audio configuration.
- Camera-processing and motion-sensor scaffolding, including phase-detection autofocus and gyroscope-related processing dependencies beyond the confirmed sensor configuration.
- Simulated sensor behavior, including blood-pressure simulation and ambient-light-related behavior. Blood-pressure software support is explicitly enabled in the examined configuration; its presence does not establish a standalone physical pressure sensor.
- References to absent modem, diagnostic and storage partitions, together with the discrepancy between the nominal metadata partition and the partition actually used for Android metadata.
- Carrier-specific modem-control and subsidy-lock infrastructure incorporated into the generic retail firmware.
- Direct DM101 product identity references in the C17S theme and overlay configuration, together with other manufacturer-specific product and hardware variant identifiers.

These findings demonstrate that the firmware incorporates a broad, reusable platform implementation spanning multiple hardware, board and product configurations. Some of the retained components are enabled or operational; others are disabled, unbound or present solely as declarations. Their security relevance and provenance cannot be assessed by treating all of them as inactive code.

The industrial and mobile-terminal characteristics are significant in conjunction with the upstream board-manufacturing relationships identified during the investigation. Individual generic kernel options do not establish a specific industrial product as the source of the firmware. The combined pattern warrants examination of the development lineage across consumer, phone-class and industrial hardware solutions, including which platform components and privileged mechanisms are reused between those product categories.

The evidence establishes a substantial multi-device development footprint within the examined firmware. The precise historical source-tree relationships and distribution of security-sensitive components are matters that the upstream supplier is uniquely positioned to establish.

## Upstream supplier relationships and downstream distribution

The retail brand is not the only organization relevant to the findings.

The investigation identifies Shenzhen Wiite Intelligent Technology Co., Ltd. as the upstream board and firmware solution provider requiring investigation. Public technical statements identify Shenzhen Topwise Communication Co., Ltd. as a contracted board manufacturer and Wiite as the designer of the C17S PIX solution. LOKMAT is the downstream commercial product brand.

The publicly documented Full Android Watch (https://discourse.fullandroidwatch.org/) technical collaborator known as Pablo11 has described direct supplier relationships, engineering and firmware source access, development cooperation, visits to Wiite's Shenzhen headquarters, shared board designs and common firmware development infrastructure.

A March 2026 account identifies the C17S PIX board or a variation of it in the LOKMAT APPLLP 5 MAX, Optimus 2, LEM15, Kospet Prime 2 and LEM14 Pro. Other public accounts describe a common supplier development repository with customer-specific build configurations, firmware compatibility between differently branded products, and reuse of newer Android source across multiple retail devices.

The broader historical accounts associate Wiite's board and firmware solutions with numerous full Android watch product families and brands, including LOKMAT, Kospet, Lemfo, Zeblaze, Microwear, KingWear, Finow, Ticwris and IQI. Related accounts describe product and firmware relationships involving additional white-label devices and distributors. The documented development history extends across multiple chipset and Android generations, including later Android 13 and Android 15 products.

These statements are attributable public accounts of supplier and development relationships. They are not audited manufacturing or distribution records and do not independently establish that all products mentioned contain the same vulnerabilities.

The relationships nevertheless acquire substantial investigative significance when considered alongside the technical findings inside the C17S firmware. The retained product identities, alternative hardware configurations, shared manufacturer framework and application mechanisms, and live remote configuration targeting additional model and build identities provide independent reasons to investigate the supplier's upstream firmware releases.

The observed configuration-server domain and historically documented supplier domains must also be treated as distinct identities until ownership, operation and authorization are established through appropriate records.

## Combined security exposure and potential scale

The findings must not be evaluated solely as isolated defects in individual applications. They describe weaknesses at multiple interdependent security and operational boundaries within one commercially distributed Android product.

The device lacks the documented foundational hardware security provisioning. Its privileged software and system OTA trust identities are publicly reproducible. Its factory initialization contains an explicit global permissive request. Its modified framework provides special privilege and policy treatment to manufacturer-controlled application identities. It contains privileged remote executable-loading functionality, active firmware-management and reporting communications, remote framework configuration and system-reboot mechanisms, device-identity substitution, carrier-specific modem infrastructure and privileged access to an independent embedded control domain.

These mechanisms can increase the consequences of one another. The presence of a privileged executable-loading facility is substantially more consequential in an environment with weakened enforcement and compromised signing-identity exclusivity. Firmware update and configuration facilities mean that the software initially present on a retail device is not necessarily the limit of the behavior that can later be introduced.

The potential exposure includes unauthorized code introduction and execution, manipulation of system behavior and identity, collection or transmission of data within the authority of privileged components, loss of device availability, and the possible use of affected devices as distributed nodes for malicious network activity. Cellular-capable Android products can connect to networks beyond the consumer's local Wi-Fi environment, extending the relevance of these risks beyond the physical watch.

Where firmware-distribution or executable-extension mechanisms are available to an unauthorized party or misused by an authorized operator, their consequences are not restricted to the functions recovered from the original factory software. Additional functionality can be introduced within the execution and delivery authority of the affected mechanism.

I am not reporting an observed botnet or claiming that a worldwide population of devices has already been subjected to malicious firmware replacement. I am reporting the architectural conditions that create that exposure and the evidence that the underlying firmware solution is distributed beyond the examined product.

My concern is that the affected population could be very substantial, potentially extending to millions of devices if the identified mechanisms are present throughout widely distributed upstream firmware lineages. That possibility cannot be quantified from the retail specimen, the published supplier relationships or the server's targeting identifiers alone. The true population must be established from production and distribution records and comparison of the affected releases.

The absence of a demonstrated malicious operation against every possible product is not grounds for disregarding these security failures or restricting the upstream investigation to the device through which they were discovered.

## Regulatory and supply-chain accountability

This case raises a question that extends beyond the security of one Android product: whether existing oversight and vulnerability-coordination mechanisms are adequate to identify and investigate systemic security failures introduced through reusable, internationally distributed white-label firmware solutions.

A consumer purchases a branded device. The security-sensitive components of that device may have been designed, integrated, signed, provisioned, manufactured and distributed by multiple organizations. The upstream firmware supplier may distribute substantially the same development platform to many downstream brands without the end consumer having visibility into the relationships between those products.

When those upstream components contain compromised trust boundaries and privileged remote operational mechanisms, a product-by-product investigation alone cannot establish the distribution of the underlying exposure. Repeatedly examining separately branded devices cannot substitute for access to the supplier's release and distribution records.

The case therefore warrants investigation of the regulatory and coordination gaps that permit such firmware architectures to reach consumers without an established, traceable account of the security-sensitive components, responsible organizations, deployed versions and operational authority.

The potential effect is not limited to the purchaser's personal information or the availability of a consumer device. A broadly distributed population of network-capable products with compromised trust boundaries could present a collective risk to communications networks, connected infrastructure and other systems accessible to those devices.

The question is which competent authorities can establish that population, determine who has operational control over the relevant mechanisms, investigate the responsible supply-chain organizations and assess whether the applicable consumer and infrastructure protection mechanisms are adequate.

## Requested investigation and scope of the CISA collaboration

CASE#550402 was initiated to report the confirmed security findings in the LOKMAT APPLLP 5 MAX. I subsequently requested upstream supplier participation because the technical findings concern the underlying board and firmware solution, not solely the downstream retail brand.

CISA added Wiite and Topwise to the collaboration. The coordinator reported repeated attempts to contact the suppliers without successful contact during the documented coordination period. I subsequently supplied the observed remote configuration evidence containing additional model and firmware identifiers and requested expanded supply-chain investigation and multi-party coordination.

My request is not that unrelated vulnerabilities or unexamined products be combined into a single CVE. The confirmed C17S findings stand on their own. Individual vulnerability records should identify the vulnerabilities and affected products supported by the technical findings. The wider investigation concerns the distribution of the same underlying implementations and security failures through the upstream firmware supply chain.

I request investigation of the following matters through the appropriate supplier, manufacturing, distribution and regulatory channels:

- Wiite's complete board and BSP lineage, source development history, customer-specific build configurations and firmware releases incorporating the identified mechanisms.
- The downstream commercial products, organizations, firmware versions, distribution periods and actual installed population associated with those releases.
- The production security-provisioning decisions and privileged signing identities used across the relevant product lineages.
- The distribution, authorization and operational control of the privileged framework, executable-loading, reporting, firmware-management and remote configuration implementations.
- The ownership and operation of the external services, the purpose of their targeting and identity-control functions, and the historical population of devices communicating with them.
- The provenance and authorization of carrier-specific modem-control implementations and the extent of code reuse between consumer, phone-class and industrial product configurations.
- The allocation of responsibility between the upstream solution provider, board manufacturer, downstream brands and other organizations involved in software distribution or external service operation.
- The applicable regulatory jurisdiction, available investigative authority and the adequacy of existing oversight mechanisms for this form of shared firmware distribution.

If the investigation extends beyond the scope of individual vulnerability coordination, I request appropriate supply-chain, technical or interagency referral. The scope of a CVE assignment is not the proper limit of an investigation into the distribution of a security-compromised upstream firmware architecture.

I do not have access to Wiite's internal engineering, customer, production, release or operational records. Nor do I have the legal authority to compel their disclosure. Those records, together with the corresponding records of the relevant manufacturers, downstream suppliers and service operators, are necessary to establish the true scope of the exposure.

My responsibility as the reporting researcher is to establish the security failures and their technical significance in the examined product and to identify the evidence supporting investigation of the wider lineage. The findings presented here meet that purpose. Establishing the supplier's entire affected product population is not a task that can reasonably be assigned to an individual retail-device researcher.

## Supporting technical research

The consolidated claims are supported by the technical research and disclosures associated with this CISA collaboration. The principal public reference for the platform research and its associated repositories is:

https://github.com/Beright1976/mt6762-mt6765_C17S_platform_resources, and the new full device forensic databases here:
https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase,
Pittman, A. (Beright1976). (2026). LOKMAT APPLLP 5 MAX (C17S / MT6762 / MT6765) — Android 10 Full-Stack Forensic Digital Twin (Tag v1.0.0-cisa-baseline, commit cc54ea6b3ccf122f98ce89a99cbaaacc0119436d). GitHub. https://github.com/Beright1976/mt6762-mt6765-Lokmat5Max-FullDeviceDatabase/tree/v1.0.0-cisa-baseline

## Conclusion

The LOKMAT APPLLP 5 MAX investigation establishes multiple serious security failures in a commercially distributed, network-capable Android device and identifies privileged mechanisms through which externally supplied configuration, executable content and firmware-management operations may affect device behavior.

The technical findings, internal evidence of extensive BSP reuse, documented upstream supplier relationships and actual external configuration referring to additional products provide substantial grounds for investigating Wiite's wider firmware lineages and the distribution of the identified security-sensitive implementations.

I am placing this claim in the Official Case Thread so that the wider significance of the findings is explicitly recorded. Should subsequent examination identify the same architecture or compromised trust boundaries in additional products, that exposure must be understood in the context of the upstream firmware distribution already identified by this investigation, rather than as an unrelated series of retail-device defects.

The central claim is not dependent on proof of a completed malicious operation. It is the established existence of serious security failures and privileged operational mechanisms, their presence in commercially distributed firmware, and the substantial grounds for investigating how widely they have been distributed and who controls them.

The remaining question of scale and responsibility requires access to supplier-held records and the involvement of authorities with the capacity to investigate them. It is that investigation, together with scrutiny of the regulatory gaps that allow such exposure to persist across consumer products and potentially connected infrastructure, that I am requesting.
