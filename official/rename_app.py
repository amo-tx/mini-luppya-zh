"""Localize the launcher label inside resources.arsc (UTF-16LE, equal length)."""
import os
import zipfile

WORK = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(WORK, "zh_clean.apk")
DST = os.path.join(WORK, "zh_named.apk")

KO = "미니루뺘월드!".encode("utf-16le")
ZH = "迷你露帕世界!".encode("utf-16le")
assert len(KO) == len(ZH), (len(KO), len(ZH))

count = 0
with zipfile.ZipFile(SRC, "r") as zin, zipfile.ZipFile(DST, "w") as zout:
    for item in zin.infolist():
        data = zin.read(item.filename)
        if item.filename == "resources.arsc":
            count = data.count(KO)
            data = data.replace(KO, ZH)
        zout.writestr(item, data)

print("labels replaced:", count)
print("output:", DST, os.path.getsize(DST), "bytes")
