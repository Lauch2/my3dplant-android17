#!/usr/bin/env python3
"""Statische Verifikation eines gebauten APKs (ohne aapt2).

Nutzung: /usr/bin/python3 verify_apk.py <apk>
Gibt einen PASS/FAIL-Block aus; Exitcode 1 bei FAIL.
"""
import sys, zipfile, struct, subprocess, logging
logging.disable(logging.CRITICAL)
from androguard.core.apk import APK
logging.disable(logging.CRITICAL)

WANT_TARGET = int(sys.argv[2]) if len(sys.argv) > 2 else 36
apk_path = sys.argv[1]
apk = APK(apk_path)
ok = True

def chk(name, cond, detail=""):
    global ok
    print(f"[{'PASS' if cond else 'FAIL'}] {name}" + (f" -> {detail}" if detail else ""))
    if not cond:
        ok = False

print(f"APK: {apk_path}")
print(f"package={apk.get_package()} versionName={apk.get_androidversion_name()} versionCode={apk.get_androidversion_code()}")
t = apk.get_target_sdk_version(); mn = apk.get_min_sdk_version()
chk("minSdk >= 24", int(mn or 0) >= 24, str(mn))
chk(f"targetSdk == {WANT_TARGET} (>=24 Pflicht fuer Install auf A15+)", int(t or 0) == WANT_TARGET, str(t))

manifest = apk.get_android_manifest_xml()
NS = "{http://schemas.android.com/apk/res/android}"
for tag, name in (("activity", "My3dPlantActivity"), ("activity", "My3dPlantSettings"),
                  ("service", "My3dPlantWallpaperService")):
    found = False
    for n in manifest.iter(tag):
        if (n.get(NS + "name") or "").endswith(name):
            found = True
            e = n.get(NS + "exported")
            want = "false" if name == "PermissionActivity" else "true"
            chk(f"{name} exported={e}", e == want, f"erwartet {want}")
    chk(f"{name} im Manifest gefunden", found)

perms = apk.get_permissions()
print("permissions:", ", ".join(sorted(perms)))
chk("kein READ_PHONE_STATE/READ_LOGS (Bugly entfernt)", not ({"android.permission.READ_PHONE_STATE", "android.permission.READ_LOGS"} & set(perms)))
chk("RECORD_AUDIO entfernt (Mikrofon-Feature deaktiviert, Variante D)", "android.permission.RECORD_AUDIO" not in perms)
chk("SET_WALLPAPER vorhanden", "android.permission.SET_WALLPAPER" in perms)

z = zipfile.ZipFile(apk_path)
names = z.namelist()
abis = sorted({n.split("/")[1] for n in names if n.startswith("lib/")})
print("ABIs:", abis)
chk("arm64-v8a enthalten", "arm64-v8a" in abis)
chk("keine mips/x86/x86_64-Alt-ABIs", not ({"mips", "mips64", "x86", "x86_64"} & set(abis)), str(abis))
chk("libBugly.so entfernt", not any("Bugly" in n for n in names))

# 16-KB-Page-Alignment: p_align (Programm-Header) der LOAD-Segmente pruefen
def p_align(data):
    cls = data[4]
    if cls == 2:  # 64-bit
        e_phoff = struct.unpack_from("<Q", data, 0x20)[0]
        e_phentsize, e_phnum = struct.unpack_from("<HH", data, 0x36)
        vals = []
        for i in range(e_phnum):
            off = e_phoff + i * e_phentsize
            p_type = struct.unpack_from("<I", data, off)[0]
            if p_type == 1:  # PT_LOAD
                vals.append(struct.unpack_from("<Q", data, off + 0x30)[0])
        return vals
    return []

aligns = {}
for n in names:
    if n.startswith("lib/arm64-v8a/") and n.endswith(".so"):
        aligns[n] = max(p_align(z.read(n)) or [0])
for n, a in aligns.items():
    chk(f"{n} 16KB-aligned (p_align 0x10000)", a >= 0x10000, hex(a))

dex_has_bugly = False
for n in names:
    if n.endswith(".dex"):
        if b"com/tencent/bugly" in z.read(n):
            dex_has_bugly = True
chk("kein Bugly-Code in dex", not dex_has_bugly)

print("\nRESULT:", "PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
