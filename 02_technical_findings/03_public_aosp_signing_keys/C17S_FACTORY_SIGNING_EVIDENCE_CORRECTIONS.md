# Corrections — C17S_FACTORY_SIGNING_EVIDENCE.md, 2026-11-06 → revision 2 (2026-11-07)

The 2026-11-06 revision is preserved unchanged at
`00_original_report_2026-11-06/C17S_FACTORY_SIGNING_EVIDENCE.md`. Each entry gives the original
text, the revised text, the reason, and the artifact that backs the change.

## Corrections (original text was inaccurate)

### C1. Section 3 — private-certificate count
Original: "Of the 28 non-platform signers, 16 are other **AOSP public test keys** (testkey, media,
shared, networkstack) and 8 are private certificates:"
Revised: "Of the 28 non-platform signers, 16 APKs are signed with other **AOSP public test keys**
(testkey, media, shared, networkstack) and 12 APKs are signed with 8 distinct private
certificates:"
Reason: 16 + 8 = 24, not 28. 8 is the number of distinct private certificates; they sign
12 APKs (4 + 2 + 1 + 1 + 1 + 1 + 1 + 1). 16 + 12 = 28.
Evidence: `C17S_FACTORY_APK_SIGNATURES.tsv`, column `cert_sha256`.

### C2. Summary — "12 private certificates"
Original: "The other 18 are 12 private certificates (mostly Google prebuilts — normal, not a
defect) and 6 that fail verification."
Revised: "The other 18 are 12 APKs signed with 8 distinct private certificates (10 Google
prebuilts by package name — normal, not a defect — plus `com.wiite.faceunlocklauncher` and
`com.miui.calculator`) and 6 that fail verification."
Reason: same count error as C1. "Mostly Google" made exact: 10 of the 12 carry Google package
names; the other two are named.
Evidence: `C17S_FACTORY_APK_SIGNATURES.tsv`, columns `package`, `cert_sha256`.

### C3. "Why it's substantial" paragraph — the 41 packages and the package installer
Original: "...which is the precondition for UID-1000 admission and for sharedUserId sharing with
the 41 Wiite/ODM packages, the settings provider, telecom, and the package installer."
Revised: "...which is the precondition for UID-1000 admission and for sharedUserId sharing with
all 51 UID-1000 packages: the framework itself (`android`), the 41 packages shipped under
Wear*/Stopwatch paths (these 41 include the settings provider `com.android.providers.settings`
and telecom `com.android.server.telecom`), and 9 further MediaTek, AOSP and WAPI packages. The
same published key also signs 42 platform-signed packages that are not UID 1000, among them the
package installer (`com.android.packageinstaller`), SystemUI (`com.android.systemui`,
`android.uid.systemui`) and `com.adups.fota`; an APK signed with that key carries a signature
identical to theirs."
Reason: (a) the settings provider and telecom ship as `WearSettingsProvider` and `WearTelecom`
and are already among the 41 Wear*/Stopwatch-path packages, so the original counted them twice;
41 + `android` + 9 = 51. (b) `com.android.packageinstaller` declares no `sharedUserId` and is not
UID 1000; it is platform-signed, which is a different relationship.
Evidence: `C17S_FACTORY_UID1000_APPS.tsv` (41 rows with Wear*/Stopwatch paths, 10 without);
`C17S_FACTORY_APK_SHAREDUSERID.tsv` (`com.android.packageinstaller`: sharedUserId `NONE`,
verdict `AOSP_PLATFORM_TESTKEY`; 42 rows with verdict `AOSP_PLATFORM_TESTKEY` and a
sharedUserId other than `android.uid.system`).

### C4. Section 6 — reproduction step 1 pattern
Original: `grep -c 'android.uid.system'`
Revised: `grep -c '="android.uid.system"'`
Reason: the unquoted pattern also matches `android.uid.systemui`. Run against the images it
returns 52 APKs, the extra one being
`extracted_super/product/priv-app/WearSystemUIWithLegacyRecents/WearSystemUIWithLegacyRecents.apk`.
The quoted pattern returns 51.
Evidence: `C17S_FACTORY_REPRODUCTION_CHECK.log`.

### C5. Section 6 — placeholder command
Original: `apksigner verify --print-certs <apk>`
Revised: the same command with a concrete path (`framework-res.apk`), followed by new steps 3
(certificate byte comparison) and 4 (private-key match and signature round trip).
Reason: the placeholder is replaced with a runnable command.

## Gaps closed (claims with no backing artifact in the 2026-11-06 set)

### G1. Section 1 — sharedUserId distribution across all 127 APKs
New artifacts: `C17S_FACTORY_APK_SHAREDUSERID.tsv`, `C17S_FACTORY_APK_SHAREDUSERID.log`.
Result: the distribution is identical to the original Section 1 table, which is kept unchanged.
The 51 `android.uid.system` packages are the same set as `C17S_FACTORY_UID1000_APPS.tsv`
(sorted package lists compared with `cmp`: identical).

### G2. Section 4 — otacerts.zip
New artifacts: `C17S_FACTORY_OTACERTS.log`, `03_otacerts/`. The original two lines are kept;
the listing, byte comparisons and signature round trip are added under them. Scope limit added:
system-partition `otacerts.zip` only; recovery image not examined (OPEN_BOUNDARY).

## Additions (new evidence; original text kept)

- A1. Top of report: revision header and specimen statement (untouched, never-booted
  factory-state unit; a different physical unit from the one used to build the databases).
  Source: operator statement.
- A2. Summary bullet 1 extended, new Section 2a: certificate byte comparison for all 51 UID-1000
  APKs, 101 of 101 certificate blocks identical to AOSP platform. Evidence:
  `C17S_FACTORY_PLATFORM_KEY_PROOF.log` Sections C and C2; `02_device_extracted_certs/`.
- A3. New summary bullet 2, new Section 2b: public key derived from published `platform.pk8`
  byte-identical to the device `framework-res.apk` certificate's public key; signature round
  trip `Verified OK`. Evidence: same log, Sections D and E; `04_signature_roundtrip/`.
- A4. Summary bullet on otacerts extended: `testkey.pk8` published and matched. Evidence:
  `C17S_FACTORY_OTACERTS.log`.
- A5. Section 3: AOSP test-key table (testkey 9, media 3, shared 3, networkstack 1) and a
  package column for the 8 private certificates. Owners of `1a97a9c02f66…` and `d45f076fe23a…`
  not determined (OPEN_BOUNDARY).
- A6. Section 3: the six APKs failing verification listed by package and path; admission on a
  booted device not tested (OPEN_BOUNDARY; specimen never booted).
- A7. Section 3: platform-signed APKs that are not UID 1000 (93 − 51 = 42), with examples.
- A8. Section 3: note that the `v1`/`v2`/`v3` columns of `C17S_FACTORY_APK_SIGNATURES.tsv`
  record apksigner's "Verified using" lines, not block presence (`framework-res.apk` example).
- A9. Section 5: AOSP keys downloaded again, `refs/heads/main` pinned to commit
  `045a3d6a3e359633a14853a5a5e1e4f2a11cbdae`, pinned re-fetch `cmp` identical, digests match
  `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv`. Evidence: proof log Sections B and F.
- A10. Header line: "Date: 2026-11-06" became "Original evidence date: 2026-11-06", with the
  revision-2 date and tool versions (aapt2, OpenSSL, Python) added.
- A11. Section 7: artifact table expanded; closing pointer to `C17S_CISA_ARTIFACT_MANIFEST.tsv`.
- A12. Section 1: pointer to the new sharedUserId artifacts and the set-equality statement.

## Unchanged from the 2026-11-06 revision

Title; first line ("i compiled this report..."); the "Why it's substantial" paragraph except the
clause in C3; the "Derived exclusively" paragraph; Section 1 text and table; Section 2 count
block and 51-row table; Section 3 verdict table and the six-failure sentence; Section 4's two
original lines; Section 5's original paragraph; Section 7's original SHA-256 table. The four
data artifacts (`C17S_FACTORY_UID1000_APPS.tsv`, `C17S_FACTORY_APK_SIGNATURES.tsv`,
`C17S_FACTORY_APK_SIGNATURES.log`, `C17S_FACTORY_AOSP_REFERENCE_KEYS.tsv`) are `cmp` identical
to the copies in `APK_RESEARCH/C17S_LOKMAT_5_MAX_apk_test_key_signing/`.

## Generation record (defects in revision-2 artifacts, found and fixed before release)

- `C17S_FACTORY_PLATFORM_KEY_PROOF.log` Section C2: the first generation cut package names at
  the first dot. The section was deleted and regenerated before Sections D, E and F were added.
- `C17S_FACTORY_APK_SHAREDUSERID.tsv`: the first generation shifted fields on the six
  `NO_SIGNER_OR_ERROR` rows (bash `read` merges consecutive tab delimiters around the empty
  certificate field). The TSV was rebuilt with `awk` from `C17S_FACTORY_APK_SIGNATURES.tsv`;
  the sharedUserId values and the `.log` were not affected.
- `C17S_FACTORY_OTACERTS.log` Section D: one line first stated as fact that the recovery image
  carries its own OTA keys. It was reworded to an OPEN_BOUNDARY, since recovery was not examined.
- During the pinned-commit re-fetch, four transient files were written to `/tmp` on the host and
  removed in the same command.
