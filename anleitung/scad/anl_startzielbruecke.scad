include <../../modelle/startzielbruecke/startzielbruecke.scad>
include <anl_common.scad>
// Bauschritt-Szene Start-Ziel-Brücke.  schritt = Bauschritt; detail 1 = Lichtereinsatz in die Tafel
schritt = 99;
detail = 0;
tafel_bild = "startziel";
function X(g) = g == schritt ? 1 : 0;
ad  = max(M(1.5), 12);
pd_ = max(M(0.12), 1.4);
module f(c) color(fhex(c)) render(convexity = 6) children();
module tr(k) let(ya = k == 0 ? y0 - 1 : y0 + T_seams[k - 1] + 0.05, yb = k == len(T_seams) ? y1 + 1 : y0 + T_seams[k] - 0.05)
    intersection() { traverse_welt(); translate([-10, ya, 0]) cube([A + 20, yb - ya, Hc + A + 10]); }
module tafel_ganz(st) {
    f(st ? farbe_tafel : farbe_werbetafel) tafel_welt(st, "A");
    f(st ? farbe_schrift : farbe_werbeschrift) tafel_welt(st, "B");
    if (st) { f(farbe_flagge) tafel_welt(st, "C"); f(farbe_lichter) lichter_welt(); }
}
// Schritt 1 (nur geteilt): Traversenhälften, Clip von unten
module schritt1() {
    for (k = [0 : len(T_seams)]) translate([0, (k == 0 ? -1 : 1) * ad * 0.5, 0]) f(farbe_traverse) tr(k);
    for (s = T_seams) { translate([A / 2, y0 + s, Hc - ad * 0.9]) rotate(90) f(farbe_traverse) clip();
                        pfeil([A / 2, y0 + s, Hc - ad * 0.7], [A / 2, y0 + s, Hc - ad * 0.1], pd_); }
}
module szene(s) {
    st = tafel_bild == "startziel";
    // 3: Türme aufstellen, Traverse aufsetzen
    if (s >= 3) for (i = [0, 1]) f(farbe_traverse) turm_welt(i);
    if (s >= 3) rein([0, 0, ad * 1.5], X(3), [A / 2, yc, Hc + A], pd_) f(farbe_traverse) traverse_welt();
    // 4: Tafel von unten in die Schellen
    if (s >= 4) rein([0, 0, -ad * 1.2], X(4), [xf, yc, Hc - gap_t - (st ? H_st : H_wt)], pd_) tafel_ganz(st);
}
if (detail == 1) {
    // Tafel von hinten mit herausgezogenem Lichtereinsatz
    rotate([90, 0, 180]) { f(farbe_tafel) tafel_lokal(true, "A"); f(farbe_schrift) tafel_lokal(true, "B"); f(farbe_flagge) tafel_lokal(true, "C");
        translate([0, 0, -ad * 0.9]) f(farbe_lichter) lichter_lokal();
        pfeil([W_s / 2, v_lc, -ad * 0.9 - T_h], [W_s / 2, v_lc, -T_h - ad * 0.1], pd_); }
}
else if (schritt == 1) schritt1();
else szene(schritt);
