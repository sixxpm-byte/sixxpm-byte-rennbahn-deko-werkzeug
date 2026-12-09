from common import *
import re

def echo(scad, mst):
    return run(["openscad", "-o", os.path.join(W, f"szb{mst}.csg"), "-D", f"massstab={mst}", "-D", 'teil="none"', scad]).stderr

def model(mst=43):
    scad = MOD("startzielbruecke")
    A = ANL("anl_startzielbruecke")
    D = [f"massstab={mst}"]
    log = echo(scad, mst)
    m = re.search(r"in (\d+) Stück", log); nt = int(m.group(1)) if m else 1
    m = re.search(r"Durchfahrt ([\d.]+) mm", log); dfa = float(m.group(1)) if m else 0
    m = re.search(r"gesamt ([\d.]+) mm \| lichte Höhe unter Werbetafel ([\d.]+) mm, unter Start-Ziel-Tafel ([\d.]+)", log)
    hg, hw, hs = (float(m.group(1)), float(m.group(2)), float(m.group(3))) if m else (0, 0, 0)
    andere = 87 if mst == 43 else 43
    names = {"turm": "Traversenturm", "traverse": "Querträger", "verbinder": "Clips", "tafel_start": "Start-Ziel-Tafel",
             "lichter": "Lichtereinsatz Ampel", "tafel_werbung": "Werbetafel"}
    parts, _ = druck_parts(scad, D, names)
    order = list(names)
    parts.sort(key=lambda p: order.index(p["id"]) if p["id"] in order else 99)
    lage = {"turm": "aufrecht auf der Fußplatte", "traverse": "liegt auf dem Untergurt, Clip-Tasche unten",
            "verbinder": "flach", "tafel_start": "flach, Vorderseite unten, Ampelkasten oben",
            "lichter": "Platte unten, Lampen oben", "tafel_werbung": "flach, Vorderseite unten"}
    for p in parts:
        if p["id"] in lage: p["info"] = lage[p["id"]]
    pc = {p["id"]: p["count"] for p in parts}
    def P(*ids): return [(i, pc[i]) for i in ids if i in pc]
    dd = D + ['teil="none"']
    VB = "0,0,0,72,0,-58,0"
    def S(n, cam=VB, size=(1500, 1100), extra=()):
        return dict(scad=A, cam=cam, defs=dd + [f"schritt={n}"] + list(extra), size=size, auto=True)
    steps = []
    if nt > 1:
        steps.append(dict(title="Querträger zusammenstecken", parts=P("traverse", "verbinder"),
             text=["Beide Hälften mit den Mittelwürfeln aneinanderlegen.",
                   "Clip von unten in die Tasche unter dem Mittelwürfel drücken."], render=S(1, "0,0,0,62,0,-30,0")))
    steps += [
        dict(title="Startampel bestücken", parts=P("tafel_start", "lichter"),
             text=["Lichtereinsatz von hinten in den Ampelkasten der Tafel drücken,",
                   "bis die Lampen vorn in den Löchern sitzen."],
             render=dict(scad=A, cam="0,0,0,62,0,20,0", defs=dd + ["detail=1"], size=(1500, 1100), auto=True)),
        dict(title="Türme und Querträger", parts=P("turm") + ([] if nt > 1 else P("traverse")),
             text=["Türme links und rechts der Fahrbahn aufstellen (Fußplatten außen).",
                   "Querträger mit den Eckwürfeln auf die Zapfen der Türme setzen."], render=S(3)),
        dict(title="Tafel einhängen", parts=P("tafel_start", "tafel_werbung"),
             text=["Tafel mit der Schrift zur Fahrbahn von unten in die Schellen schieben.",
                   "Zum Wechseln Tafel nach unten abziehen – beide Tafeln passen."], render=S(4),
             inset=S(4, extra=['tafel_bild="werbung"'], size=(1000, 800)), inset_txt="Werbetafel"),
    ]
    extra = f"In 1:{andere} sind die Bauschritte gleich; der Querträger ist dort {'ungeteilt' if mst == 43 else 'geteilt (Clip)'}."
    return dict(
        title="Start-Ziel-Brücke mit Werbetafel", cover_note="FDM, alle Teile stützfrei",
        subtitle="Traversen-Brücke über zwei Fahrbahnen – mit Start-Ziel-Tafel und Startampel oder Werbetafel",
        scale_txt=f"1:{mst}", scad=scad, parts=parts, steps=steps,
        cover=dict(scad=scad, cam="0,0,0,74,0,-58,0", defs=D, size=(1600, 1200), auto=True),
        final_renders=[dict(scad=scad, cam="0,0,0,74,0,-58,0", defs=D + ['tafel="werbung"'], size=(1400, 1000), auto=True),
                       dict(scad=scad, cam="0,0,0,66,0,-50,0", defs=D + ['teil="explosion"'], size=(1400, 1000), auto=True)],
        material=material([f"Durchfahrt in 1:{mst}: {dfa / 10:.1f} cm zwischen den Fußplatten, lichte Höhe {hw / 10:.1f} cm (Werbetafel) bzw. {hs / 10:.1f} cm (Start-Ziel), Höhe gesamt {hg / 10:.1f} cm",
                           "Kein Zubehör, kein Kleber"]),
        druck=druck(["Alle Teile genau in der exportierten Lage drucken (siehe Druckliste)",
                     "Traverse und Türme: feine Rohre – 0,12–0,16 mm Schichthöhe, langsam (Außenwand 25–30 mm/s), Kühlung voll",
                     "Schrift, Streifen, Zielflagge und Ampelfeld sind Farbzonen (AMS/MMU) – einfarbig einfach weglassen; der Lichtereinsatz wird gesteckt",
                     "Passung im Customizer: einsatz_spiel (Tafelzungen, Lichtereinsatz), spiel (Clips, Zapfen)"]),
        system=["Türme und Querträger: Rechteckzapfen in der Kopfplatte, Loch im Eckwürfel – verdrehsicher.",
                "Die Tafel steckt mit zwei Zungen in den Schellen am vorderen Untergurt und lässt sich tauschen.",
                "Fußplatten mit Schwalbenschwanz-Taschen – passend zu den Clips des Rennbahn-Deko-Sets."],
        clip_png=CLIP_PNG,
        massstab_hinweis=hinweis("Start-Ziel-Brücke", "startzielbruecke.scad", extra, mst, bereich="1:43 und 1:87"),
        final_title="Tipps",
        final=["Im Customizer: Texte (text_links/text_rechts, werbung_links/werbung_rechts), Durchfahrtsbreite (durchfahrt_mm), Tafelbreite, Zielflagge und Ampel an/aus, alle Farben.",
               "Die Durchfahrt von 26 cm (1:43) überspannt zwei Carrera-GO!!!-Bahnen à 11,4 cm mit Reserve.",
               "Über die Taschen der Fußplatten lassen sich Leitplanken oder Zäune des Rennbahn-Deko-Sets anclipsen."])
