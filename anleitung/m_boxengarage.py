from common import *
import re

def echo(scad, mst):
    return run(["openscad", "-o", os.path.join(W, f"bg{mst}.csg"), "-D", f"massstab={mst}", "-D", 'teil="none"', scad]).stderr

def model(mst=43):
    scad = MOD("boxengarage")
    A = ANL("anl_boxengarage")
    D = [f"massstab={mst}"]
    log = echo(scad, mst)
    m = re.search(r"Box ([\d.]+) × ([\d.]+) mm, Höhe ([\d.]+) mm \| Reihe aus (\d+) Boxen: ([\d.]+) mm", log)
    bb, bt, bh, nb, br = (float(m.group(1)), float(m.group(2)), float(m.group(3)), int(m.group(4)), float(m.group(5))) if m else (0, 0, 0, 3, 0)
    m = re.search(r"Verbinder-Clips: (\d+) für die Plattenfugen", log); nclip = int(m.group(1)) if m else 0
    andere = 87 if mst == 43 else 43
    names = {"boden": "Bodenplatte", "endwand_links": "Endwand links", "endwand_rechts": "Endwand rechts", "trennwand": "Trennwand",
             "rueckwand": "Rückwand", "tor": "Rolltor", "dach": "Dach", "gelaender": "Dachgeländer", "zubehoer": "Zubehör", "verbinder": "Clips"}
    for i in range(1, nb + 1): names[f"torblende_{i}"] = f"Torblende Box {i}"
    parts, _ = druck_parts(scad, D, names)
    order = list(names)
    parts.sort(key=lambda p: order.index(p["id"]) if p["id"] in order else 99)
    lage = {"boden": "flach, Markierung oben", "endwand_links": "liegend, Außenseite unten", "endwand_rechts": "liegend, Außenseite unten",
            "trennwand": "liegend", "rueckwand": "flach, Außenseite oben", "tor": "flach, Lamellen oben", "dach": "kopfüber",
            "gelaender": "flach", "zubehoer": "aufrecht", "verbinder": "flach"}
    for p in parts:
        if p["id"] in lage: p["info"] = lage[p["id"]]
        if p["id"].startswith("torblende_"): p["info"] = "flach, Schrift oben"
    pc = {p["id"]: p["count"] for p in parts}
    def P(*ids): return [(i, pc[i]) for i in ids if i in pc]
    dd = D + ['teil="none"']
    VB = "0,0,0,64,0,-32,0"
    def S(n, cam=VB): return dict(scad=A, cam=cam, defs=dd + [f"schritt={n}"], size=(1500, 1100), auto=True)
    tb = [f"torblende_{i}" for i in range(1, nb + 1)]
    steps = [
        dict(title="Bodenplatten verclipsen", parts=P("boden", "verbinder"),
             text=["Bodenplatten nebeneinanderlegen und umdrehen.", "An jeder Fuge Clips von unten in die Taschen drücken."], render=S(1)),
        dict(title="End- und Trennwände", parts=P("endwand_links", "endwand_rechts", "trennwand"),
             text=["Endwände außen in die Nuten stellen.", "Trennwände genau auf die Plattenfugen stellen."], render=S(2)),
        dict(title="Rückwände", parts=P("rueckwand"), text=["Rückwände von oben in die hinteren Nuten der Wände schieben."], render=S(3)),
        dict(title="Rolltore", parts=P("tor"), text=["Rolltore von oben in die mittleren Nuten schieben.", "Sie bleiben durch die Federzungen in jeder Höhe stehen."], render=S(4)),
        dict(title="Torblenden", parts=P(*tb), text=["Blenden mit Teamname und Boxnummer in die vorderen Nuten schieben."], render=S(5)),
        dict(title="Dächer", parts=P("dach"), text=["Dachplatten auflegen – sie halten alle Wände zusammen."], render=S(6)),
        dict(title="Dachgeländer", parts=P("gelaender"), text=["Geländer in die Löcher am vorderen Dachrand stecken."], render=S(7)),
        dict(title="Zubehör", parts=P("zubehoer"), text=["Tore hochschieben und Werkzeugwagen, Reifen, Tankanlage", "und Co. in die Boxen stellen."], render=S(8)),
    ]
    extra = f"In 1:{andere} sind die Bauschritte gleich. Die Stückzahlen gelten für {nb} Boxen."
    return dict(
        title="Boxengarage", cover_note="FDM, alle Teile stützfrei",
        subtitle=f"Modulare Boxenreihe mit Rolltoren – hier {nb} Boxen, beliebig erweiterbar",
        scale_txt=f"1:{mst}", scad=scad, parts=parts, steps=steps,
        cover=dict(scad=scad, cam="0,0,0,66,0,-32,0", defs=D, size=(1600, 1200), auto=True),
        final_renders=[dict(scad=scad, cam="0,0,0,62,0,-40,0", defs=D + ["tor_offen=[1, 0.5, 0]"], size=(1400, 1000), auto=True),
                       dict(scad=scad, cam="0,0,0,62,0,-40,0", defs=D + ['teil="explosion"'], size=(1400, 1000), auto=True)],
        material=material([f"Größe in 1:{mst}: je Box {bb / 10:.1f} × {bt / 10:.1f} cm, Höhe {bh / 10:.1f} cm; {nb} Boxen = {br / 10:.1f} cm breit",
                           "Kein Zubehör, kein Kleber"]),
        druck=druck(["Alle Teile genau in der exportierten Lage drucken: Platten flach, Wände liegend, Dach kopfüber, Endwände mit der Außenseite nach unten",
                     "Bodenmarkierung, Schrift und Fenster der Torblende sind Farbzonen (AMS/MMU) – einfarbig einfach weglassen",
                     "Passung im Customizer: spiel (Nuten, Clips), tor_klemmung (Halt der Rolltore)"]),
        system=SYSTEM_CLIP + ["Erweiterbar: Jede weitere Box braucht Bodenplatte, Rückwand, Rolltor, Torblende, Dach, Geländer und eine Trennwand."],
        clip_png=CLIP_PNG,
        massstab_hinweis=hinweis("Boxengarage", "boxengarage.scad", extra, mst, bereich="1:43 und 1:87"),
        final_title="Tipps",
        final=["Rolltore nach oben schieben – sie verschwinden ganz hinter der Blende und bleiben durch zwei Federzungen in jeder Höhe stehen.",
               "Im Customizer: Teamname, erste Boxnummer, Anzahl der Boxen, Zubehör, Fenster, Geländer und alle Farben.",
               "Die Bodenplatten haben vorn eine Schwalbenschwanz-Tasche für die Clips des Rennbahn-Deko-Sets (Boxenmauer, Barrieren)."])
