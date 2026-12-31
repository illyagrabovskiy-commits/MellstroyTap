import lief, glob, os

app = glob.glob("ipa/Payload/*.app")[0]
binary = os.path.join(app, os.path.basename(app)[:-4])
fat = lief.MachO.parse(binary)
if fat:
    for b in fat:
        b.add_library("@executable_path/BrawlTap.dylib")
    fat.write(binary)
else:
    m = lief.parse(binary)
    m.add_library("@executable_path/BrawlTap.dylib")
    m.write(binary)
