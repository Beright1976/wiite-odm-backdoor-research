# Factory SELinux Policy Provisioning and Enforcement — Forensic Evidence Disclosure

**Affected device:** LOKMAT APPLLP 5 MAX  
**Device family:** C17S  
**Board:** WP_C17S_PIX_TFT_D4  
**Hardware platform:** MediaTek MT6762V/WB; MT6765 platform identifiers also present  
**Operating system:** Android 10, API level 29  
**Firmware security patch level:** March 2024  
**Evidence source:** Preserved factory-state firmware from the second C17S specimen  
**Investigation dates:** October 23–24, 2026  
**Analysis environment:** Ubuntu 22.04  
**Investigation method:** Offline firmware extraction, filesystem inspection, compiled SELinux policy analysis, ELF examination, and AArch64 instruction verification

## Finding

The preserved factory firmware of the LOKMAT APPLLP 5 MAX C17S contains an Android initialization executable with a verified instruction sequence that requests global SELinux permissive mode.

The executable obtains the current SELinux enforcement state through security_getenforce. When the returned value equals 1, indicating enforcing mode, the identified instruction sequence sets the first function argument to zero and calls security_setenforce.

The examined factory firmware also contains a compatible precompiled SELinux policy that declares zero individually permissive types.

The findings establish that:

- A compiled SELinux policy is supplied in the original factory vendor filesystem.
- The precompiled policy's platform and product compatibility hashes match those in the examined factory images.
- The compiled policy contains zero explicitly permissive types.
- The factory system initialization executable contains a SELinux setup dispatch path.
- That path reaches instructions requesting global SELinux permissive mode through security_setenforce(0).
- The behavior is present in firmware extracted from the preserved specimen without owner modifications.

The evidence establishes the programmed behavior of the factory firmware. It does not establish that the second specimen has executed the relevant initialization path or successfully entered permissive mode during Android startup.

## Factory Evidence Source

The investigation used previously acquired firmware images from the second C17S specimen, preserved before its first Android operating-system boot under the investigator's ownership.

The original extracted images are located under:

    ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE

Relevant source images:

| Firmware image | Location relative to factory-state directory |
|---|---|
| Boot partition | extracted_partitions/boot.bin |
| System filesystem | extracted_super/system.img |
| Vendor filesystem | extracted_super/vendor.img |
| Product filesystem | extracted_super/product.img |

All SELinux examinations described below were performed against these preserved image files or separately extracted working copies.

The original partition acquisition records and complete source-image hashes are maintained as separate acquisition evidence and are not reproduced in this section.

## Factory SELinux Policy Packaging

### Vendor Policy

The vendor SELinux directory was inspected directly within the preserved factory vendor filesystem.

**Executed command:**

    debugfs -R 'ls -p /etc/selinux' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/vendor.img

**Observed directory listing:**

    /760/040755/0/2000/.//
    /291/040755/0/2000/..//
    /761/100644/0/0/plat_pub_versioned.cil/768901/
    /762/100644/0/0/plat_sepolicy_vers.txt/5/
    /763/100644/0/0/precompiled_sepolicy/709370/
    /764/100644/0/0/precompiled_sepolicy.plat_sepolicy_and_mapping.sha256/65/
    /765/100644/0/0/precompiled_sepolicy.product_sepolicy_and_mapping.sha256/65/
    /766/100644/0/0/vendor_file_contexts/55240/
    /767/100644/0/0/vendor_hwservice_contexts/4994/
    /768/100644/0/0/vendor_mac_permissions.xml/101/
    /769/100644/0/0/vendor_property_contexts/40060/
    /770/100644/0/0/vendor_seapp_contexts/479/
    /771/100644/0/0/vendor_sepolicy.cil/763007/
    /772/100644/0/0/vndservice_contexts/127/

**Finding:** The factory vendor filesystem contains a 709,370-byte precompiled SELinux policy, vendor CIL policy, versioned platform policy, SELinux context files, and compatibility hash files.

### System Policy

**Executed command:**

    debugfs -R 'ls -p /etc/selinux' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/system.img

**Observed directory listing:**

    /841/040755/0/0/.//
    /558/040755/0/0/..//
    /842/040755/0/0/mapping//
    /847/100644/0/0/plat_file_contexts/31400/
    /848/100644/0/0/plat_hwservice_contexts/8331/
    /849/100644/0/0/plat_mac_permissions.xml/8021/
    /850/100644/0/0/plat_property_contexts/41201/
    /851/100644/0/0/plat_seapp_contexts/1696/
    /852/100644/0/0/plat_sepolicy.cil/1407471/
    /853/100644/0/0/plat_sepolicy_and_mapping.sha256/65/
    /854/100644/0/0/plat_service_contexts/20347/

**Finding:** The factory system filesystem contains the platform CIL policy, a policy mapping directory, SELinux context files, and the platform policy compatibility hash.

### Product Policy

**Executed command:**

    debugfs -R 'ls -p /etc/selinux' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/product.img

**Observed directory listing:**

    /154/040755/0/0/.//
    /133/040755/0/0/..//
    /155/100644/0/0/product_sepolicy_and_mapping.sha256/65/

**Finding:** The inspected factory product SELinux directory contains a policy compatibility hash. No separate product_sepolicy.cil file appeared in this directory listing.

## Factory Policy Compatibility Verification

The vendor precompiled policy contains compatibility hash files corresponding to the platform and product policy components.

Both hash pairs were read directly from their source filesystem images.

### Product Policy Compatibility

**Command — product filesystem:**

    debugfs -R 'cat /etc/selinux/product_sepolicy_and_mapping.sha256' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/product.img

**Observed value:**

    e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855

**Command — vendor filesystem:**

    debugfs -R 'cat /etc/selinux/precompiled_sepolicy.product_sepolicy_and_mapping.sha256' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/vendor.img

**Observed value:**

    e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855

**Result: Exact match.**

The recorded value also equals the SHA-256 digest of an empty byte sequence. The reason for that value in the factory build was not independently established.

### Platform Policy Compatibility

**Command — system filesystem:**

    debugfs -R 'cat /etc/selinux/plat_sepolicy_and_mapping.sha256' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/system.img

**Observed value:**

    d34cd1beb13f5861cec0f6f3101d57a398174ed4b1b1227e9ceffb0576ebea5d

**Command — vendor filesystem:**

    debugfs -R 'cat /etc/selinux/precompiled_sepolicy.plat_sepolicy_and_mapping.sha256' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/vendor.img

**Observed value:**

    d34cd1beb13f5861cec0f6f3101d57a398174ed4b1b1227e9ceffb0576ebea5d

**Result: Exact match.**

### Compatibility Finding

| Comparison | Result |
|---|---|
| Factory product policy hash against vendor expected product hash | MATCH |
| Factory platform policy hash against vendor expected platform hash | MATCH |

Both recorded compatibility conditions are satisfied.

These results establish compatibility between the examined factory policy components. They do not independently establish actual boot-time policy selection.

## Compiled SELinux Policy Extraction and Analysis

### Analysis Tool Identification

The investigation initially checked for sepolicy-analyze.

**Executed command:**

    type -a sepolicy-analyze

**Observed output:**

    bash: type: sepolicy-analyze: not found

The available SETools installation was then checked.

**Executed command:**

    type -a seinfo

**Observed output:**

    seinfo is /usr/bin/seinfo
    seinfo is /bin/seinfo

The installed seinfo utility was used for compiled-policy examination.

### Policy Extraction

**Executed command:**

    debugfs -R 'dump /etc/selinux/precompiled_sepolicy ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/precompiled_sepolicy' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/vendor.img

**Observed output:**

    debugfs 1.46.5 (30-Dec-2021)

No error was reported.

The extracted policy size was checked.

**Executed command:**

    stat -c '%n | %s bytes' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/precompiled_sepolicy

**Observed result:**

    ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/precompiled_sepolicy | 709370 bytes

The extracted length matches the source filesystem directory entry.

### Permissive-Type Examination

**Executed command:**

    seinfo --permissive -x ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/precompiled_sepolicy

**Observed result:**

    Permissive Types: 0

**Finding:** The factory precompiled SELinux policy contains zero types explicitly marked permissive, as reported by the installed SETools analyzer.

This result describes the policy's permissive-type declarations. It does not determine the global SELinux enforcement state.

## Factory Boot Image Examination

The investigation next examined the factory boot image to identify the initialization executables responsible for SELinux setup.

### MagiskBoot Tool Identification

Magisk v30.7 was downloaded and extracted by the investigator into:

    ACQUISITION_HOME/Downloads/Magisk-v30.7

The original downloaded APK was present as:

    ACQUISITION_HOME/Downloads/Magisk-v30.7.apk

The extracted package was searched for MagiskBoot.

**Executed command:**

    find ACQUISITION_HOME/Downloads/Magisk-v30.7 -type f -iname '*magiskboot*' -print

**Observed files:**

    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/armeabi-v7a/libmagiskboot.so
    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86/libmagiskboot.so
    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so
    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/arm64-v8a/libmagiskboot.so

The x86-64 executable was identified.

**Executed command:**

    file -L ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so

**Observed identification:**

    ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, BuildID[sha1]=90e9ca3a71435a107dcfc91cbedf3348d6da3793, stripped

Its existing permissions were examined.

**Executed command:**

    stat -c '%A %a %n' ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so

**Observed result:**

    -rw-r--r-- 644 ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so

The investigator authorized adding executable permissions.

**Command reported completed:**

    chmod +x ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so

The executable was then invoked without arguments.

**Executed command:**

    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so

MagiskBoot displayed its usage information, including the supported unpack and cpio actions.

The original APK download command and verification hash were not recorded in the supplied session transcript.

### Extraction Directory Inspection

Before unpacking the boot image, the existing temporary directory was inspected.

**Executed command:**

    ls -la ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp

At this stage, the directory contained:

| File | Size |
|---|---:|
| hwparam.json | 140 bytes |
| precompiled_sepolicy | 709,370 bytes |

No extracted boot components were present at the target filenames.

### Boot Image Unpacking

**Executed command:**

    env --chdir=ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so unpack ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_partitions/boot.bin

**Observed MagiskBoot output:**

    HEADER_VER      [2]
    KERNEL_SZ       [9246082]
    RAMDISK_SZ      [795211]
    SECOND_SZ       [0]
    RECOV_DTBO_SZ   [0]
    DTB_SZ          [89609]
    OS_VERSION      [10.0.0]
    OS_PATCH_LEVEL  [2024-03]
    PAGESIZE        [2048]
    NAME            []
    CMDLINE         [bootopt=64S3,32N2,64N2 buildvariant=user]
    CHECKSUM        [c103b04076918ebd2e6cfa3616e228328bf9f533000000000000000000000000]
    KERNEL_DTB_SZ   [89545]
    KERNEL_FMT      [gzip]
    RAMDISK_FMT     [gzip]
    VBMETA

The utility returned without reporting an error.

The extracted components were then checked.

**Executed command:**

    ls -la ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp

**Observed new components:**

| File | Size |
|---|---:|
| dtb | 89,609 bytes |
| kernel | 25,868,308 bytes |
| kernel_dtb | 89,545 bytes |
| ramdisk.cpio | 1,855,232 bytes |

The original boot image was not supplied as an output target.

### Ramdisk Directory Examination

**Executed command:**

    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so cpio ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/ramdisk.cpio "ls -r"

**Observed contents:**

    drwxr-xr-x    0    0    0 B       0:0    apex
    drwxr-xr-x    0    0    0 B       0:0    avb
    -rw-r--r--    0    0    1.03 KB   0:0    avb/q-gsi.avbpubkey
    -rw-r--r--    0    0    1.03 KB   0:0    avb/r-gsi.avbpubkey
    -rw-r--r--    0    0    1.03 KB   0:0    avb/s-gsi.avbpubkey
    drwxr-xr-x    0    0    0 B       0:0    debug_ramdisk
    drwxr-xr-x    0    0    0 B       0:0    dev
    -rw-r-----    0    0    4.17 KB   0:0    fstab.mt6762
    -rw-r-----    0    0    4.17 KB   0:0    fstab.mt6765
    -rwxr-x---    0    0    1.84 MB   0:0    init
    drwxr-xr-x    0    0    0 B       0:0    mnt
    drwxr-xr-x    0    0    0 B       0:0    proc
    drwxr-xr-x    0    0    0 B       0:0    sys

No compiled SELinux policy or CIL policy file appeared in the ramdisk listing.

### Boot-Ramdisk Init Extraction

**Executed command:**

    ACQUISITION_HOME/Downloads/Magisk-v30.7/lib/x86_64/libmagiskboot.so cpio ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/ramdisk.cpio "extract init ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/init"

**Observed output:**

    Loading cpio: [ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/ramdisk.cpio]
    Extracting entry [init] to [ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/init]
    Dumping cpio: [ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/ramdisk.cpio]

The final message indicates an archive-output operation. The extracted ramdisk is therefore treated as a working copy.

**Executed identification command:**

    file -L ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/init

**Observed identification:**

    ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, BuildID[md5/uuid]=4f7df3718d0ac0f9915af6fc844a7a5b, stripped

A search for specific policy-loading references was performed.

**Executed command:**

    grep -aobE 'precompiled_sepolicy|plat_sepolicy_and_mapping|product_sepolicy_and_mapping|/sys/fs/selinux/load|androidboot\.selinux|selinux\.permissive' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/init

No matches were returned.

The file was subsequently uploaded and examined directly.

**Verified uploaded binary properties:**

| Property | Value |
|---|---|
| Size | 1,842,080 bytes |
| Architecture | AArch64 |
| Linkage | Statically linked |
| Build ID | 4f7df3718d0ac0f9915af6fc844a7a5b |

**SHA-256:**

    57afd29669c0f481a942732f503579dba1eef27539906e70919af6bdca6ad906

Relevant strings identified in the actual executable:

| File offset | String |
|---|---|
| 0x379E | selinux_setup |
| 0xB5FF | /system/bin/init |
| 0xADC6 | system/core/init/first_stage_init.cpp |
| 0x7831 | enforcing |

These strings support the presence of staged initialization references. They do not independently prove which runtime paths execute.

## Factory System Init Identification and Extraction

The factory system filesystem was examined for its separate initialization executable.

### Filesystem Metadata

**Executed command:**

    debugfs -R 'stat /bin/init' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/system.img

**Observed output:**

    Inode: 313   Type: regular    Mode:  0755   Flags: 0x80000
    Generation: 0    Version: 0x00000000:00000000
    User:     0   Group:  2000   Project:     0   Size: 734296
    File ACL: 0
    Links: 1   Blockcount: 1440
    Fragment:  Address: 0    Number: 0    Size: 0
     ctime: 0x495c0780:00000000 -- Wed Dec 31 18:00:00 2008
     atime: 0x6ada7f0f:c3aaa25c -- Thu Oct 22 16:24:31 2026
     mtime: 0x495c0780:00000000 -- Wed Dec 31 18:00:00 2008
    crtime: 0x495c0780:00000000 -- Wed Dec 31 18:00:00 2008
    Size of extra inode fields: 32
    Extended attributes:
      security.selinux (24) = "u:object_r:init_exec:s0\000"
    EXTENTS:
    (0-179):41024-41203

This establishes the following original factory filesystem metadata:

| Property | Observed value |
|---|---|
| Source filesystem | system.img |
| Path | /bin/init |
| Inode | 313 |
| File size | 734,296 bytes |
| Permissions | 0755 |
| User / group | 0 / 2000 |
| SELinux extended attribute | u:object_r:init_exec:s0 |
| Recorded extent | 41024–41203 |

The timestamp values are retained as reported.

### System Init Extraction

**Executed command:**

    debugfs -R 'dump /bin/init ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/system_init' ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/extracted_super/system.img

**Observed output:**

    debugfs 1.46.5 (30-Dec-2021)

No extraction error was reported.

An attempt to execute the extracted file on the Ubuntu host returned:

    bash: ACQUISITION_HOME/Downloads/LOKMAT_5_MAX_C17S_RESEARCH_DRIVE/C17S_LOKMAT5MAX_FACTORY_STATE/temp/system_init: Permission denied

The executable was not successfully run. No execution was required for the subsequent static analysis.

The extracted system_init was uploaded for direct binary examination.

## Factory System Init Binary Analysis

### ELF Identification

The uploaded binary was examined at:

    /mnt/data/system_init

**Verified properties:**

| Property | Result |
|---|---|
| File size | 734,296 bytes |
| ELF class | ELF64 |
| Architecture | AArch64 |
| ELF type | DYN |
| Program interpreter | /system/bin/bootstrap/linker64 |
| Android API identification | 29 |
| GNU Build ID | 7589269b98768acb454aaed256937a87 |

**SHA-256:**

    f02c418a06e4a2220615609924b647dddacd476756e74d4221f2bfe73a08bef3

The uploaded file length matches the factory filesystem's recorded source-file length.

The complete source-to-extracted-file byte relationship can be independently verified against the preserved system image.

### SELinux Policy-Loading References

Direct inspection of the executable identified the following embedded strings:

| File offset | Exact string |
|---|---|
| 0xCCBA | selinux_setup |
| 0x140BC | /vendor/etc/selinux/precompiled_sepolicy |
| 0x140E5 | /odm/etc/selinux/precompiled_sepolicy |
| 0xB78A | /system/bin/secilc |
| 0xE17E | Loading SELinux policy from monolithic file |
| 0xDD76 | Compiling SELinux policy |
| 0x12EF9 | security_setenforce(%s) failed |
| 0xF6E0 | system/core/init/selinux.cpp |

The executable also contains references to the platform and product SELinux compatibility hash filenames.

These references establish the presence of policy-loading, compatibility-checking, compilation, and enforcement-control code within the factory executable.

The presence of both ODM and vendor precompiled-policy paths does not establish which one would be selected during an actual device boot.

## Machine-Code Evidence of Permissive-Mode Request

### Executable Address Mapping

The system_init ELF contains an executable load segment beginning at:

| Property | Value |
|---|---|
| File offset | 0x23000 |
| Link-time virtual address | 0x23000 |
| Executable segment size | 0x86BA0 |
| ELF text section start | 0x23000 |

For the instruction ranges examined here, the ELF file offsets correspond numerically to their link-time virtual addresses.

The addresses below are ELF-relative addresses, not observed runtime addresses.

### SELinux Setup Argument Dispatch

The executable contains the string selinux_setup at file offset 0xCCBA.

The following AArch64 instruction sequence references that string and performs the associated argument comparison:

| Address / file offset | Raw bytes | Instruction |
|---|---|---|
| 0x230C4 | 41 FF FF B0 | adrp x1, 0xC000 |
| 0x230C8 | 21 E8 32 91 | add x1, x1, #0xCBA |
| 0x230CC | E0 03 15 AA | mov x0, x21 |
| 0x230D0 | 94 14 02 94 | bl 0xA8320 |
| 0x230D4 | 00 05 00 34 | cbz w0, 0x23174 |
| 0x23174 | E0 03 13 AA | mov x0, x19 |
| 0x23178 | 00 20 01 94 | bl 0x6B178 |

The call at 0x230D0 resolves to the imported strcmp function.

The comparison uses the selinux_setup string. A zero return from strcmp leads to the branch target at 0x23174.

The instruction at 0x23178 then calls the function beginning at 0x6B178.

This establishes a binary control-flow connection between the SELinux setup argument dispatch and the function containing the enforcement-state instructions.

### Enforcement-State Instruction Sequence

The relevant instructions occur within the function reached by that dispatch.

| Address / file offset | Raw bytes | Instruction |
|---|---|---|
| 0x6B1E8 | FA F8 00 94 | bl 0xA95D0 |
| 0x6B1EC | 1F 04 00 71 | cmp w0, #1 |
| 0x6B1F0 | E1 00 00 54 | b.ne 0x6B20C |
| 0x6B1F4 | E0 03 1F 2A | mov w0, wzr |
| 0x6B1F8 | FA F8 00 94 | bl 0xA95E0 |
| 0x6B1FC | 80 00 00 34 | cbz w0, 0x6B20C |

The function calls resolve through the executable's procedure linkage table.

**Verified PLT targets:**

    0xA95D0    security_getenforce
    0xA95E0    security_setenforce

**Verified ELF relocation records:**

    0x00000000000ade78  R_AARCH64_JUMP_SLOT  security_getenforce
    0x00000000000ade80  R_AARCH64_JUMP_SLOT  security_setenforce

The symbol relationships are supported by the executable's ELF relocation metadata rather than decompiler-assigned names.

### Raw-Byte Verification

The instruction bytes were independently rechecked against the uploaded 734,296-byte factory system_init executable.

**Analysis command:**

    od -Ax -tx1 -v -j 438760 -N 36 /mnt/data/system_init

The decimal offset 438760 corresponds to hexadecimal file offset 0x6B1E8.

**Observed bytes:**

    06b1e8 fa f8 00 94 1f 04 00 71 e1 00 00 54 e0 03 1f 2a
    06b1f8 fa f8 00 94 80 00 00 34 a4 f4 00 94 1f 18 00 71
    06b208 0d 1e 00 54

The bytes correspond to the instruction sequence recorded above.

### Instruction Interpretation

The verified sequence performs the following operations:

- Calls security_getenforce.
- Compares the return value against 1.
- Branches past the enforcement-state change when the comparison is not equal.
- Loads zero into the first integer argument register.
- Calls security_setenforce.
- Checks the function's return value.

The decisive instructions are:

    0x6B1F4    mov w0, wzr
    0x6B1F8    bl 0xA95E0

The first instruction sets register w0 to zero.

Under the AArch64 calling convention, w0 carries the first integer argument.

The second instruction calls the PLT entry associated with security_setenforce.

The equivalent behavior of this verified sequence is:

    if (security_getenforce() == 1) {
        security_setenforce(0);
    }

This representation describes the identified machine-code behavior and is not a complete source-level reconstruction of the surrounding function.

An argument of zero to security_setenforce requests SELinux global permissive mode.

**Finding:** The preserved factory executable contains a directly verified initialization code path that requests global SELinux permissive mode when the current state is enforcing.

The executable also contains an error-handling reference for failure of security_setenforce. Successful runtime execution of the request has not been observed on the preserved second specimen.

## Relationship Between Policy Provisioning and Enforcement

The two principal findings concern different SELinux mechanisms.

**Compiled factory policy:**

    Permissive Types: 0

**Factory initialization executable:**

    mov w0, wzr
    bl  security_setenforce

The first result establishes that the examined compiled policy contains no individually permissive types.

The second establishes that the initialization executable contains a code path requesting a globally permissive enforcement state.

These findings are compatible.

Individual permissive-type declarations determine whether specified types are exempted from normal enforcement while the system otherwise enforces SELinux policy.

Global permissive mode changes the enforcement behavior for the system as a whole.

Therefore, a policy declaring zero permissive types does not establish global enforcement when the initialization executable separately requests a permissive global state.

The factory firmware contains both the policy and the enforcement-control instructions.

## Android 10 Implementation Reference

The Android 10 SELinux initialization implementation provides the reference for interpreting the policy-loading and enforcement-control interfaces used by the factory executable.

**Reference source:**

Android Open Source Project  
system/core/init/selinux.cpp  
Android 10 development branch

https://android.googlesource.com/platform/system/core/+/refs/heads/android10-dev/init/selinux.cpp

This source describes the Android initialization framework's handling of SELinux policy selection, loading, and enforcement configuration.

The source is used to establish the relevant interface behavior and implementation context.

The finding itself is based on the C17S factory executable's directly observed machine code.

The original C17S source changes or build configuration that produced the identified enforcement behavior have not been established.

## Verified Findings and Evidence Boundaries

| Finding | Supporting evidence | Status |
|---|---|---|
| Factory vendor filesystem supplies a precompiled SELinux policy | debugfs directory listing | Verified |
| Precompiled policy occupies 709,370 bytes | Filesystem entry and extracted-file size | Verified |
| Factory system contains platform CIL policy | debugfs directory listing | Verified |
| Factory vendor contains vendor CIL policy | debugfs directory listing | Verified |
| Platform compatibility hashes match | Direct hash-file contents | Verified |
| Product compatibility hashes match | Direct hash-file contents | Verified |
| Compiled policy declares zero permissive types | SETools seinfo result | Verified |
| Factory boot image contains an ARM64 init executable | MagiskBoot extraction | Verified |
| Factory system image contains /bin/init | Filesystem inode and metadata | Verified |
| Factory system init contains a selinux_setup dispatch | AArch64 instruction analysis | Verified |
| Dispatch reaches the function containing enforcement-state instructions | Control-flow target analysis | Verified |
| security_getenforce and security_setenforce are imported functions | ELF symbol and relocation records | Verified |
| Initialization code requests security_setenforce(0) when enforcing is reported | Machine-code bytes and AArch64 instruction analysis | Verified |
| The preserved second specimen has executed the permissive-mode request | No Android boot observation | Not established |
| The permissive-mode request succeeds during actual boot | No runtime observation | Not established |
| The examined vendor precompiled policy is the policy selected at runtime | ODM policy selection not fully resolved | Not established |
| Manufacturer or ODM intent behind the behavior | No source-level attribution | Not established |

## Supporting Evidence to Accompany Disclosure

The following materials are relevant to independent reproduction of the SELinux finding.

### Original Factory Firmware

- Preserved boot.bin
- Preserved system.img
- Preserved vendor.img
- Preserved product.img
- Factory partition acquisition records
- Original image sizes and cryptographic hashes

### Extracted SELinux Evidence

- Factory precompiled_sepolicy binary
- Factory plat_sepolicy.cil
- Factory vendor_sepolicy.cil
- Factory plat_pub_versioned.cil
- Factory platform and product compatibility hash files
- SELinux policy mapping files and context files
- Original SETools output

### Initialization Evidence

- Extracted boot-ramdisk init
- Extracted system_init
- Original ELF headers and program headers
- ELF dynamic symbol and relocation records
- Hexadecimal instruction bytes
- AArch64 disassembly of the SELinux setup argument dispatch
- AArch64 disassembly of the enforcement-state function
- Corresponding file offsets and function-call targets

### Reproduction and Provenance Records

- Original terminal command transcript
- Source-image extraction records
- Analysis utility identification and versions
- Hashes of the extracted executables
- Original Android 10 SELinux initialization reference source

Some supporting items are identified here for attachment and were not separately exported during this investigation. Their listing does not assert that an evidence package containing every item has already been assembled.

## Evidentiary Limitations

The preserved second specimen had not undergone an Android operating-system boot under the investigator's ownership at the time of this investigation.

Consequently:

- The observed binary instructions establish a factory-shipped mechanism for requesting global SELinux permissive mode.
- Actual execution of those instructions on the second specimen has not been observed.
- The kernel's runtime response to security_setenforce has not been observed on the second specimen.
- The selection of the examined vendor precompiled policy over any possible ODM alternative has not been fully established.
- The exact factory source code or build setting responsible for the identified behavior has not been established.
- The complete set of SELinux domain permissions and allow rules was not analyzed as part of this finding.

The existence of the relevant instructions, their imported function targets, and their connection to the SELinux setup argument-dispatch path are separately established by static binary evidence.

## Conclusion

The preserved factory Android 10 firmware of the LOKMAT APPLLP 5 MAX C17S contains a system initialization executable with a verified SELinux setup code path that requests global permissive operation.

The evidence establishes that:

1. The firmware supplies a compatible compiled SELinux policy containing zero explicitly permissive types.
2. The factory system initialization executable contains a SELinux setup argument-dispatch path.
3. The associated initialization function calls security_getenforce, compares the reported state against enforcing mode, and calls security_setenforce with a constant-zero argument when the identified condition is satisfied.
4. The relevant instructions, argument value, function targets, ELF relocations, and executable bytes were independently verified.

This behavior exists in the preserved factory firmware without requiring owner modification, root access, Magisk patching, or alteration of the SELinux policy.

**The verified finding is the presence of a factory-shipped initialization mechanism that requests global SELinux permissive mode.**

Successful execution of that mechanism and the resulting runtime enforcement state on the preserved second specimen remain separate, unverified conditions.