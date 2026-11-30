"""Remove the original developer signature from the localized APK before re-signing."""
import os
import zipfile

WORK = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(WORK, "zh_unsigned.apk")
DST = os.path.join(WORK, "zh_clean.apk")

DROP = {
    "META-INF/DEADLINE.SF",
    "META-INF/DEADLINE.RSA",
    "META-INF/MANIFEST.MF",
}

removed = []
with zipfile.ZipFile(SRC, "r") as zin, zipfile.ZipFile(DST, "w") as zout:
    for item in zin.infolist():
        if item.filename in DROP:
            removed.append(item.filename)
            continue
        zout.writestr(item, zin.read(item.filename))

print("removed:", removed)
print("clean apk:", DST, os.path.getsize(DST), "bytes")
