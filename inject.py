import lief, glob, os

app = glob.glob("ipa/Payload/*.app")[0]
binary = os.path.join(app, "Frameworks/laserx.framework/laserx")
fat = lief.MachO.parse(binary)
if fat:
    for b in fat:
        b.add_library("@executable_path/Frameworks/BrawlTap.dylib")
    fat.write(binary)
else:
    m = lief.parse(binary)
    m.add_library("@executable_path/Frameworks/BrawlTap.dylib")
    m.write(binary)
