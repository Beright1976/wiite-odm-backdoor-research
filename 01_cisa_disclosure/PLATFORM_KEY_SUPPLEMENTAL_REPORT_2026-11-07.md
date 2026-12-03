# CASE#550402: Supplemental Finding. The Platform Trust Anchor's Private Key Is Public (LOKMAT 5 MAX / C17S)

Reporter: Albert Pittman (beright1976) · 2026-11-07 · Source: untouched, never-booted factory-state unit

## Finding

The C17S firmware's platform signing certificate, which Android uses as the root of trust for
system-level code, is the AOSP public test certificate. Google publishes its private key,
`platform.pk8`, in AOSP source (`platform/build`, `target/product/security`). The OTA
verification certificate on the system image is the AOSP testkey, and its private key,
`testkey.pk8`, is published in the same directory.

## Proven (factory images, byte comparison)

- **All UID-1000 packages:** 51 of 51 packages declaring `sharedUserId android.uid.system`, the
  framework itself (`framework-res.apk`, package `android`) included, are signed with the AOSP
  platform certificate. All 101 certificate blocks extracted from these APKs are byte-identical
  to AOSP `platform.x509.pem`.
- **Whole image:** 93 of 127 APKs are platform-signed, and 109 of 127 are signed with AOSP
  public test keys.
- **Platform private key:** the public key derived from the published `platform.pk8` is
  byte-identical to the public key in the device framework's certificate. A signature made with
  `platform.pk8` verifies against the device certificate.
- **OTA key:** `system/etc/security/otacerts.zip` contains only AOSP `testkey.x509.pem`,
  byte-identical. The published `testkey.pk8` matches it, and a signature round trip verifies.

Artifacts: `cisa_collaboration/C17S_FACTORY_SIGNING_EVIDENCE.md` (revision 2) and its supporting
logs.

## What this makes possible

Anyone who downloads `platform.pk8` can sign an APK that the device's package manager treats as
signed by the platform. Such an APK:

1. can declare `sharedUserId android.uid.system` and run as UID 1000. It would share that
   identity with the framework, the settings provider, telecom, and the 41 Wear*/Stopwatch ODM
   packages;
2. satisfies the signature check for updating any of the 93 platform-signed packages, including
   the package installer, SystemUI and `com.adups.fota`;
3. qualifies for every signature-protected permission the framework declares.

Anyone who downloads `testkey.pk8` can sign an update package that matches the OTA certificate
on the system image.

## Threat

The firmware ships a system trust boundary whose key is publicly available. The privileged
control plane already documented in this case (UID-1000 ODM services, a silent install path, a
remote command channel) is therefore not exclusive to the vendor or its suppliers.

Any party that reaches an install path can deploy code at the same privilege level as the
vendor. Install paths include physical or ADB access, an existing ODM installer component, and a
compromised or impersonated update channel. Code deployed this way carries the same certificate
as the vendor's own, so neither the user nor on-device security tooling can tell it apart by
signature. Every unit built from an image signed this way holds the same keys, so one signed
payload is valid on all of them.

## Stated limits

- The key is the credential, not the delivery: an install path is still required. This report
  claims no observed misuse.
- This is proven on the C17S factory image only. Other models built from the Wiite BSP are
  expected to share the signing configuration but have not been verified.
- The recovery image's OTA keys were not examined.

## Remediation

Removing apps or any user action cannot fix this. Every affected unit needs firmware re-signed
with private release keys and fully replaced, covering the system, product and vendor images and
the OTA/recovery trust anchors.

## Request

That Wiite and Topwise confirm, for every model built from this BSP, which keys sign the
platform and OTA trust anchors.

## Attachment

`C17S_CASE550402_cisa_collaboration_2026-11-07.tar.gz`
- Size: 68,879 bytes
- SHA-256: `0fb215780c2d24bd64ee1dc167ee91e9526931ce351aa893f3d43abf84f78d01`
- Contents: 144 files under `cisa_collaboration/`. `C17S_CISA_ARTIFACT_MANIFEST.tsv` gives the
  byte size and SHA-256 of the other 143.
- Extract with: `tar -xzf C17S_CASE550402_cisa_collaboration_2026-11-07.tar.gz`

Detailed backing document: `cisa_collaboration/C17S_FACTORY_SIGNING_EVIDENCE.md` (revision 2),
with every change from the 2026-11-06 revision listed in
`C17S_FACTORY_SIGNING_EVIDENCE_CORRECTIONS.md`. This message is also included in the archive as
`C17S_CASE550402_PLATFORM_KEY_CLAIM_REPORT.md`, without this Attachment section.

Note on key files: `cisa_collaboration/01_aosp_reference_keys/` contains `platform.pk8` and
`testkey.pk8`. These are the public AOSP private keys, downloaded from
`android.googlesource.com/platform/build` (commit `045a3d6a3e359633a14853a5a5e1e4f2a11cbdae`),
and are included only so the key-match and signature round-trip results can be reproduced.
