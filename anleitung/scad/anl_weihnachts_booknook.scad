// Bauschritte für den Weihnachts-Book-Nook (Szene, schritt = 1 … 8)
include <../../modelle/weihnachts_booknook/weihnachts_booknook.scad>
include <anl_common.scad>
schritt = 99;
function X(g, v = 1) = g == schritt ? v : 0;
ad = 30;                               // Hub der neuen Teile
pd_ = 2.2;                             // Pfeildicke
module ab(p, h) pfeil([p[0], p[1], p[2] + h + 18], [p[0], p[1], p[2] + h + 2], pd_);      // Pfeil nach unten über dem gehobenen Teil
// Teil aus der Teileliste in Einbaulage, um v verschoben
module T(id, v = [0, 0, 0]) for (l = LISTE) if (l[0] == id) for (k = [1 : l[3]]) for (f = l[2]) F(f[1], l[0]) translate(v) platz(l[0], l[1] > 0 ? l[1] : k, 0) geo(l[0], l[1], f[0]);
// Haus, in Hausrichtung um c (Richtung Gasse) abgehoben
module haus_c(h, c = 0, v = [0, 0, 0]) for (f = [["A", h[4]], ["B", farbe_licht], ["C", "weiss"], ["D", h[5]]]) F(f[1], "haus") translate(v) platz_haus(h) translate([0, 0, c]) haus(h, f[0]);
module zeile(sd, c = 0, v = [0, 0, 0]) for (h = HK) if (h[6] == sd) haus_c(h, c, v);
module zeile_pfeile(sd, c) for (h = HK) if (h[6] == sd) platz_haus(h) for (s = stift(h)) pfeil([s[0], s[1], c + t + 16], [s[0], s[1], t + c * 0.15], pd_);
module kraenze_c(c = 0) for (i = [0 : 1 : len(HK) - 1]) let(h = HK[i], q = kranz_pos(h)) for (f = [["A", "gruen"], ["B", "rot"]]) F(f[1], "kranz")
  platz_haus(h) multmatrix([[-1, 0, 0, q[0]], [0, 1, 0, q[1]], [0, 0, -1, 1.8 + 1.65 + c], [0, 0, 0, 1]]) kranz(f[0]);
zub = ["baum", "stand", "schneemann", "geschenke", "laterne"];
module zubehoer(z = 0) { for (id = zub) T(id, [0, 0, z]); T("standdach", [0, 0, z * 1.6]); }

if (schritt == 1) { T("seite_l"); zeile(0, ad); zeile_pfeile(0, ad); }
if (schritt == 2) { T("seite_r"); zeile(1, ad); zeile_pfeile(1, ad); }
if (schritt >= 3) {
  T("boden");
  for (s = ["seite_l", "seite_r"]) T(s, [0, 0, X(3, ad)]);
  for (sd = [0, 1]) zeile(sd, 0, [0, 0, X(3, ad)]);
  if (schritt == 3) for (x = [ov + tw / 2, W - ov - tw / 2], y = [tf + SW * 0.2, tf + SW * 0.8]) ab([x, y, tb + SH], ad);
}
if (schritt >= 4) {
  T("rueckwand", [0, X(4, ad * 1.6), 0]); T("kulisse", [0, X(4, ad * 2.4), 0]);
  if (schritt == 4) { for (p = KS) pfeil([p[0], D + ad * 2.4 - t - spk, tb + p[1]], [p[0], D + ad * 1.6 - tr - spk + 2, tb + p[1]], pd_);
    for (x = [W * 0.25, W * 0.75]) pfeil([x, D + ad * 1.6 + 16, H * 0.5], [x, D + 2, H * 0.5], pd_); }
}
LK = [for (sd = [0, 1]) for (k = [0 : 9]) let(x = sd == 0 ? ov + tw + lichtspalt / 2 : W - ov - tw - lichtspalt / 2, kk = sd == 0 ? k : 9 - k)
  [x, y0 + 8 + (y1 - y0 - 16) * kk / 9, tb + hv * (0.25 + 0.5 * ((kk % 3) / 2))]];
if (schritt == 5) { color("#2e5b2e") for (k = [0 : len(LK) - 2]) hull() { translate(LK[k]) sphere(r = 0.8, $fn = 8); translate(LK[k + 1]) sphere(r = 0.8, $fn = 8); }
  color("#ffb000") for (q = LK) translate(q) sphere(r = 3, $fn = 16); }
if (schritt >= 6) { zubehoer(X(6, ad)); kraenze_c(X(6, 14));
  if (schritt == 6) { for (p = PLATZ) ab([p[1][0], p[1][1], tb + (p[0] == "baum" ? bh : p[0] == "stand" ? st_h + M(0.7) : p[0] == "schneemann" ? sm_r * 3.4 : M(0.5))], ad * (p[0] == "stand" ? 1.6 : 1));
    for (i = [0 : 1 : laternen - 1]) ab([LP(i)[0], LP(i)[1], tb + lat_h], ad); } }
if (schritt >= 7) { T("girlande", [0, 0, X(7, ad)]); if (schritt == 7) for (i = [0 : 1 : girlanden - 1]) ab([W / 2, GY[i], tb + gv(i) + gkh], ad); }
if (schritt >= 8) { T("rahmen", [0, -X(8, ad * 1.4), 0]); T("deckel", [0, 0, X(8, ad * 1.3)]);
  if (schritt == 8) { for (x = [W * 0.2, W * 0.8]) pfeil([x, -ad * 1.4 - 14, H * 0.45], [x, -4, H * 0.45], pd_); ab([W / 2, D / 2, H], ad * 1.3); } }
