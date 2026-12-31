import lief, glob, os

app = glob.glob("ipa/Payload/*.app")[0]

def strip_libs(path):
    if not os.path.isfile(path): return
    fat = lief.MachO.parse(path)
    if fat:
        for b in fat:
            for lib in list(b.libraries):
                n = lib.name
                if "Tale" in n or "tale" in n:
                    b.remove(lib)
        fat.write(path)
    else:
        m = lief.parse(path)
        if m:
            for lib in list(m.libraries):
                n = lib.name
                if "Tale" in n or "tale" in n:
                    m.remove(lib)
            m.write(path)

strip_libs(os.path.join(app, os.path.basename(app)[:-4]))
strip_libs(os.path.join(app, "Frameworks/laserx.framework/laserx"))
