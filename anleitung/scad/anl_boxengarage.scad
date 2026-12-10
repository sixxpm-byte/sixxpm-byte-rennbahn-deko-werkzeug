include <../../modelle/boxengarage/boxengarage.scad>
include <anl_common.scad>
// Bauschritt-Szene Boxengarage (anzahl_boxen Boxen).  schritt = Bauschritt
schritt = 99;
function X(g, v = 1) = g == schritt ? v : 0;
n  = N;
hz = Hg * 0.45;                // Hubhöhe der eingesetzten Teile
pd_ = max(sc(120), 1.6);       // Pfeildicke
module f(c) color(c) render(convexity = 6) children();
for (i = [0 : n - 1]) translate([i * B + (i > 0 ? X(1, B * 0.25) * i : 0), 0, 0]) {
    if (schritt >= 1) { f(C_BODEN) boden_welt("A"); if (bodenmarkierung) f(C_MARK) boden_welt("B"); }
    if (schritt == 1 && i > 0) pfeil([-B / 2 + B * 0.2, T / 2, hb * 3], [-B / 2 + B * 0.04, T / 2, hb * 3], pd_);
}
if (schritt >= 2) translate([0, 0, X(2, hz)]) f(C_WAND) {
    for (i = [0 : 1 : n - 2]) trennwand_welt((i + 0.5) * B);
    endwand_l_welt(-B / 2); endwand_r_welt((n - 0.5) * B);
}
if (schritt == 2) for (x = concat([-B / 2, (n - 0.5) * B], [for (i = [0 : 1 : n - 2]) (i + 0.5) * B])) pfeil([x, T / 2, hz + Hg * 0.95], [x, T / 2, hz + Hg * 0.7], pd_);
lift = schritt >= 8 ? lift_max : lift_max * 0.35;
for (i = [0 : n - 1]) translate([i * B, 0, 0]) {
    if (schritt >= 3) { f(C_WAND) translate([0, 0, X(3, hz)]) rueckwand_welt(); if (schritt == 3) pfeil([0, yb0, Hg + hz * 0.9], [0, yb0, Hg + hz * 0.25], pd_); }
    if (schritt >= 4) { f(C_TOR) translate([0, 0, X(4, hz)]) tor_welt(lift); if (schritt == 4) pfeil([0, yd, Hg + hz * 0.9], [0, yd, Hg + hz * 0.25], pd_); }
    if (schritt >= 5) { translate([0, 0, X(5, hz)]) { f(C_BLENDE) blende_welt("A", box_nummer + i); f(C_SCHRIFT) blende_welt("B", box_nummer + i); }
                        if (schritt == 5) pfeil([0, yf1, Hg + hz * 0.9], [0, yf1, Hg + hz * 0.25], pd_); }
    if (schritt >= 6) { f(C_DACH) translate([0, 0, X(6, hz * 0.6)]) dach_welt(); if (schritt == 6) pfeil([0, T / 2, Hg + hz * 0.9], [0, T / 2, Hg + hz * 0.65], pd_); }
    if (schritt >= 7 && dach_gelaender) f(C_GEL) translate([0, 0, X(7, hz * 0.4)]) gelaender_welt();
}
if (schritt >= 8) for (i = [0 : n - 1]) translate([0, 0, X(8, hz * 0.3)]) zubehoer_box(i, n);
