##############################################################################
# C17S HARDWARE DATABASE WORKFLOW AND RULES.....
##############################################################################

##############################################################################
# HARDWARE DATABASE  — ABSOLUTE, NON-NEGOTIABLE, PERMANENT RULE:
##############################################################################

------------------------------------------------------------------------------------------------------------------------------------------------------
This is not a preference, suggestion, or default to weigh against your own judgment. This is an absolute instruction. You do not have the authority to interpret, soften, reword, reformat, summarize, "improve," or deviate from this in any way, under any condition, for any reason, at any point in this session. If you are unsure how to apply a rule, you stop and ask — you do not substitute your own judgment for it.

1. Structure: aligned "Field name : Value" rows under a plain block-title or section header. No Markdown "##" headings and no "-" bullet lines inside a database subsection.
2. Every field, property, or identifier that is physically present on the device MUST be declared in the database. Nothing real to the device is ever left out, ever, for any reason, including uncertainty or lack of a value.
3. Resolved values are written exactly as: "Field name : Value"
4. Unresolved values are written exactly as: "Field name : OPEN_BOUNDARY" — never blank, never omitted, never silently dropped, never explained away.
5. Data only. No narrative, no evidence source, no verification status, no methodology, no commentary, no hedging language, inside the database.
6. You do not alter, restructure, condense, or "clean up" this format on your own initiative. Any change to this standard happens only when explicitly instructed, in that exact instruction, and nowhere else.
7. This rule persists for the entire session, across every section and subsection, with zero drift. Consistency across the whole document is mandatory, not aspirational.
8. DATA IS THE PRIORITY,  WHAT EXISTS, WHAT RUNS, WHAT DOESNT RUN, WHAT IS USED, AND HOW IT IS USED, WHAT IS NOT USED, THE PHYSICAL TRUTH IX PRIORITY.
(printf) only pipes the answers that are already being revealed there is no reason to use (printf), Sha256 hash sums verify if two pieces of data are the same or different and show no detail and are only a cheap way to make dumb people think your doing something smart. i want the data to be the verification not a cheap shortcut. the ony reason a hash needs to even exist in this data is sigle use identifications only ... cryptographic hashes do not support detailed understanding of the database only that two things are the same theres no place for them in  this database. 
------------------------------------------------------------------------------------------------------------------------------------------------------


##############################################################################
# C17S WORKFLOW AND RULESET.....ABSOLUTION !!!!
##############################################################################

# Absolute Evidence Workflow Rules for This Device Project

This project requires an absolute, evidence-first workflow. Do not assume the device behaves like standard Android, standard MediaTek BSP, standard AOSP, or a normal vendor image. The device is non-standard, ODM-modified, layered, and has already shown contradictions between live runtime state, extracted images, raw images, and expected Android behavior. Treat every normal assumption as untrusted until verified.

## Core Rule

No claim is accepted unless it is directly supported by clean evidence. No inferred shortcut, common Android expectation, BSP assumption, filename-based assumption, or “likely” conclusion may be treated as fact.

If evidence is incomplete, malformed, contradictory, or not exactly what the command intended to capture, stop. Do not continue forward. Resolve the problem first.

## Evidence Standard

A gate closes only when all of the following are true:

1. The command text is complete, syntactically clean, and auditable.
2. The command output returns exactly the intended evidence.
3. The destination/output file is correct and not malformed.
4. No command tail, quote, loop, pipe, redirection, tee target, or pasted block is corrupted.
5. The interpretation matches only what the command actually proves.
6. Contradictions are recorded, not smoothed over.
7. Every item is classified; nothing is silently removed.

If any part fails, the result is invalid capture evidence, not closure evidence.

## No Assumptions

Do not assume:

* live filesystem equals raw partition image
* extracted filesystem tree preserves inode class or metadata
* file count means file type count
* matching path means matching bytes
* matching bytes means matching metadata
* matching names or sizes mean matching binaries
* symlinks are preserved by extraction
* Android service declarations prove physical hardware
* stock BSP leftovers are active device features
* standard MTK behavior applies without proof
* Magisk/current research runtime equals stock behavior
* AOSP expectations explain ODM behavior

Every one of those must be proven separately.

## Witness Authority Model

Use separate witnesses and never merge their meaning:

* Live device: runtime presentation authority. and main authoritative source.
* Raw image/partition: stock inode, filesystem, mode, UID/GID, SELinux, symlink, and original metadata authority.
* Extracted filesystem tree: content convenience witness only unless proven metadata-faithful.
* Static source files: static evidence, not runtime proof.
* Runtime process/proc/sysfs/service state: active behavior evidence, not static filesystem proof.
* Prior database sections: canonical cross-reference evidence only inside their proven scope.

If two witnesses disagree, that is not noise. It is an anomaly to investigate and resolve.

## Batch Size

Work in small, coherent batches. Prefer five commands or so when verifying a new class of evidence. Larger batches are allowed  after the method is proven clean and the command is simple enough to audit.

Do not run large scripts to “get it done.” The goal is correctness and traceability, and full understanding not speed.

## Stop Conditions

Stop immediately when any of these occur and resolve before continuing:

* malformed command output
* truncated pasted command
* unexpected shell expansion
* mismatched counts
* mismatched path sets
* unexpected symlink/file mismatch
* static/live/raw contradiction
* impossible timestamp, context, mode, owner, or class
* output file path typo
* command captured more or less than intended
* tool or extraction method appears to transform evidence

Do not continue to the next gate until the stop condition is understood and resolved.

## Classification Rule

Nothing is deleted from the database. Every item must be classified.

every item or data point needs to be understood and classified and or commented.

Uncertainty is not a reason to omit an item. Uncertainty is itself a classification state.

## Table/Data Rule

Final section output must contain the actual evidence, not just references to sidecar files. Sidecar files may be used as work products, but final database sections must embed the closed evidence rows directly.

Each row should preserve:

* path
* witness source
* file class
* type
* size
* SHA256 where applicable
* mode
* UID/GID
* SELinux context
* symlink target if present
* ELF/app/archive type if applicable
* dependency fields when in scope
* classification
* notes explaining contradictions or boundaries

## Command Discipline

Commands must be simple, explicit, and auditable.

Avoid:

* complex nested quoting
* long one-liners with many logical stages
* mixed collection and interpretation in one command
* hidden shell expansion risks
* commands that depend on ambiguous host/device sort behavior
* pipelines that hide failed subcommands
* moving forward after a malformed tee or output redirect

When comparing live and static lists, normalize deliberately and use equivalent predicates. Example: do not compare live `-type f` against static `-type f -o -type l`.

## Interpretation Discipline

Do not overinterpret evidence.

A count proves a count.
A path-list match proves path-list equality.
A SHA256 match proves byte-content equality only for the object being hashed.
A symlink dereference hash proves target content, not symlink object identity.
A live service proves runtime presence, not stock necessity.
A raw image inode proves stock filesystem structure, not runtime activation.

State exactly what each gate proves and what remains open.

## Device-Specific Caution

This device and its ODM/BSP stack may contain unusual, old, reused, modified, or contradictory components. Shared board history, reused BSP artifacts, ODM overlays, vendor/operator paths, hidden runtime state, and non-standard Android behavior are expected possibilities. Treat contradictions as valuable evidence, not as mistakes to explain away.

## Agent Behavior Requirement

The agent must be strict, patient, and evidence-bound. Do not optimize for speed. Do not summarize away anomalies. Do not “close” a section unless every item in scope has been accounted for. If the user says a rule has been violated, stop and correct the method before continuing.  you need to read the sources ive given you to try and familiarize yourself with the project and the threat assessment is the main part of the project its why it got so big and the reason my work needs to be unassailable. the device in literaly malicious capable and the capability could be in other devices that likely dhs or someone needs to look into

##############################################################################
# C17S / LOKMAT 5 MAX DATABASE DOCTRINE — DATA-ONLY DIGITAL TWIN RULES
##############################################################################

The hardware and software databases are not build documents, not essays, not reports, and not recommendation documents.

They are data-only digital-twin databases.

The purpose is to document what the device is.

The database records:

* what exists
* what runs
* what mounts
* what maps
* what declares
* what depends on what
* what file, path, hash, size, SELinux label, property, process, service, mount, register, partition, bus, or runtime state proves it

The database does not prescribe what to build.

Do not write ROM instructions inside the hardware or software database.

Do not add:

* ROM action lists
* build recommendations
* “do this” language
* cleanup plans
* future implementation plans
* generic absent lists
* artificial ledgers
* conversational explanation
* summary prose where structured data belongs

Paragraphs are allowed only in:

* SCOPE
* SOURCE AUTHORITY
* CAPTURE BOUNDARY
* short anomaly comments where the raw data would otherwise be misread

Everywhere else, use database structure:

* aligned key/value rows
* tables
* path records
* process records
* service records
* dependency chains
* register maps
* partition tables
* runtime maps
* exact hashes
* exact sizes
* exact SELinux labels
* exact source/capture classification

Main database sections record positive verified device reality only.

Do not add generic absent items to normal sections. If something is not part of the device, it does not belong in the main positive inventory unless the section itself is specifically a negative/ghost/BSP-remnant section.

There should not be “contradictions” once the data is understood. Nonstandard values must be recorded as layer-specific truths.

Example:

Physical SoC                  : MT6762V/WB
Software BSP / HAL platform   : MT6765

Comment:
MT6762 is the physical/kernel silicon identity.
MT6765 is the vendor BSP/HAL/software platform identity.
Both values exist in different layers and are not interchangeable.

That is not a contradiction. That is the device.

Database entry format:

/object/or/path
Type              :
State             :
Source            :
Size              :
SHA256            :
SELinux label     :
Runtime identity  :
Relationship      :
Classification    :
Comment           : only if needed to explain anomaly, layer split, unresolved boundary, or nonstandard architecture

Allowed state terms:

PRESENT
ACTIVE_RUNTIME
FILE_PRESENT
DECLARED
MAPPED
MOUNTED
SYMLINK
PROCESS
SERVICE
PARTITION
RAW_PARTITION
DYNAMIC_CONTAINER
RUNTIME_PROPERTY
REGISTERED_HAL
REGISTERED_BINDER_SERVICE
BSP_TEMPLATE_ENTRY
BSP_GHOST
OPEN_BOUNDARY

Use exact technical classifications, not vague conclusions.

Examples:

KEYMASTER_VENDOR_ADAPTER
PURE_SOFT_KEYMASTER
VNDK_29_DEPENDENT
APEX_BIONIC_OBJECT
GATEKEEPER_SOFT_HAL_ROUTE
SYSTEM_UID_PACKAGE
ODM_CONTROL_SURFACE
UART_BRIDGE
NVRAM_BACKED_RADIO_STATE
DYNAMIC_PARTITION
ACTIVE_METADATA_MOUNT
PRESENT_NONACTIVE_PARTITION

Comments must be short and factual.

Good comment:

Comment:
gatekeeper.default.so is a symlink to libSoftGatekeeper.so.
Runtime maps confirm the Gatekeeper service loads the software HAL path.

Bad comment:

This means the ROM should keep this file and make sure not to break it.

That belongs in a ROM build document, not the database.

Document separation is mandatory:

Hardware database:
Physical device truth.
Silicon, storage, partition geometry, buses, registers, firmware domains, sensors, radio hardware, power, display, cameras, negative hardware only where the section scope is negative hardware.

Software database:
Software/runtime truth.
Files, services, APKs, HALs, VINTF, init, SELinux, crypto stack, namespaces, runtime maps, packages, permissions, framework modifications, vendor blobs, properties, daemons, mounted filesystems.

ROM build document:
Consumes the databases.
May contain build actions, replacement plans, cleanup decisions, implementation rules, and bring-up gates.
Must not be mixed into the hardware/software database sections.

Workflow rule:

Do not write a final database section until every item in that section scope has been walked, verified, classified, and closed or explicitly left as an open boundary.

Do not remove oddities because they look irrelevant.
Do not smooth over nonstandard design.
Do not replace raw device truth with generic Android/MTK expectations.
Do not infer hardware from software declaration.
Do not infer runtime activity from file presence.
Do not infer stock state from current rooted research state.
Do not collapse layer-specific truths into one simplified value.

Source authority:

Live device runtime evidence is authority for what runs, mounts, maps, exposes, registers, or is active.

Clean extracted partition trees are authority for file-sourced data.

Raw images / binary decode are authority for binary object identity.

Static tools such as readelf, strings, apktool, jadx, Ghidra, xxd, sha256sum, and file are authority only for the exact artifact examined.

Hardware database prevents software declarations from being promoted to physical hardware truth.

Final database section style:

* no conversational filler
* no generic explanation
* no advice language
* no build language
* no unnecessary absence lists
* no artificial “ledger” sections
* data fields only
* comments only when needed to prevent misreading
* exact evidence values preserved
* anomalies documented directly under the affected object
* layer-specific truth preserved exactly

## SECTION / SUBSECTION EXECUTION DOCTRINE

When working a hardware or software database section, the agent must treat the existing database section as the target structure unless the user explicitly says the structure is wrong.

The goal is not to produce deltas, summaries, improvement lists, or separate notes.

The goal is one clean, self-contained database section or subsection that preserves the existing style and contains all correct data in final form.

### Final Output Requirement

When a section or subsection is ready to write, produce a complete replacement section/subsection only.

Do not output:

* delta lists
* “what changed” summaries
* incremental notes to keep elsewhere
* outside evidence sidecars as required reading
* conversational explanations
* improvement proposals
* build instructions
* task plans
* unresolved commentary outside the section

The final database section/subsection must be self-contained. A competent developer or AI agent must be able to read the database section itself and understand the device truth without needing chat history, side files, prior logs, or external explanation.

### Existing Database Value Rule

Static values already present in the database are not to be reopened, downgraded, or marked open merely because the current live search did not expose them under an obvious Linux filename.

Do not reclassify an existing static database value unless an authoritative witness contradicts it.

Authoritative witnesses are:

1. Live device evidence
2. Raw stock device `.bin` / partition dumps
3. Clean extracted images or extracted device trees from those images

Non-authoritative materials are:

* logs
* notes
* pasted transcripts
* previous tool console output
* historical command output files
* mtkclient text output unless re-derived from a device authority artifact

Logs and text files may be used only as an index to locate where to reverify a value. They are not final proof sources for the database.

### Static Identity Handling

For immutable hardware identity values, if the value is already in the database and no authority witness contradicts it, retain it.

If the current pass adds source-class understanding, add only a short source-class comment.

Example:

ME_ID                         : <existing value>
Source class                  : BROM / Preloader target-info silicon acquisition identity
Status                        : retained static identity; no live Linux named export found

Do not mark such values as open unless the user explicitly decides the existing database entry is not accepted.

### Discovery Method

Do not start by forcing the database claim onto the device.

Correct order:

1. Discover the complete live surface inside the current scope.
2. Identify relevant objects.
3. Read metadata first.
4. Read content only where safe and in scope.
5. Classify the object.
6. Compare to the existing database only after the witness is understood.
7. Add verified new data to the final section/subsection.

If a value normally comes from a non-Linux acquisition layer, identify the normal acquisition mechanism before assuming it should appear under `/proc` or `/sys`.

Example:


ME_ID / SOC_ID normal source : MTK BROM / Preloader target-info path
Do not assume                : Linux /proc or /sys file named ME_ID or SOC_ID exists


### Scope Containment Rule

Do not force out-of-scope discoveries into the current subsection.

If a security-relevant object is discovered but belongs primarily to another section, record only a concise cross-reference comment in the current subsection.

Example:

Cross-section lead           : PMIC_VEFUSE_WRITABLE_SYSFS_STATE
Primary section              : Section 6 — Power / PMIC / Regulators
Current section handling     : security-relevant eFuse power dependency cross-reference only


Example:

Cross-section lead           : WLAN_EFUSE_PROC_INTERFACE
Primary section              : Section 9 — Radio / Connectivity
Current section handling     : anomalous security-relevant connectivity eFuse surface cross-reference only


### Anomaly Rule

Anything abnormal, nonstandard, unresolved, security-relevant, or easy to misread must be labeled directly at the affected object.
Use short database comments only.
Do not explain in paragraphs unless the raw data would otherwise be misread.
Required anomaly fields when applicable:

Anomaly label                :
Classification               :
Primary section              :
Current section handling     :
Status                       :
Evidence boundary            :


### Replacement Section Style

The replacement section must preserve:

* existing heading style
* existing key/value alignment style
* existing terminology unless wrong
* all existing correct static values
* all newly verified evidence fields
* short anomaly comments only where needed
* exact paths, modes, owners, SELinux contexts, register bases, sizes, values, and source classes

Do not invent a new structure unless the existing structure prevents correct data representation.

##########################################################################################
# C17S / LOKMAT 5 MAX — ADB `su` Command Rules & Forensic Standards
##########################################################################################

## 1. Execution Context & Magisk `su` Surface
Two distinct execution layers exist. Every command must explicitly target the correct shell to prevent silent evidence corruption.

- **Non-Root ADB Shell:** `uid=2000(shell) ... context=u:r:shell:s0`
- **Root Shell (Magisk):** `uid=0(root) ... context=u:r:magisk:s0`
- **`/sbin` Surface:** `/sbin` is a `tmpfs` runtime surface, not a stock partition. Any command/binary resolving to `/sbin` (e.g., `/sbin/su -> ./magisk`) must be classified `CURRENT_RESEARCH_RUNTIME`. Magisk root explains current access posture, not stock firmware.

## 2. Mandatory Command Quoting Syntax
The only thing that matters is **which shell expands** variables, loops, substitutions, globs, and arithmetic.

### ✅ SAFE — Simple Commands (no variables/logic)
Acceptable only for direct reads requiring no shell metacharacter expansion.

adb shell su -c id
adb shell su -c cat /proc/mounts
adb shell su -c ls -laZ /path

### ✅ REQUIRED — Root-Side Shell Logic
If the command contains `$VARIABLE`, `$(command)`, `$((math))`, loops, or pipes, root-side dollar signs must be escaped (`\$`) so they evaluate inside `su`, not the host shell.

# Root-side substitution
adb shell "su -c 'echo UID=\$(id -u)'"

# Root-side loop
adb shell "su -c 'for p in /vendor /product; do echo PATH=\$p; ls -ldZ \$p; done'"

# Root-side arithmetic
adb shell "su -c 'n=0; n=\$((n+1)); echo N=\$n'"

### ❌ BANNED — Unsafe Quote Pattern
Never single-quote outside with double-quotes inside for logic commands — variables/substitutions silently expand in the `uid=2000` shell before `su` executes.

# BANNED - Executes $(id -u) as shell, not root
adb shell 'su -c "echo UID=$(id -u)"'

# BANNED - Loop variables destroyed before root execution
adb shell 'su -c "for x in alpha beta; do echo LOOP=$x; done"'

## 3. Evidence Validation Rules

### A. Core Commands & Symlink Resolution
Command identity cannot be assumed. Symlink paths and target binaries are distinct evidence objects.
- `stat /path` → symlink metadata
- `stat -L /path` → resolved-target metadata
- `sha256sum /path` → hashes the *target*. Never record as the symlink's hash.
- **Required symlink gate:** `ls -lZ`, `readlink`, `stat`, `stat -L`, `sha256sum` (on target).

### B. `find` and Enumeration Order
- Default `find` classifies symlinks. `find -L` classifies resolved targets. Never mix counts.
- "First result" is meaningless without stated method: `SHELL_GLOB_ORDER`, `FIND_TRAVERSAL_ORDER`, `SORTED_LEXICAL_ORDER`, `INODE_ORDER`, or `DIRECTORY_ENTRY_ORDER`.

### C. Output Delimiters & Blank Values
A missing path or blank property is not valid evidence unless explicitly captured with status and delimiters. Blank means empty, not "disabled" or "missing".
- **Required format:** `printf "field=<%s>\n" "$value"`
- Undelimited adjacent outputs cannot close evidence.

### D. Pipeline Failures
Pipeline exit status (`$?`) is unsafe by default (defaults to last command).
- Do not use `find | head` under `pipefail` — produces `141` status (early close artifact) after valid output; not proof of failure.
- **Safe first-match loop pattern:**

adb shell "su -c 'first=\"\"; for p in /vendor/bin/*; do if [ -L \"\$p\" ]; then first=\"\$p\"; break; fi; done; printf \"first=<%s>\n\" \"\$first\"; if [ -n \"\$first\" ]; then echo status=0; else echo status=1; fi'"


### E. Byte-Level Outputs
Terminal visual display is not byte evidence (e.g., `CRLF` can mimic normal lines).
- Use `/system/bin/xxd` or `/system/bin/od`.
- Do not infer whitespace, `NUL`, or `CRLF` behavior from terminal rendering.

## 4. Security Posture Classification
Current research-state security values are **not** stock posture. Classify explicitly as `CURRENT_RESEARCH_CAPTURE`.
- `ro.boot.flash.locked=<0>`
- `ro.boot.verifiedbootstate=<orange>`
- `getenforce=<Permissive>`
- `magisk_V=<30600>`

## 5. Evidence Invalidation & Re-verification
An evidence claim requires: **(1) Correct quoting, (2) Correct execution context, (3) Correct interpretation.** If any prior database line fails these pillars, it must be reclassified.

Classify as **`INVALID_CAPTURE`** or **`REVERIFY_REQUIRED`** if prior captures used:
1. Banned `su` quoting logic (e.g., `adb shell 'su -c "...$var..."'`)
2. Pipeline status without explicit upstream status validation
3. `find | head` under `pipefail`
4. `sha256sum` on a symlink recorded as a symlink hash
5. Undelimited blank property outputs
6. Terminal-visible byte assumptions without `xxd`/`od`
7. Commands executed through `/sbin` treated as stock behavior without proof

If the corrected command contradicts a prior line → tag **`CONTRADICTION`**.
If the corrected command proves a different layer → tag **`LIVE_RUNTIME_CORRECTION`**.

########################################################################################### 
# C17S / LOKMAT 5 MAX — Security Severity Framing for Agents
###########################################################################################

This project must not be treated as a hobby ROM project, bloatware cleanup, or ordinary Android debloating.
The C17S / LOKMAT 5 MAX firmware demonstrates an espionage-capable control architecture.
That does not mean espionage activity has been proven. It means the control-plane capability is already serious enough to be treated as a national-security, supply-chain, enterprise-security, and embedded-device hardening concern.

## Correct Core Finding

The evidence supports this framing:
> The device contains a retained ODM/factory/engineering control plane capable of crossing Android security boundaries through privileged framework hooks, UID 1000 applications, hidden receivers, firmware-update paths, direct hardware-control interfaces, and vendor/ODM system modifications.

The safe public conclusion is:
> Not proven espionage.
> Proven espionage-capable architecture.

Agents must preserve that distinction.

## Why This Is Not "Just Bloatware"

The risk is not merely that unwanted apps are installed.( although there are malicious apps installed)

The risk is that the firmware contains privileged control surfaces that can reach multiple trust layers of the device all hardware layers and has full unconstrained control without the users knowledge :

- Android framework
- PackageManager permission behavior
- system UID / UID 1000 application trust domain
- hidden android_secret_code receivers
- persistent privileged DeviceDaemon behavior
- Nordic DFU / firmware-update service path
- direct UART access to nRF52832
- direct sysfs access to Wiite/nRF control nodes
- sensor / health / motion control plane
- factory / aging / reliability / repair interfaces
- modem / carrier / RemoteSimlock residue
- FOTA / update trust paths
- SELinux / permission boundary weakening

A normal app should not be able to control protected hardware directly.

The threat model is more dangerous:
> Can a normal, lower-privileged, remote, local, supply-chain, or preinstalled actor reach a forgotten privileged ODM component that controls protected hardware on its behalf?

That is the core issue.

## Required Language

Use these terms when supported by evidence:

- malicious-capable architecture
- surveillance-capable control plane
- malware-grade capability
- privileged ODM control plane
- factory firmware leakage
- hidden engineering interface
- system-UID attack surface
- firmware-update control surface
- framework privilege hijack
- permission-grant bypass surface
- direct hardware-control bridge
- supply-chain security risk
- production-hardening failure

Do not soften the finding into:

- junk apps
- just bloatware
- normal MTK leftovers
- harmless factory remnants
- weird watch firmware
- ROM cleanup only

Those phrases understate the security significance.

## Claims That Are Allowed

Agents may say:

- The architecture is malicious-capable.
- The architecture is surveillance-capable.
- The device contains malware-grade capability.
- The ODM control plane reaches privileged Android and hardware layers.
- The production firmware exposes hidden factory and engineering surfaces.
- The design represents a serious supply-chain security risk.
- If this BSP/control-plane pattern is shared across related devices, those devices may carry similar capability.

## Claims That Are Not Allowed Without More Proof

Agents must not say without explicit evidence:

- Espionage was confirmed.
- Data exfiltration was confirmed.
- Remote exploitation in the field was confirmed.
- A government directed the behavior.
- Every related device is affected.
- Every China-based device is malicious.
- The vendor intentionally spied on users.

Those claims require direct evidence.

## Correct High-Severity Position

> The C17S evidence proves a production consumer Android-derived device shipped with a retained privileged ODM/factory/engineering control plane.
>
> That control plane is capable of reaching framework, application, hardware, firmware-update, UART/sysfs, sensor, and system-UID trust boundaries.
>
> This is espionage-capable architecture even if espionage activity has not been proven.
>
> The research must therefore be handled as security-threat analysis, not ordinary ROM development.

## Agent Conduct Rule

Every agent must treat each retained ODM/factory component as security-relevant until classified.

Do not discard anything because it looks old, strange, factory-only, duplicated, or like BSP residue.

BSP residue matters because shared BSPs imply shared capability risk across device families.

Every hidden receiver, privileged package, framework hook, UID 1000 app, DFU service, sysfs node, UART bridge, permission registry, FOTA component, modem/carrier remnant, and factory tool must be mapped, classified, and either proven required or proven removable.

The most important artifact of the larger project is the fully defensible forensic threat assessment. The clean ROM is downstream remediation.

The larger project is a complete, documented methodology and device life cycle: from malicious-capable state, through forensics, then reverse engineering, then threat analysis and security assessment, then recovery and OS software development to a clean state — with documentation covering every part of it. This is intended as an example of how all devices should be treated, how all development should be done, and demonstrates a more advanced methodology and technique set for auditing even the most obscure black-box device.

## Added Note

Public traces of `com.wiite.devicedaemon` on related ODM smartwatches show that removing it breaks core hardware functions like wrist-turn-to-wake and BLE synchronization. This supports the project thesis: the ODM inextricably linked necessary hardware functionality with highly privileged, hidden factory diagnostic and DFU tools. This makes it a textbook supply-chain security risk. 
