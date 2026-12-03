#!/usr/bin/env python3
"""Extract the signing certificate(s), as raw DER bytes, from an APK's
APK Signing Block (scheme v2 / v3 / v3.1), first signer only.

Usage: python3 extract_apk_signing_cert.py <apk> <out_prefix>
Writes <out_prefix>.<scheme>.cert<N>.der and prints one TSV line per cert:
scheme, cert index, DER byte length, output path.
Layout per AOSP apksig: EOCD -> central directory offset -> 24-byte footer
(uint64 size, magic "APK Sig Block 42") -> ID-value pairs -> signers ->
signed data -> (digests, certificates)."""
import struct
import sys

IDS = {0x7109871A: "v2", 0xF05368C0: "v3", 0x1B93AD61: "v3.1"}


def lp(buf, off):
    n = struct.unpack_from("<I", buf, off)[0]
    return buf[off + 4: off + 4 + n], off + 4 + n


def main(apk, prefix):
    d = open(apk, "rb").read()
    eocd = d.rfind(b"PK\x05\x06", max(0, len(d) - 65557))
    if eocd < 0:
        sys.exit("NO_EOCD")
    cd_off = struct.unpack_from("<I", d, eocd + 16)[0]
    if d[cd_off - 16:cd_off] != b"APK Sig Block 42":
        sys.exit("NO_APK_SIGNING_BLOCK")
    size = struct.unpack_from("<Q", d, cd_off - 24)[0]
    start = cd_off - size - 8
    if struct.unpack_from("<Q", d, start)[0] != size:
        sys.exit("BLOCK_SIZE_MISMATCH")
    off, end, found = start + 8, cd_off - 24, 0
    while off < end:
        plen, pid = struct.unpack_from("<QI", d, off)
        val = d[off + 12: off + 8 + plen]
        off += 8 + plen
        if pid not in IDS:
            continue
        signers, _ = lp(val, 0)
        signer, _ = lp(signers, 0)
        signed_data, _ = lp(signer, 0)
        _, o = lp(signed_data, 0)
        certs, _ = lp(signed_data, o)
        o, i = 0, 0
        while o < len(certs):
            der, o = lp(certs, o)
            path = "%s.%s.cert%d.der" % (prefix, IDS[pid], i)
            open(path, "wb").write(der)
            print("%s\tcert%d\t%d\t%s" % (IDS[pid], i, len(der), path))
            i += 1
            found += 1
    if not found:
        sys.exit("NO_V2_V3_SIGNER_FOUND")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
