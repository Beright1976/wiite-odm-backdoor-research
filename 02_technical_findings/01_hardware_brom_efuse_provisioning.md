## eFuse and BROM Security Provisioning State — Factory Baseline

**Prepared by:** Albert Pittman (beright1976)
**Subject device:** LOKMAT APPLLP 5 MAX (C17S), factory-state specimen
**Scope:** Hardware-layer security provisioning state as present at the factory, before any user modification


### Scope and Specimen

This section documents the hardware-layer security provisioning state of the LOKMAT APPLLP 5 MAX (C17S) as established from a factory-state specimen that had not completed a normal Android boot under my ownership at the time of evidence collection. All observations reported here were made through the MediaTek BROM and Download Agent interface. No findings in this section are a product of rooting, bootloader unlocking, or any other owner-initiated change. The evidence speaks to the factory-shipped condition of this device.

This is not the central claim of this report. It is the hardware foundation. Every security failure documented at higher layers of this device rests on a hardware base that was never secured in the first place.


### Silicon Identity and the MediaTek Provisioning Model

The C17S carries a MediaTek application processor identified by hardware code **0x766**, presenting under both the MT6762 and MT6765 marketing designations. These names refer to the same physical silicon and are treated as a single part across MediaTek tooling, the repair and development community, and public device databases. The silicon identity is confirmed empirically: the first 131,072 bytes of a BROM image read from the C17S were compared byte for byte against the 131,072-byte Rabbit R1 reference, a publicly documented MT6765 device. `cmp` returned no differences and exit status 0. The BROM is mask ROM on the 0x766 silicon and is common across the MT6762/MT6765 family.

MediaTek's own published developer documentation for its IoT Yocto platform establishes the provisioning model for this silicon family. The platform scope of these documents is the Genio IoT line; the underlying provisioning model — that SBC and DAA fields default to zero and must be written by the build party — is consistent with the MASP architecture across MediaTek's product lines.

From the Secure Boot guide (`genio.mediatek.com/doc/iot-yocto/latest/sw/yocto/secure-boot.html`):
 *"Enable SBC (Secure Boot Check) / DAA (Download Agent Authentication) and write the public key in eFuse are performed one time only. The eFuse will be blown forever, we cannot override these fields after that."*

From the same guide:
 *"If the device does not have SBC and DAA enabled, these fields should not be set and keep 0."*

From the IoT Yocto Security documentation (`genio.mediatek.com/doc/iot-yocto/latest/sw/yocto/app-dev/security.html`):
 *"The eFuse index information is only provided with NDA license. Please contact your MediaTek customer window to have access permission for eFuse index information."*

The provisioning model is unambiguous: MediaTek supplies silicon with security eFuse fields at their default unprogrammed state of zero. Enabling Secure Boot Check and Download Agent Authentication and writing a public key hash are affirmative acts the ODM, OEM, or vendor must perform. MediaTek gates the necessary field-level index information behind a direct NDA relationship — a relationship that any party building a commercial product on this silicon holds.

The C17S supply chain runs from Wiite/Linswear (BSP and board design) through Topwise (contract board manufacture) to Lokmat (product and brand). Each party in this chain held the relationship with MediaTek that provides NDA access to eFuse index documentation. Each had the technical capability to perform provisioning. The provisioning was not performed.


### Factory BROM Security Flag State

The BROM security state was established through three independent acquisition sessions against the factory-state specimen, conducted through the MediaTek BROM USB protocol using mtkclient with the device in BROM mode.

**Acquisition chronology:** In each session, the initial BROM security configuration was obtained before DA upload and the tool patching recorded in each session log. Register acquisitions were subsequently performed through the DA interface. The acquisition sequence, including DA preparation and patching, is preserved with the evidence.

**Protocol:** The BROM security configuration is returned by the `GET_TARGET_CONFIG` command (byte `0xD8`). The BROM returns a six-byte response, decoded by mtkclient as `unpack(">IH", ...)` — a four-byte big-endian unsigned integer (the configuration field) followed by a two-byte big-endian status field. The security flags are extracted from the configuration integer using masks `0x01` through `0x80`.

In each session the configuration field returned **`0x0`**. Decoded:

| Bit | Mask | Field | Decoded Value | Meaning |
|---|---|---|---|---|
| 0 | 0x01 | SBC_EN | 0 / False | Secure Boot Check disabled |
| 1 | 0x02 | SLA_EN | 0 / False | Secondary Loader Authentication disabled |
| 2 | 0x04 | DAA_EN | 0 / False | Download Agent Authentication disabled |
| 3 | 0x08 | EPP_PARAM | 0 / False | Not active |
| 4 | 0x10 | ROOT_CERT | 0 / False | Root certificate not required |
| 5 | 0x20 | MEM_READ_AUTH | 0 / False | Memory read authentication disabled |
| 6 | 0x40 | MEM_WRITE_AUTH | 0 / False | Memory write authentication disabled |
| 7 | 0x80 | CMD_0xC8_BLOCKED | 0 / False | Download command 0xC8 not blocked |

The mtkclient tool generated the following messages in response to this configuration, with `SBC_EN = False` as the condition for the first and BROM mode detected as the condition for the second:

DaHandler - Device is unprotected.
DaHandler - Device is in BROM-Mode. Bypassing security.

These are tool-generated interpretations corroborating the protocol finding. The configuration value and its decoded flags carry the technical finding.

`target_config = 0x0` means the BROM enforces no authentication on any operation. An attacker with physical USB access can load an unauthenticated Download Agent, read or write any storage partition, dump the BROM, and access the eFuse controller with no credential, no key, and no authorization check — because none were provisioned. This was established before the specimen completed its first boot.


### eFuse Register Evidence

I acquired MTKClient's complete 43-entry `da efuse` report from the factory-state specimen, comprising 34 distinct EFUSEC register reads, six accesses to other MMIO addresses, and three software-supplied literals. The following security-relevant observations are drawn from that report and from separately documented targeted register acquisitions.

**EFUSEC controller:** Base address `0x11C50000`. The original rooted C17S specimen's live device tree and identified public MT6765 source declarations specify an aperture of `0x10000`. That device-tree capture belongs to the original specimen; it is cited here as supporting documentation, not as a factory-specimen observation.

**Secure Boot Check register — SBC:**

| Address | MTKClient report index | Public LK DEVINFO index | Captured value |
|---|---|---|---|
| `0x11C50060` | `0x1F` | 27 | `0x00000000` |

The public LK library `libsecplat.a` (moto-penangf/lk-mt6765, `sec_fuse.o`) contains the `efuse_sbc_enabled` implementation. Its disassembled ARM instructions are:

movs r3, #96       ; r3 = 0x00000060
movt r3, #4549     ; r3 = 0x11C50060
ldr  r0, [r3, #0]  ; r0 = word at 0x11C50060
ubfx r0, r0, #1, #1 ; r0 = bit 1 of r0

These instructions construct address `0x11C50060`, load the word at that address, and extract bit 1. The factory-state report records `0x00000000` at this address. Bit 1 is clear. SBC is not enabled at the register level, consistent with `SBC_EN = False` in the BROM protocol response.

**Public key hash range:**

The targeted acquisition covered 48 bytes at `0x11C50090–0x11C500BF` and returned all zero bytes. Within that acquisition, `0x11C50090–0x11C500AF` corresponds to the eight 32-bit words read by the documented public `efuse_get_pubk_hash` implementation, associated with public LK DEVINFO indices 80–87. The additional sixteen bytes at `0x11C500B0–0x11C500BF` fall outside that function's documented range but were zero in the same acquisition. No public key hash is present on this device.

**Acquisition control:**

| Address | MTKClient report index | Public LK DEVINFO index | Captured raw bytes | Decoded LE value |
|---|---|---|---|---|
| `0x11C50040` | `0x03` | 3 | `00 00 00 80` | `0x80000000` |

The targeted acquisition was bracketed by reads of `0x11C50040`, both returning raw bytes `00 00 00 80`, decoded in little-endian as `0x80000000`. The acquisition preserved matching nonzero control results before and after the zero-valued security register range.

**Silicon identification (informational):**

| Address | MTKClient report index | Public LK DEVINFO index | Decoded LE value |
|---|---|---|---|
| `0x11C507A0` | `0x10` | 130 | `0x00006762` |

The MT6762 part number is encoded directly in eFuse on this device.

The observations above combine the complete 43-entry report with separately documented targeted register acquisitions.


### BROM Acquisition Provenance

The BROM image used as the C17S reference was acquired through an unauthenticated DA read. The factory DA acquisition file (`brom_766.bin`) is 2,097,152 bytes. The acquisition required no exploit because `DAA_EN = 0` — the absence of Download Agent Authentication is itself part of the finding, and is what made an unauthenticated clean read possible.

The first 131,072 bytes of the 2,097,152-byte DA acquisition were compared byte for byte against the 131,072-byte Rabbit R1 reference (`brom_766.bin`, sourced from a public MT6765 research repository). `cmp` returned no differences and exit status 0. Two independently acquired images from two different devices, same 0x766 silicon, byte-identical across the BROM window.


### Finding

The C17S LOKMAT APPLLP 5 MAX left its supply chain — through Wiite/Linswear, Topwise, and Lokmat — with the following MediaTek hardware security controls confirmed unprovisioned: Secure Boot Check (SBC), Secondary Loader Authentication (SLA), Download Agent Authentication (DAA), memory read authentication, and memory write authentication. The BROM protocol returns `target_config = 0x0` for all five. The `efuse_sbc_enabled` register (`0x11C50060`, bit 1) reads zero at the factory. No public key hash is present across the `efuse_get_pubk_hash` range (`0x11C50090–0x11C500AF`). The BROM enforces no authentication on any operation.

The parties responsible for provisioning held NDA-level access to MediaTek's eFuse tooling and documentation. The choice not to provision is not an oversight attributable to lack of access — MediaTek's model requires affirmative action, and that action was not taken.

Anti-rollback counter state and lock-bit state are not established by the available evidence. Those items are addressed in the open boundaries below and are questions for Lokmat and the ODM to answer formally.

This is the hardware foundation of the device. Everything built above it — the boot chain, the Android framework, the application layer — rests on silicon with no hardware-enforced root of trust at any of the documented control points. It is the first of a series of failures this report documents.


### Open Boundaries — Vendor Confirmation Requests

The following items are not established by available evidence and require MediaTek or the ODM to confirm:

- **Physical fuse field map:** The mapping of `target_config` protocol bits to specific physical eFuse bit addresses is not publicly documented for MT6762/MT6765. The SBC register address (`0x11C50060`, bit 1) is established by the public `efuse_sbc_enabled` implementation. Physical addresses for the remaining flags are not established here.
- **Anti-rollback counter:** The address and current state of the anti-rollback counter eFuse field are not established.
- **Lock-bit state:** Whether any eFuse lock bits have been programmed is not established.
- **Unread address range:** The upper EFUSEC window `0x11C50800–0x11C5FFFF` was not read in the factory sweep. Its contents are not characterized.

These open boundaries do not affect the finding. The BROM protocol verdict, the register-level zero reads, and the absence of a public key hash each address specific, independently documented controls. The items above are questions for Lokmat and the ODM to answer as part of this disclosure, and this report requests their formal response to each.
