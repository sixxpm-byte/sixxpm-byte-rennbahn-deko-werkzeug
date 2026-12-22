from common import *
import anl

BILDER = os.path.join(ROOT, "ausgabe", "weihnachts_booknook", "bilder")
_render = anl.render
def _png(scad, defs, cam, size=(1500, 1100), autoview=False):   # fertige Produktbilder (Blender) direkt übernehmen
    return scad[4:] if scad.startswith("PNG:") else _render(scad, defs, cam, size, autoview)
anl.render = _png

def model(mst=43):
    scad = MOD("weihnachts_booknook")
    A = ANL("anl_weihnachts_booknook")
    D = [f"massstab={mst}"]
    parts, _ = druck_parts(scad, D, names={"girlande": "Girlande", "haus_l1": "Haus links 1 (vorne)", "haus_r1": "Haus rechts 1 (vorne)"})
    info = {"rahmen": "Schauseite oben, Schrift und Deko als Farbschicht", "boden": "Pflaster und Stellzapfen oben",
            "seite_l": "Sternenhimmel und Stifte oben", "seite_r": "Sternenhimmel und Stifte oben", "rueckwand": "Stifte für die Kulisse oben",
            "deckel": "Oberseite unten", "kulisse": "Glas (Fenster, Mond, Sterne) = erste Schichten", "girlande": "flach, je Stück eigene Länge",
            "kranz": "Zapfen oben", "baum": "stehend", "stand": "stehend", "standdach": "stehend, Schrift vorne",
            "laterne": "liegend, Fuß unten in den Boden", "schneemann": "stehend", "geschenke": "stehend"}
    for p in parts:
        p["info"] = info.get(p["id"], "Fenster = erste Schichten (transluzent)" if p["id"].startswith("haus") else "")
    pc = {p["id"]: p["count"] for p in parts}
    def P(*ids): return [(i, pc[i]) for i in ids if i in pc]
    hl = [i for i in pc if i.startswith("haus_l")]; hr = [i for i in pc if i.startswith("haus_r")]
    dd = D + ['teil="none"']
    def S(n, cam, size=(1600, 1100)):
        return dict(scad=A, cam=cam, defs=dd + [f"schritt={n}"], size=size, auto=True)
    VORNE = "0,0,0,57,0,14,0"; SCHRAEG = "0,0,0,68,0,-28,0"; HINTEN = "0,0,0,62,0,208,0"
    steps = [
        dict(title="Linke Häuserzeile", parts=P("seite_l", *hl),
             text=["Die Häuser mit den Löchern der Rückseite auf die Stifte der linken Seitenwand drücken.",
                   "Haus 1 kommt nach vorne, die Fußzapfen zeigen nach unten."],
             render=S(1, "0,0,0,70,0,35,0")),
        dict(title="Rechte Häuserzeile", parts=P("seite_r", *hr),
             text=["Genauso die Häuser der rechten Seite auf die rechte Seitenwand stecken."],
             render=S(2, "0,0,0,70,0,-35,0")),
        dict(title="Seitenwände in den Boden", full=True, parts=P("boden"),
             text=["Beide Seitenwände mit den Häusern senkrecht in die Schlitze des Bodens stecken.",
                   "Die Fußzapfen der Häuser greifen in die Taschen neben dem Pflaster."],
             render=S(3, VORNE)),
        dict(title="Kulisse und Rückwand", parts=P("kulisse", "rueckwand"),
             text=["Die Kulisse mit ihren vier Löchern auf die Stifte der Rückwand drücken.",
                   "Die Rückwand von hinten auf die Zapfen der Seitenwände und die Bodenfeder schieben."],
             render=S(4, HINTEN)),
        dict(title="Lichterkette einlegen", parts=[],
             text=["Die Draht-Lichterkette von oben in die Spalte hinter den Fassaden und der Kulisse legen.",
                   "Den Stecker unten durch die Kabelöffnung der Rückwand führen."],
             render=S(5, "0,0,0,14,0,-15,0")),
        dict(title="Baum, Stand und Zubehör", full=True, parts=P("baum", "stand", "standdach", "schneemann", "geschenke", "laterne", "kranz"),
             text=["Baum, Stand, Schneemann und Geschenke auf die Zapfen im Pflaster setzen, das Dach auf den Stand stecken.",
                   "Laternen mit dem Fuß in die Bodenlöcher, die Kränze mit den Zapfen in die Löcher der Haustüren."],
             render=S(6, VORNE)),
        dict(title="Girlanden", parts=P("girlande"),
             text=["Jede Girlande von oben zwischen die Konsolen der beiden Fassaden schieben.",
                   "Die längste Girlande gehört nach vorne."],
             render=S(7, "0,0,0,58,0,-18,0")),
        dict(title="Rahmen und Deckel", parts=P("rahmen", "deckel"),
             text=["Den Frontrahmen vorne auf die Zapfen der Seitenwände und die Bodenfeder drücken.",
                   "Den Deckel auflegen. Er lässt sich zum Justieren der Lichterkette abnehmen."],
             render=S(8, SCHRAEG)),
    ]
    sfx = f"_{mst}" if mst != 43 else ""
    return dict(
        title="Weihnachts-Book-Nook", subtitle="Beleuchtete Weihnachtsgasse fürs Bücherregal – Fachwerk, Glühweinstand, Kirche", scale_txt=f"1:{mst}",
        scad=scad, parts=parts, steps=steps,
        cover=dict(scad="PNG:" + os.path.join(BILDER, f"weihnachts_booknook_aufbau{sfx}.png"), cam="", defs=[]),
        final_renders=[dict(scad="PNG:" + os.path.join(BILDER, f"weihnachts_booknook_detail{sfx}.png"), cam="", defs=[]),
                       dict(scad="PNG:" + os.path.join(BILDER, "weihnachts_booknook_varianten.png"), cam="", defs=[])],
        material=material(["Draht-Lichterkette mit USB, warmweiß, 2–3 m (20–30 LEDs), Stecker max. 15 × 8 mm",
                           "Transluzentes Filament (Gelb oder Natur) für die Fenster, damit das Licht durchscheint"]),
        druck=druck(["Häuser, Kulisse, Seitenwände, Rückwand und Rahmen liegen flach, Schauseite oben; das Fensterglas bildet die ersten Schichten",
                     "Laternen und Girlanden liegen auf der Rückseite, Baum, Stand und Figuren stehen",
                     "Höchstens 4 Farben je Teil – mit AMS/MMU oder Werkzeugwechsler aus der 3MF drucken"]),
        system=["Alles wird gesteckt, kleben ist nicht nötig.",
                "Die Häuser sitzen auf Stiften der Seitenwände, die Kulisse auf Stiften der Rückwand. Dahinter bleibt Platz für die Lichterkette.",
                "Boden, Seitenwände, Rückwand, Rahmen und Deckel greifen mit Zapfen und Federn ineinander.",
                "Zu fest oder zu locker? Im Customizer „spiel“ ändern (Standard 0,15 mm) und nur das betroffene Teil neu drucken."],
        clip_png=None,
        massstab_hinweis=hinweis("Weihnachts-Book-Nook", "weihnachts_booknook.scad",
                                 "Gehäusegröße, Häuser, Ladenschilder, Rahmentext, Kulisse und Zubehör lassen sich ebenfalls im Customizer ändern.", mst, bereich="1:43 und 1:87"),
        final_title="Licht an!",
        final=["Lichterkette einstecken: Fenster, Mond, Sterne und Giebellichter leuchten von hinten.",
               "Im Customizer: eigener Text auf dem Rahmen, Ladenschilder, Häuserformen und Farben, Kirche, Wald oder Spiegel, Zufallszahl für neue Gassen.",
               "Zubehör lässt sich verschieben (Plätze x/y) – die Konsole warnt, wenn etwas aneinanderstößt."])
