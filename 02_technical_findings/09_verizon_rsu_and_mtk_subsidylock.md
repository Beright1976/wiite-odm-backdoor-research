C17S VERIZON REMOTE-SIM-LOCK AND MEDIATEK SUBSIDY-LOCK STACK
FINDINGS DISCLOSURE

Device:        LOKMAT APPLLP 5 MAX (C17S)
Platform:      MediaTek MT6765, Android 10 (QP1A.190711.020)
Vendor build:  SPRD/full_WP_C17S_PIX_TFT_D4 ... :10/QP1A.190711.020/1749802324:user/test-keys
Carrier:       ro.carrier=unknown
Evidence base: Factory firmware, unbooted specimen. Static analysis of extracted
               super partitions and extracted modem partition. No live device.
Analyst:       Albert Pittman (beright1976)


-------------------------------------------------------------------------------
SECTION 0 — HOW TO READ THIS DOCUMENT
-------------------------------------------------------------------------------

Every factual claim in this disclosure is bound to a named factory file, a
SHA-256 hash of that file, and where applicable an ELF address, symbol, byte
offset, or decoded literal string. Literal evidence is shown by indentation.

Each finding separates two things explicitly:

    Established
        What the factory bytes prove directly.

    Not established
        What the bytes do not prove, stated as an open boundary rather than
        left implicit.

This separation is deliberate. A reviewer may act on every Established line as
proven from the specimen. No Established line depends on runtime observation,
on a booted device, or on an external reference binary unless that reference is
itself named and hashed here.

The source-of-truth order for this device is: live rooted device, then stock
factory images, then super extractions. No live device is available at the time
of writing. All findings below therefore rest on the factory images and super
extractions, which is stated here so the evidentiary tier is never ambiguous.


-------------------------------------------------------------------------------
SECTION 1 — EVIDENCE INVENTORY (COMPLETE STACK, WITH HASHES)
-------------------------------------------------------------------------------

The following thirteen artifacts constitute the Verizon RemoteSimlock stack as
shipped in the factory system partition. Every one was hashed directly on the
research host.

Verizon native SIM-lock adapters (ARM32 and ARM64):

    system/system/lib/lib_remote_simlock.so
        SHA-256: 2503522bdfa33e30dde38e8ac523b582b76b02722a5505fed015fcf3f30fbbab

    system/system/lib64/lib_remote_simlock.so
        SHA-256: b6e8777008ecb076a9acc16ca80700d83731b0d51037fc4a10f6de59686b14a5

Verizon Java libraries (service and manager):

    system/system/operator/libs/com.verizon.remoteSimlock.remotesimlockservicelibrary.jar
        SHA-256: e6897d3ca064a3b86649a553c0232209dd1b17501ba0dcabbb130f4bcdf258cf

    system/system/operator/libs/com.verizon.remoteSimlock.manager.remotesimlockmanagerlibrary.jar
        SHA-256: df7f5f47a15bd3df61e4275c683114384297f3107b204385e37fa9e4f8064150

Android runtime compilation artifacts for the two Java libraries:

    system/system/operator/libs/oat/arm/com.verizon.remoteSimlock.manager.remotesimlockmanagerlibrary.odex
        SHA-256: d01f42de1a9fc5a173c953ef1ed2d23197232c5b3911698822adb4e36dbe1b3d

    system/system/operator/libs/oat/arm/com.verizon.remoteSimlock.remotesimlockservicelibrary.odex
        SHA-256: 7478f500f97f20d7ade5a485b783c16649cc18a1e1af908d8fe0fb92f7ee2f4a

    system/system/operator/libs/oat/arm/com.verizon.remoteSimlock.remotesimlockservicelibrary.vdex
        SHA-256: 9c20a194b59b9b8131de6c008865e8f616ad112a8c94885d112ba08dc063a5a2

    system/system/operator/libs/oat/arm/com.verizon.remoteSimlock.manager.remotesimlockmanagerlibrary.vdex
        SHA-256: 95820f2f68ad384e0ff1a8d64543c60b5dcaa6db2165ecd5cf404a801b6ea780

    system/system/operator/libs/oat/arm64/com.verizon.remoteSimlock.manager.remotesimlockmanagerlibrary.odex
        SHA-256: b175e6d0c18e4cd7563a76f48a7c870d5c0de9095417c6a05b6015a17ef23ac0

    system/system/operator/libs/oat/arm64/com.verizon.remoteSimlock.remotesimlockservicelibrary.odex
        SHA-256: c8d1b010a22d951f3007494fa9486d82d93506ee48f78cf12980c148ce26d63f

    system/system/operator/libs/oat/arm64/com.verizon.remoteSimlock.remotesimlockservicelibrary.vdex
        SHA-256: 9c20a194b59b9b8131de6c008865e8f616ad112a8c94885d112ba08dc063a5a2

    system/system/operator/libs/oat/arm64/com.verizon.remoteSimlock.manager.remotesimlockmanagerlibrary.vdex
        SHA-256: 95820f2f68ad384e0ff1a8d64543c60b5dcaa6db2165ecd5cf404a801b6ea780

Permission and library-registration manifest:

    system/system/etc/permissions/com.verizon.remoteSimlock.remotesimlockservicelibrary.xml
        SHA-256: 4e1f448017ed5e4d5b64d857f9fcd30081a807764ca5c4bcc83187bf74cad061

Note on the runtime compilation artifacts: the two service-library vdex files
(arm and arm64) are byte-identical (both 9c20a194...), and the two
manager-library vdex files are byte-identical (both 95820f2f...). This is
expected: the vdex carries the dex bytecode, which is the same across both ABIs;
only the native-compiled odex differs per architecture. The odex and vdex
artifacts establish only that Android runtime compilation artifacts for these
libraries are present in the factory image. They are not relied on for any
behavioral claim in this disclosure. All Java behavioral findings are attributed
to the two JAR dex files named above.

Supporting platform components that the stack is built on or integrated with
(hashed directly on the research host):

    vendor/lib64/libmtk-rilop.so  (MediaTek RIL operator plugin; carrier RSU handlers)
        SHA-256: c4c7e722717d5a3e8d200d45b2fdfdbc056a77c61da0c29a47b42d1362d18fb6

    vendor/lib64/libmtk-ril.so  (MediaTek vendor RIL; dlopen loader of the above)
        SHA-256: aaaafff66ff5fdbeeee0f82b9932874f5c1c17bee759421c32093d3055996399

    vendor/lib64/vendor.mediatek.hardware.mtkradioex@1.0.so  (MTK extended radio HAL)
        SHA-256: 089ea1272d83b5b370a6e03c8ac8264fb23905c4d9a7b753daeb408099e14916

    system/system/lib64/vendor.mediatek.hardware.mtkradioex@1.0.so  (separate inventory copy)
        SHA-256: 03b240910b4c3af6f3e45c44097bd6cb947be487951305e9fbc2bace96bbc795

    system/system/lib/vendor.mediatek.hardware.mtkradioex@1.0.so  (separate inventory copy)
        SHA-256: 32e48d8cce102892021e054792e362a62e2aaed905dc901b58b9f70fa33c979b

    vendor/etc/selinux/vendor_sepolicy.cil  (SELinux policy source)
        SHA-256: a927a3fb9817e78eaf5a664a3a6a8cb52ba84b45399cb14d02beefd851cb2f74

    vendor/etc/selinux/vendor_property_contexts  (property-type bindings)
        SHA-256: dc87a3d76bf9c90f5beb8230a33ba4c2bf4cda77d8aa3569d502e28885ad99b2

    extracted_partitions/md1img.bin  (modem image; referenced, not disassembled here)
        Size: 104857600 bytes

There are three ARM64/ARM copies of vendor.mediatek.hardware.mtkradioex@1.0.so
across three partitions, each with a distinct hash. The virtual-table analysis
in Section 3 was performed against the vendor/lib64 copy (089ea127...). The
other two copies are listed as separate inventory entries and are not the
subject of the Section 3 derivation.


-------------------------------------------------------------------------------
SECTION 2 — LEAD FINDING: A VERIZON-NAMED BINARY CONTAINS MEDIATEK HAL CODE,
            PROVING IT WAS BUILT AGAINST THIS DEVICE'S PLATFORM
-------------------------------------------------------------------------------

This is the highest-impact finding because it is proven from a single binary's
own symbol table, without any external reference, and it establishes that the
Verizon stack on this device is not Verizon's original deliverable but a
component rebuilt against MediaTek's platform.

Established

The native library system/system/lib64/lib_remote_simlock.so is part of the
com.verizon.remoteSimlock stack by name and by function naming. Its own ELF
dynamic section shows it directly linked against, and calling into, MediaTek's
proprietary extended radio HAL.

Its DT_NEEDED dependency list includes MediaTek's HAL:

    (NEEDED)  vendor.mediatek.hardware.mtkradioex@1.0.so
    (NEEDED)  android.hardware.radio@1.0.so
    (NEEDED)  libhidlbase.so
    (NEEDED)  libhidltransport.so
    (NEEDED)  libhwbinder.so

Its imported (undefined) symbol table shows it calls MediaTek HAL methods
directly. The interface-acquisition call:

    UND  vendor::mediatek::hardware::mtkradioex::V1_0::IMtkRadioEx::getService(...)

and eleven MediaTek ISubsidyLockResponse HIDL methods, including:

    UND  vendor::mediatek::hardware::mtkradioex::V1_0::ISubsidyLockResponse::linkToDeath(...)
    UND  vendor::mediatek::hardware::mtkradioex::V1_0::ISubsidyLockResponse::getHashChain(...)
    UND  vendor::mediatek::hardware::mtkradioex::V1_0::ISubsidyLockResponse::ping()
    UND  vendor::mediatek::hardware::mtkradioex::V1_0::ISubsidyLockResponse::debug(...)
    UND  vendor::mediatek::hardware::mtkradioex::V1_0::ISubsidyLockResponse::interfaceDescriptor(...)

The library's own defined class is literally named for the adaptation:

    SubsidyLockAdaptation::getInstance()
    SubsidyLockAdaptation::setUp(int)
    SubsidyLockAdaptation::sendRequest(int, char const*, int)
    SubsidyLockAdaptation::getSlotId()
    SubsidyLockAdaptation::sendResponse(char const*, int)

Verizon's reference remote-SIM-lock implementation is authored against Verizon's
own modem abstraction. The symbols vendor::mediatek::hardware::mtkradioex are
MediaTek-proprietary and specific to MediaTek silicon; they are not part of any
Verizon reference deliverable. For these MediaTek HAL symbols to be compiled
into a com.verizon-named binary, that binary was built, or rebuilt, against
MediaTek's platform. A class named SubsidyLockAdaptation that imports
IMtkRadioEx exists for the sole purpose of adapting the Verizon lock mechanism
onto MediaTek's radio interface.

This is the internal contradiction that proves alteration without an external
reference: a Verizon-authored component does not natively contain MediaTek HAL
symbols, so their presence inside it is the alteration, visible in the binary's
own symbol table.

Not established

The precise set of instructions, strings, or structures that differ from
Verizon's original source is not enumerated here, because a byte-for-byte diff
against a verified-original Verizon RSU binary has not been performed (no
reference copy is held). The finding above does not require that diff: it rests
on the categorical fact that MediaTek HAL symbols cannot originate from
Verizon's codebase. Enumerating the exact delta remains an open refinement, not
a precondition for the conclusion that the component was built against this
platform.


-------------------------------------------------------------------------------
SECTION 3 — WHAT THE STACK DOES: A COMPLETE, REACHABLE PATH FROM SYSTEM
            USERSPACE TO MODEM SIM-LOCK COMMANDS
-------------------------------------------------------------------------------

This section documents the end-to-end capability. Each hop is bound to a
specific binary, address, and behavior. Native addresses in this section are
from the ARM64 copy (b6e87770...) unless stated otherwise.

3.1 Java entry surface (Binder)
    Source: service and manager JAR dex files (Section 1 hashes).

The service library defines the Binder interface IVZWRemoteSimlockService with
seven transactions:

    registerCallback                  (txn 1)
    deregisterCallback                (txn 2)
    remoteSimlockProcessSimlockData   (txn 3)
    remoteSimlockGetVersion           (txn 4)
    remoteSimlockGetSimlockStatus     (txn 5)
    remoteSimlockGenerateRequest      (txn 6)
    remoteSimlockUnlockTimer          (txn 7)

The manager library (VERSIONINFO "1.1") binds to a hard-coded service component
and action, recovered from the manager dex:

    action:     com.verizon.remoteSimlock.RSU_SERVICE
    component:  com.verizon.remoteSimlock / com.verizon.remoteSimlock.VZWRemoteSimlockService

The callback surface VZWRemoteSimlockManagerCallback defines the asynchronous
responses: ProcessSimlockDataResponse, GetVersionResponse,
GetSimlockStatusResponse, GenerateRequestResponse, UnlockTimerResponse.

    Established: The device ships a complete Verizon RSU client/service Binder
    surface with provisioning (ProcessSimlockData), request generation
    (GenerateRequest), status query (GetSimlockStatus), and unlock-timer
    (UnlockTimer) operations.

    Not established: The implementing service class
    com.verizon.remoteSimlock.VZWRemoteSimlockService is not present as a file
    under system, vendor, or product in this extraction. The interface and the
    client-side binder are present; the server implementation host package was
    not located in the factory images examined.

3.2 Native gate and blob write
    Source: lib_remote_simlock.so.

The exported entry Modem_Remote_Simlock (ARM64 0x41d0) is gated on
isSubsidyLockEnabled (ARM64 0x4508). The gate reads two MediaTek vendor
properties:

    vendor.gsm.sim.slot.lock.policy    returns enabled if value == 10
    ro.vendor.mtk_subsidy_lock_support returns enabled if value == 1

When enabled, subsidylock_update_simlock_settings (ARM64 0x3cd0) hex-encodes the
blob (format "%02X") and calls into SubsidyLockAdaptation::sendRequest.

    Established: The native adapter contains executable feature-gating logic and
    a blob-write path to the modem via the MediaTek HAL.

The same gating logic is present in the ARM32 copy (2503522b...). The ARM32
dynamic symbol table reports isSubsidyLockEnabled (0x3D31), Modem_Remote_Simlock
(0x3B41), subsidylock_update_simlock_settings (0x37F9),
subsidylock_get_modem_status (0x3A3D), Modem_Remote_Simlock_Get_Status (0x3C31).
ARM32 isSubsidyLockEnabled contains the same comparison constant:

    0x3D94  cmp r0, #10
    0x3D96  bne 0x3D9C
    0x3D98  movs r0, #1

    Established: Both the ARM32 and ARM64 native adapters contain matching
    named exports and matching feature-gating control flow.

    Not established: Full instruction-level behavioral equivalence between the
    two architectures. The ARM32 imported-call targets were not all resolved;
    selected ARM32 control flow is verified, complete equivalence is open.

3.3 Native-to-HAL binding (virtual-table resolution)
    Source: vendor/lib64/vendor.mediatek.hardware.mtkradioex@1.0.so
            SHA-256 089ea1272d83b5b370a6e03c8ac8264fb23905c4d9a7b753daeb408099e14916

SubsidyLockAdaptation::setUp acquires the MediaTek service via
IMtkRadioEx::getService and calls through the BpHwMtkRadioEx virtual table.
SubsidyLockAdaptation::sendRequest selects the slot (from
persist.vendor.radio.simswitch minus 1) and calls through virtual-table offset
0x5B0.

The BpHwMtkRadioEx virtual table was resolved by decoding the Android packed
relocation section of the interface binary:

    vtable symbol:        BpHwMtkRadioEx
    symbol address:       0x25C148
    symbol size:          1968 bytes
    vtable address point: 0x25C148 + 0x18 = 0x25C160
    relocation section:   .rela.dyn
    section offset:       0x842A0
    section size:         0xF0CF
    encoding:             APS2
    relocations declared: 7364
    relocations decoded:  7364  (all entries, full section consumed)

Resolved slots:

    offset 0x5A0  reloc addr 0x25C700  sym index 2055  ->  setResponseFunctionsSubsidyLock
    offset 0x5B0  reloc addr 0x25C710  sym index 2414  ->  sendSubsidyLockRequest

    Established: The native adapter's indirect call at virtual-table offset 0x5B0
    resolves specifically to MediaTek's sendSubsidyLockRequest HIDL method. This
    is a concrete cross-binary connection from the Verizon-named native adapter
    into MediaTek's radio interface.

Independent corroboration: the same two slot offsets (0x5A0, 0x5B0) resolve to
the same two method identities with the same symbol indices (2055, 2414) when
decoded against a different partition copy of the interface library
(system/system/lib64, 03b24091...). Two distinct binaries yield the same vtable
mapping, which makes the mapping reproducible rather than an artifact of one
file.

3.4 HAL-to-modem (AT command)
    Source: vendor/lib64/libmtk-ril.so (aaaafff6...).

The vendor RIL handler
RmcGsmSimRequestHandler::handleReqSubsidyLockUpdateSettings (0x2175b0) formats
and sends the modem AT command:

    AT+ESLBLOB=1,%d,"%s"

and logs "blob update request to SUBSIDYLOCK" / "blob update request to
PERMANENT_UNLOCK". On a CME_REBOOT_REQUIRED response it issues AT+EBTSAP=0 then
AT+EBTSAP=1.

    Established: The full chain is present and reachable in the factory
    binaries: Verizon Binder surface -> native adapter gate -> MediaTek HAL
    sendSubsidyLockRequest -> vendor RIL -> modem AT+ESLBLOB. Every hop is bound
    to a named binary and address above.

    Not established: Whether the gate (isSubsidyLockEnabled) evaluates true on a
    booted specimen, and whether the modem accepts a blob without valid carrier
    authorization. These require a live device and modem-image analysis
    respectively (Sections 6 and 7).


-------------------------------------------------------------------------------
SECTION 4 — THE OPERATOR RIL PLUGIN: MULTI-CARRIER RSU HANDLERS LOADED BY dlopen
-------------------------------------------------------------------------------

4.1 Conditional runtime loading
    Source: vendor/lib64/libmtk-ril.so (aaaafff6...).

RfxOpUtils::initOpLibrary (0x1cd840) loads the operator plugin at runtime:

    0x1CD86C  bl   isOMSupport@plt
    0x1CD870  cbz  w0, <skip>
    ...
    0x1CD90C  mov  w1, #2
    0x1CD910  bl   dlopen@plt     ; argument string resolves to:
                                  ; libmtk-rilop.so

    Established: The factory RIL has a runtime dlopen path for the separate
    operator RIL library, conditioned on isOMSupport() and a library-handle
    check, with explicit success and failure handling. This is a real code
    dependency, not two files with related names.

    Not established: That isOMSupport() evaluates true on this specimen, that the
    load occurs after boot, or that any carrier handler executes. The loader path
    and its activation are separate claims.

4.2 Carrier-specific handler set
    Source: vendor/lib64/libmtk-rilop.so (c4c7e722...).

The ELF dynamic symbol table of the operator plugin exposes carrier-specific
remote-SIM-unlock handlers for three carriers on this carrier-unassigned device.
Verizon handlers in RmcCommSimOpRequestHandler:

    handleVzwRsuRequest        0x3A5A8   372 bytes
    handleVzwRsuInitiate       0x3B5D0  1268 bytes
    handleVzwRsuGetSharedKey   0x3BAC8  1272 bytes
    handleVzwRsuUpdateLockData 0x3BFC0  1272 bytes
    handleVzwRsuGetVersion     0x3C4B8  1384 bytes
    handleVzwRsuGetStatus      0x3CA20  1352 bytes
    handleVzwRsuUnlockTimer    0x3CF68  1364 bytes

AT&T handlers:

    handleAttGetSharedKey          0x38D60   756 bytes
    handleAttUpdateSimLockSettings 0x39058   668 bytes
    handleAttGetSimLockVersion     0x392F8   776 bytes
    handleAttResetSimLockSettings  0x39600   592 bytes
    handleAttGetModemStatus        0x39850   776 bytes
    handleAttGetModemConfig        0x39B58   776 bytes
    handleAttGetApiVersion         0x39E60   776 bytes
    handleAttGetSimSlots           0x3A168   776 bytes

KDDI handlers:

    handleKDDIRsuRequest       0x3A720   296 bytes
    handleKDDIRsuSetSimLockData 0x3A848  1340 bytes
    handleKDDIRsuGetLockData   0x3AD88  1948 bytes

Generic RSU entry/response:

    handleRsuRequest                              0x3A470  312 bytes
    RadioImpl::sendRsuRequest                     0x31460  320 bytes
    radio::sendRsuRequestResponse                 0x32530  480 bytes
    RmcCommSimOpUrcHandler::handleRsuEvent        0x3DF88  392 bytes
    RmcCommSimOpUrcHandler::handleAttRsuSimLockEvent 0x3DE90 248 bytes

    Established: These are verified exported function identities, addresses, and
    sizes. The factory firmware of a device with ro.carrier=unknown contains
    executable Verizon, AT&T, and KDDI remote-SIM-unlock handlers.

    Not established: Complete behavioral reconstruction of every handler. The
    identities, addresses, and sizes are verified; full instruction-level
    behavior of each is not reconstructed here.

4.3 Carrier-specific modem AT commands
    Source: libmtk-rilop.so string table (c4c7e722...).

The plugin contains these exact AT-command format strings:

    AT+ESMLRSU=%d,%d
    AT+ESMLRSU=%d,%d,%d
    AT+ESMLRSU=%d,%d,%d,%d,"%s"
    AT+ESMLRSU=%d,%d,"%s"
    AT+EATTSK=0
    AT+EATTSLB=1,%d,"%s"   (and =2 through =7)
    AT+ETMOSLB=1,%d,"%s"   (and =2 through =4)
    AT+ETMOSK=0

    Established: The operator plugin contains Verizon (ESMLRSU), AT&T (EATTSLB),
    and T-Mobile (ETMOSLB) SIM-lock modem command formats.

    Not established: Each individual AT-command call site has not been mapped to
    its specific carrier handler. The command set is documented as an
    operator-library-wide inventory pending that mapping.


-------------------------------------------------------------------------------
SECTION 5 — SELINUX: A SHIPPED AUTHORIZATION SURFACE FOR THE SUBSIDY-LOCK
            PROPERTIES
-------------------------------------------------------------------------------

Source: vendor/etc/selinux/vendor_sepolicy.cil (a927a3fb...)
        vendor/etc/selinux/vendor_property_contexts (dc87a3d7...)

The two subsidy-lock property types are defined in vendor_property_contexts:

    800: persist.vendor.subsidylock                    u:object_r:mtk_subsidylock_prop:s0
    801: persist.vendor.subsidylock.connectivity_status u:object_r:mtk_subsidylock_prop_connect:s0

The factory CIL grants write access (property_service set) as follows:

    9007: (allow rild mtk_subsidylock_prop (property_service (set)))
    9037: (allow mtkrild mtk_subsidylock_prop (property_service (set)))
    9192: (allow platform_app_29_0 mtk_subsidylock_prop_connect (property_service (set)))
    9329: (allow radio_29_0 mtk_subsidylock_prop_connect (property_service (set)))
    9656: (allow system_app_29_0 mtk_subsidylock_prop_connect (property_service (set)))

    Established: The shipped vendor policy grants write to the general
    subsidy-lock property type from the rild and mtkrild domains, and write to
    the connectivity-status property type from the platform-app, radio, and
    system-app domains. These permissions constitute an authorization surface
    within the shipped policy.

    Not established: These are factory CIL declarations. They were not separately
    demonstrated against the final combined, compiled boot policy, and no live
    SELinux access test was performed. They do not establish that any application
    used this surface, nor that an unauthorized caller could change modem lock
    state.


-------------------------------------------------------------------------------
SECTION 6 — SENSITIVE-DATA LOGGING: EXECUTABLE CODE PATHS
-------------------------------------------------------------------------------

Source: vendor/lib64/libmtk-rilop.so (c4c7e722...).

Two Verizon RSU response handlers pass modem-returned values into a formatted
debug-log call.

handleVzwRsuGetSharedKey (0x3BAC8), at 0x3BD3C, calls RfxBaseHandler::logD with
the format string at 0x2847E:

    [RSU-SIMLOCK] handleVzwRsuGetSharedKey sharedKey = %s

handleVzwRsuUpdateLockData (0x3BFC0), at 0x3C234, calls RfxBaseHandler::logD
with the format string at 0x25C41:

    [RSU-SIMLOCK] handleVzwRsuUpdateLockData lockData = %s

The log tag is bound to the handler at construction. The constructor
RmcCommSimOpRequestHandler::RmcCommSimOpRequestHandler (0x38960) sets the tag
from the string at 0x28E43 ("RmcCommSimOpReq") via setTag, which writes it into
the handler object at offset 0x10, the same offset read by the log call sites.

    Established: The operator RIL contains executable debug-logging call sites
    that format the modem-returned Verizon RSU shared-key value and lock-data
    value into log messages, under the log tag RmcCommSimOpReq.

    Not established: The actual value of either string; whether the data is
    secret authentication material; and whether the message is emitted at
    runtime. The vendor build sets persist.log.tag.RmcCommSimOpReq=I, which would
    suppress D-level output for this tag; whether that is effective on a booted
    specimen is not verified. A claim that sensitive values were actually written
    to logcat would require runtime evidence that is not available from the
    static specimen. This is an implementation-level disclosure risk, not an
    observed incident.


-------------------------------------------------------------------------------
SECTION 7 — MODEM-SIDE BLOB VERIFICATION: NOT ESTABLISHED
-------------------------------------------------------------------------------

Source: vendor/lib64/libmtk-rilop.so (c4c7e722...), string at file offsets
        0x255BB and 0x28BDB. Modem image extracted_partitions/md1img.bin
        (104857600 bytes).

The operator plugin contains the string and log handling for a SIM-lock
blob-verification failure:

    CME_SIM_LOCK_BLOB_VERIFICATION_FAILED
    [RSU-SIMLOCK] p_response CME_SIM_LOCK_BLOB_VERIFICATION_FAILED

    Established: The operator RIL contains code and strings to recognize or
    report a SIM-lock blob-verification failure returned by the modem.

    Not established: The verification algorithm; the required signature or key
    material; which carrier authorization is checked; whether verification occurs
    exclusively in the baseband; and whether an unauthorized payload would be
    accepted. The modem image md1img.bin was not disassembled for this
    disclosure. The existence of a named failure code does not establish whether
    verification is cryptographic, how it operates, or whether it can be
    bypassed.


-------------------------------------------------------------------------------
SECTION 8 — PERMISSION AND FEATURE MANIFEST
-------------------------------------------------------------------------------

Source: system/system/etc/permissions/com.verizon.remoteSimlock.remotesimlockservicelibrary.xml
        (4e1f4480...)

The manifest registers two shared libraries, declares two system features, and
grants privileged permissions:

Shared libraries:

    com.verizon.remoteSimlock.remotesimlockservicelibrary
        -> /system/operator/libs/com.verizon.remoteSimlock.remotesimlockservicelibrary.jar
    com.verizon.remoteSimlock.manager.remotesimlockmanagerlibrary
        -> /system/operator/libs/...managerlibrary.jar  (dependency on the service library)

System features:

    com.verizon.feature.networklock
    com.verizon.modemvendor.mediatek

Privileged permissions:

    com.verizon.mips.services        -> WRITE_SECURE_SETTINGS, READ_PRIVILEGED_PHONE_STATE
    com.verizon.mips.services.dummy  -> WRITE_SECURE_SETTINGS

    Established: The factory image advertises a Verizon network-lock system
    feature, and a Verizon feature string that explicitly names MediaTek as the
    modem vendor (com.verizon.modemvendor.mediatek). It pre-grants
    WRITE_SECURE_SETTINGS and READ_PRIVILEGED_PHONE_STATE to the Verizon service
    package names.

    The feature string com.verizon.modemvendor.mediatek is corroborating
    evidence for Section 2: a Verizon-namespaced declaration that names MediaTek
    as the modem vendor is consistent only with Verizon's mechanism being adapted
    to a MediaTek modem.

    Not established: Whether com.verizon.mips.services or
    com.verizon.mips.services.dummy exist as installed packages on the image. If
    absent, these entries are pre-authorized grants awaiting a package of that
    name in a privileged location. Their presence or absence was not confirmed in
    the examined extraction.


-------------------------------------------------------------------------------
SECTION 9 — POSITION ON INCLUSION
-------------------------------------------------------------------------------

The following is the disclosure's position, stated at the level the evidence
supports.

Proven from the factory specimen:

    1. A Verizon-proprietary remote-SIM-lock stack (Java Binder interface and
       manager, native ARM32/ARM64 adapters, permission and feature manifest) is
       present and wired in the factory system partition of a device reporting
       ro.carrier=unknown.

    2. The Verizon-named native adapter lib_remote_simlock.so contains MediaTek
       proprietary radio-HAL bindings in its own DT_NEEDED list and imported
       symbol table. Because MediaTek HAL symbols cannot originate from Verizon's
       codebase, the component was built against this device's MediaTek platform
       rather than deployed as Verizon's original deliverable. (Section 2.)

    3. The stack forms a complete, reachable code path from a system-userspace
       Binder surface to modem SIM-lock commands, verified hop by hop across five
       named binaries. (Section 3.)

    4. A MediaTek operator RIL plugin carrying Verizon, AT&T, and KDDI
       remote-SIM-unlock handlers is loaded by a conditional dlopen from the
       vendor RIL. (Section 4.)

    5. The shipped SELinux policy defines dedicated subsidy-lock property types
       and grants write access to them from platform-app, system-app, radio, and
       RIL domains. (Section 5.)

Position:

    A Verizon-proprietary carrier SIM-lock stack, which a non-Verizon vendor has
    no established legitimate path to possess, is present on this device, rebuilt
    against this device's MediaTek platform, and reachable from system userspace
    on a product that no carrier provisions. Legitimate Verizon use of this stack
    requires a Verizon-provisioned handset. This device is not one. The
    integration is therefore a configuration that the Verizon carrier
    relationship does not explain, and its inclusion and construction for this
    non-carrier MediaTek build is a question the suppliers must answer from their
    build and authorization records.

Explicitly held open (not asserted as proven):

    a. Byte-for-byte enumeration of exactly which instructions, strings, or
       structures differ from Verizon's and MediaTek's original reference
       binaries. Section 2 proves the component was built against the MediaTek
       platform from internal evidence; the exhaustive delta requires reference
       binaries not held. (Open item 7 in the verification record.)

    b. Runtime activation: whether the native gate evaluates true, whether
       isOMSupport() causes the operator plugin to load after boot, and whether
       any handler executes. Requires a live device with a controlled first-boot
       capture.

    c. Whether an unauthorized caller could actually change modem lock state.
       Requires the SELinux compiled-policy confirmation (Section 5) and the
       modem-image verification analysis (Section 7).

    d. Whether the server implementation class
       com.verizon.remoteSimlock.VZWRemoteSimlockService, and the
       com.verizon.mips.services package, exist on the device. Not located in the
       examined extraction. (Section 3.1, Section 8.)


-------------------------------------------------------------------------------
SECTION 10 — REPRODUCTION REFERENCES
-------------------------------------------------------------------------------

All findings are reproducible from the named factory files using standard tools.

    File hashes:           sha256sum <path>
    ELF dependencies:      readelf -d -W <file>
    ELF symbols:           readelf --dyn-syms -W <file>
    Native disassembly:    aarch64 / arm capstone or objdump at the addresses cited
    APS2 relocation decode: SLEB128 decode of .rela.dyn (Section 3.3 parameters)
    String evidence:       strings -a <file>, verified at the file offsets cited
    SELinux rules:         direct read of vendor_sepolicy.cil at the line numbers cited
    Java evidence:         JADX decompilation of the two JAR dex files

The evidentiary tier for this entire disclosure is factory images and super
extractions. No live-device or runtime claim is asserted as proven. Every
Established line is bound to a named file, a SHA-256 hash, and where applicable
an address, offset, symbol, or decoded literal above.

No original evidence files were modified in the course of this analysis.
