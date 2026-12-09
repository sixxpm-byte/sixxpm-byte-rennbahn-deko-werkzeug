// =====================================================================
//  START-ZIEL-BRÜCKE MIT WERBETAFEL  –  Traversen-Brücke über die Fahrbahn
//  Stil der Rennbahn-Deko-Reihe: FDM-optimiert (stützfrei), Farben je Bauteil,
//  Maßstab 1:43 / 1:87.  Offene Stahlrohr-Konstruktion wie Bühnen-/Disko-
//  Traversen (Vierpunkt-Fachwerk mit Eckwürfeln); daran hängt EINE Tafel:
//  Start-Ziel-Tafel mit Startampel oder Werbetafel – beide liegen dem Bausatz bei.
//  OpenSCAD >= 2021.01
// =====================================================================
//
//  TEILE  (teil = ...)
//    turm            Traversenturm mit Fußplatte und Kopfplatte (aufrecht)      2x
//    traverse        Querträger mit Eckwürfeln und zwei Tafel-Schellen; ab ca.
//                    21 cm Länge in der Mitte geteilt (Mittelwürfel, Clip unten)  1x (n Stücke)
//    tafel_start     Start-Ziel-Tafel: A Tafel + Ampelkasten, B Schrift/Streifen,
//                    C Zielflagge + Ampelfeld                                   1x
//    lichter         Lichtereinsatz der Startampel (von hinten eingedrückt)     1x
//    tafel_werbung   Werbetafel: A Tafel, B Schrift/Rahmen                      1x
//    verbinder       Clips (Mittelwürfel + Stecktaschen der Fußplatten)
//
//  STECKSYSTEM
//    Kopfplatte der Türme mit Rechteckzapfen, Eckwürfel der Traverse mit Loch darauf.
//    Tafel mit zwei Zungen in die Schellen am vorderen Untergurt – sie hält bei 1:43
//    zusätzlich beide Traversenhälften zusammen.  Tafeln sind gegeneinander tauschbar.
//    Fußplatten mit Stecktaschen für die Clips des Rennbahn-Deko-Sets.  Kein Kleber.
//  FARBTEILE
//    Schrift/Streifen und Zielflagge/Ampelfeld sind Farbzonen (AMS/MMU) und je ein
//    zusammenhängender Körper (Streifen laufen über die Tafelkanten auf die Rückseite,
//    Karos mit Eckbrücken).  Lichtereinsatz ist ein Steckteil.
//  DRUCK
//    Alles stützfrei: Türme aufrecht (Diagonalen 60°), Traverse auf dem Untergurt
//    liegend (Obergurt mit flacher Unterseite, flache Sprossen als kurze Brücken),
//    Tafeln mit der Vorderseite nach unten, Lichtereinsatz mit der Platte nach unten.
//  MONTAGE (Kurzfassung)
//    1. Traversenhälften mit dem Clip unter dem Mittelwürfel verbinden.
//    2. Lichtereinsatz von hinten in die Start-Ziel-Tafel drücken.
//    3. Türme aufstellen, Traverse auf die Zapfen setzen, Tafel von unten in die Schellen.
// =====================================================================

/* [Maßstab] */
massstab = 43; // [43:1/43 Drift-RC und Slotcar, 87:1/87 H0]
eigener_massstab = 50;

/* [Ausgabe] */
teil = "aufbau"; // [aufbau:Aufbau (Vorschau), explosion:Explosionsansicht, turm:Traversenturm (2x), traverse:Querträger, tafel_start:Start-Ziel-Tafel, lichter:Lichtereinsatz, tafel_werbung:Werbetafel, verbinder:Verbinder-Clips]
stueck = 0;
farbteil = "alle"; // [alle, A, B, C]

/* [Vorschau] */
// welche Tafel im Aufbau hängt (gedruckt werden beide)
tafel = "startziel"; // [startziel:Start-Ziel-Tafel, werbung:Werbetafel]

/* [Brücke] */
// lichte Breite zwischen den Fußplatten in mm bei 1:43 (2 Carrera-GO!!!-Bahnen à 114 mm + Reserve); 1:87 wird maßstäblich umgerechnet
durchfahrt_mm = 260;
// lichte Höhe unter der Werbetafel (Vorbild in Metern); unter der Start-Ziel-Tafel ist mehr Platz
lichte_hoehe_m = 5.0;
// Traverse: Achsabstand der Rohre (Vorbild in Metern)
traverse_m = 0.6;
fuss_m = 1.4;
start_tafel_hoehe_m = 1.3;
werbe_tafel_hoehe_m = 2.0;
// Tafelbreite als Anteil der Durchfahrt
tafel_anteil = 0.8; // [0.5:0.05:0.85]
zielflagge = true;
ampel = true;
text_links = "START";
text_rechts = "ZIEL";
werbung_links = "RACING";
werbung_rechts = "TEAM";
schrift_font = "Liberation Sans:style=Bold";

/* [Farben] */
farbe_traverse = "silber";    // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]
farbe_tafel    = "weiss";     // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]
farbe_schrift  = "rot";       // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]
farbe_flagge   = "schwarz";   // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]
farbe_lichter  = "rot";       // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]
farbe_werbetafel = "blau";    // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]
farbe_werbeschrift = "weiss"; // [rot, gelb, blau, hellblau, puderblau, gruen, dunkelgruen, weiss, schwarz, grau, silber, gold, orange, lila, rosa, tuerkis, braun, holz, creme, anthrazit, cyan, pink, violett, neongruen, catgelb]

/* [Druck & Passung] */
rennbahn_taschen = true;   // Stecktaschen an den Fußplatten
druckbett = 220;
rand = 5;
min_wand = 1.2;
spiel = 0.15;
verbinder_anzahl = 0;
// Luft je Seite für Tafelzungen und Lichtereinsatz (0 = sehr stramm)
einsatz_spiel = 0.05;

// =====================================================================
//  deko_grundlagen.scad  –  Bibliothek der Rennbahn-Deko-Reihe
//  Maßstab -> sc()/M(), Druckbett, Clip-Maße (cL, cw0, cw1, ch, clipd, mw, mi, spw),
//  Farbpalette FARBEN + fhex().  Erwartet VOR dem include im Modell:
//    massstab, eigener_massstab, druckbett, rand, min_wand, spiel
// =====================================================================
// =====================================================================
//  Grundlagen
// =====================================================================
$fa = 3; $fs = 0.3;
e   = 0.01;
den = massstab == 0 ? eigener_massstab : massstab;
s   = 1 / den;
function sc(mm, mn = 0) = max(mm * s, mn);
function M(m, mn = 0) = sc(m * 1000, mn);
function r2(x) = round(x * 100) / 100;
function inc(fp, g) = fp == "alle" || fp == g;
function deg(x) = x * 180 / PI;
usable = druckbett - 2 * rand;
gap = 0.1;
cl  = 0.3;

function conn_tab(d) =
    d <= 12 ? [20, 7, 12, 4] : d <= 20 ? [16, 6, 10, 3.2] : d <= 26 ? [14, 5, 9, 3] :
    d <= 36 ? [12, 4.5, 8, 2.5] : d <= 50 ? [10, 4, 7, 2] : [8, 3.2, 5.6, 1.6];
CT = conn_tab(den);
cL = CT[0]; cw0 = CT[1]; cw1 = CT[2]; ch = CT[3];
deck  = 0.8;
clipd = ch + spiel + deck;
mw  = cw1 / 2 + spiel + min_wand;
mi  = cL / 2 + 1.5;
spw = cL + 3;
b_cl = clipd + 0.4;                              // Mindestdicke für eine Clip-Tasche
r_cb = sqrt(cL * cL / 4 + cw1 * cw1 / 4) + spiel + 1.0;   // Clip-Boss-Radius

FARBEN = [["rot", "#c62828"], ["gelb", "#f9c80e"], ["blau", "#1e5bb8"], ["gruen", "#2e9d4f"], ["weiss", "#f4f4f4"],
          ["schwarz", "#222222"], ["grau", "#8a8f94"], ["silber", "#c0c4c8"], ["gold", "#d4a017"], ["orange", "#ef7d1a"],
          ["lila", "#7b3fa0"], ["rosa", "#f27fb2"], ["tuerkis", "#1fb5b0"], ["braun", "#7a4b2a"], ["holz", "#c19a6b"], ["creme", "#f3e3c3"],
          ["anthrazit", "#3a3f45"], ["cyan", "#12b5e8"], ["pink", "#e43d8f"], ["violett", "#8e3fc2"], ["neongruen", "#2ad957"],
          ["hellblau", "#5aa2dc"], ["dunkelgruen", "#1f6b3a"], ["puderblau", "#8cc8ea"], ["catgelb", "#eeb111"], ["olivgrau", "#5f6b55"],
          ["glas", "#bfe6f5"]];
function fhex(n) = let(f = [for (p = FARBEN) if (p[0] == n) p[1]]) len(f) > 0 ? f[0] : n;

// =====================================================================
//  Maße (Welt: x = Fahrtrichtung, Vorderseite der Tafel bei kleinem x zeigt zu den
//  anfahrenden Autos; y quer, Fahrbahn y = 0 .. B; z = 0 Boden; mm)
// =====================================================================
es    = einsatz_spiel;
B     = durchfahrt_mm * 43 / den;
// Rohre
d_ch  = max(M(0.05), 1.6);                       // Gurt
d_dg  = max(M(0.03), 1.2);                       // Diagonale
r_c   = d_ch / 2;
A     = max(M(traverse_m), 5) + d_ch;            // Außenmaß Traverse (quadratisch)
a_g   = A - d_ch;                                // Achsabstand der Gurte
alpha = 60;                                      // Diagonalen-Winkel zur Waagerechten
// Tafeln
H_st  = M(start_tafel_hoehe_m);
H_wt  = M(werbe_tafel_hoehe_m);
W_s   = min(B * tafel_anteil, usable);
t_s   = max(M(0.1), 2.4);
d_in  = 0.8;
l_tb  = max(M(0.15), 2.5);                       // Zungenlänge
w_t   = max(M(0.25), 3);                         // Zungenbreite
u_tg  = W_s * 0.32;                              // Zungen ± von der Mitte
gap_t = 0.1;                                     // Luft Tafel-Oberkante / Untergurt
// Höhen
Hc    = M(lichte_hoehe_m) + H_wt + gap_t;        // Unterkante Traverse
// Turm
fx    = max(M(fuss_m), A + 6);
t_f   = max(M(0.15), b_cl);
c_f   = t_f * 0.45;
t_k   = max(M(0.08), 1.6);                       // Kopfplatte
y_t0  = -fx / 2;                                 // Turmmitte links (Fußplatte y = -fx .. 0)
y_t1  = B + fx / 2;
// Traverse
y0    = y_t0 - A / 2;  y1 = y_t1 + A / 2;  Lb = y1 - y0;
yc    = B / 2;
lpx   = a_g * 0.55;  lpy = max(a_g * 0.3, 2.4);  l_p = max(M(0.2), 2.5);  c_p = min(0.5, l_p / 4);
w_b   = 1.2;                                     // Wand der Schellen
h_b   = l_tb + 1.2;
// Startampel in der Tafel
AM    = ampel;
p_l   = M(0.4);  d_l = M(0.28);
t_fp  = 1.2;  T_h = max(M(0.3), t_fp + 1.6, t_s + 0.4);  t_ip = T_h - t_fp;
r_rec = 0.4;  pm = max(M(0.04), 1.0);
W_p   = 5 * p_l + 2 * max(M(0.15), 1.6);         // Ampelfeld (Breite)

// =====================================================================
//  deko_hilfen.scad  –  Bibliothek der Rennbahn-Deko-Reihe
//  Geometrie-Hilfen, Rechteck-Teilung (split_out, seams_at, pads, clips_*),
//  Polar-Teilung runder Teile (polar_pieces, pp_druck, pp_clips), Strichzüge.
//  Erwartet: deko_grundlagen.scad; für poly()/sidec()/vtx(): N_d, ad, tc im Modell.
// =====================================================================
// =====================================================================
//  Hilfen
// =====================================================================
function pol(r, a) = [r * cos(a), r * sin(a)];
function adiff(a, b) = abs(((a - b) % 360 + 540) % 360 - 180);
function rotp(p, r) = [p[0] * cos(r) - p[1] * sin(r), p[0] * sin(r) + p[1] * cos(r)];
function bb(P) = [min([for (p = P) p[0]]), min([for (p = P) p[1]]), max([for (p = P) p[0]]), max([for (p = P) p[1]])];
module bar(p, q, w) hull() { translate(p) circle(d = w, $fn = 12); translate(q) circle(d = w, $fn = 12); }
module sbar(p, q, w) hull() { translate(p) square(w, center = true); translate(q) square(w, center = true); }
module rect2(r) translate([r[0], r[1]]) square([r[2] - r[0], r[3] - r[1]]);
module ring2(r, w) difference() { circle(r = r + w / 2, $fa = 1); circle(r = r - w / 2, $fa = 1); }
module teardrop(r) { hull() { circle(r = r); translate([r * sqrt(2) - 0.01, 0]) square(0.02, center = true); } }
// D-Profil: Abflachung bei u = +c (wird beim liegenden Druck nach unten gedreht)
module dprof(d, c) intersection() { circle(d = d); translate([-d - 1, -d - 1]) square([d + 1 + c, 2 * d + 2]); }
module bowtie_2d() polygon([[-cL / 2, -cw1 / 2], [0, -cw0 / 2], [cL / 2, -cw1 / 2], [cL / 2, cw1 / 2], [0, cw0 / 2], [-cL / 2, cw1 / 2]]);
module clip() linear_extrude(ch) bowtie_2d();
module clip_cut(rot, top, zt2) {
    rotate([0, 0, rot]) {
        if (top) translate([0, 0, zt2 - ch - spiel]) linear_extrude(ch + spiel + 1) offset(delta = spiel) bowtie_2d();
        else {
            translate([0, 0, -1]) linear_extrude(ch + spiel + 1) offset(delta = spiel) bowtie_2d();
            translate([0, 0, -1]) linear_extrude(1.3) offset(delta = spiel + 0.3) bowtie_2d();
        }
    }
}
module rb_slot() {
    w0 = cw0 / 2 + spiel; w1 = cw1 / 2 + spiel; l = cL / 2 + spiel;
    pts = [[-1, -w0], [0, -w0], [l, -w1], [l, w1], [0, w0], [-1, w0]];
    translate([0, 0, -e]) linear_extrude(ch + spiel + e) polygon(pts);
    translate([0, 0, -e]) linear_extrude(0.3 + e) offset(delta = 0.3) polygon(pts);
}
// Fachwerkträger von P nach Q (2D)
module girder(P, Q, w, c, d) {
    L = norm(Q - P); a = atan2(Q[1] - P[1], Q[0] - P[0]);
    translate(P) rotate(a) {
        if (w - 2 * c < 2.5) translate([0, -w / 2]) square([L, w]);
        else {
            translate([0, -w / 2]) square([L, c]);
            translate([0, w / 2 - c]) square([L, c]);
            n = max(2, round(L / (w - c)));
            for (k = [0 : n - 1]) let(x0 = k * L / n, x1 = (k + 1) * L / n)
                bar([x0, (k % 2 == 0 ? -1 : 1) * (w / 2 - c / 2)], [x1, (k % 2 == 0 ? 1 : -1) * (w / 2 - c / 2)], d);
            translate([0, -w / 2]) square([c * 1.5, w]);
        }
    }
}

// ---------------------------------------------------------------------
//  Rechteck-Teilung (wie hafenkran / containerbruecke)
//  info = [SX, SY, Nähte x, Nähte y, keep, von oben?, Oberkante, solids]
// ---------------------------------------------------------------------
function band_a(l, i) = i == 0 ? 0 : l[i - 1];
function band_b(l, i, S) = i >= len(l) ? S : l[i];
function rect_hit(r, k) = !(r[2] <= k[0] || r[0] >= k[2] || r[3] <= k[1] || r[1] >= k[3]);
function free(r, kp) = len([for (k = kp) if (rect_hit(r, k)) 1]) == 0;
function inside(r, S) = len(S) == 0 || len([for (q = S) if (r[0] >= q[0] - 0.01 && r[1] >= q[1] - 0.01 && r[2] <= q[2] + 0.01 && r[3] <= q[3] + 0.01) 1]) > 0;
function okc(r, kp, S) = free(r, kp) && inside(r, S);
function pick(l, sep, last = -1e9, i = 0) = i >= len(l) ? [] :
    l[i] - last >= sep ? concat([l[i]], pick(l, sep, l[i], i + 1)) : pick(l, sep, last, i + 1);
function qsort(l) = len(l) <= 1 ? l : let(p = l[floor(len(l) / 2)])
    concat(qsort([for (x = l) if (x < p) x]), [for (x = l) if (x == p) x], qsort([for (x = l) if (x > p) x]));
function cand(a, b, tot, S, ax, at) = let(ma = a <= 0 ? mw : mi, mb = b >= tot ? mw : mi)
    qsort(concat([for (v = [a + ma : 0.5 : b - mb]) v],
    [for (q = S) if (q[ax] <= at && q[ax + 2] >= at) let(c = (q[1 - ax] + q[3 - ax]) / 2) if (c >= a + ma && c <= b - mb) c]));
function clips_v(sx, a, b, kp, S, tot, sep = 16) = let(
    ok = [for (y = cand(a, b, tot, S, 0, sx)) if (okc([sx - cL / 2 - 1, y - mw, sx + cL / 2 + 1, y + mw], kp, S)) y])
    pick(ok, max(sep, 2 * mw + 2));
function clips_h(sy, a, b, kp, S, tot, sep = 16) = let(
    ok = [for (x = cand(a, b, tot, S, 1, sy)) if (okc([x - mw, sy - cL / 2 - 1, x + mw, sy + cL / 2 + 1], kp, S)) x])
    pick(ok, max(sep, 2 * mw + 2));
function SEP(info) = len(info) > 9 ? info[9] : 16;
function lsum(l, i = 0) = i >= len(l) ? 0 : l[i] + lsum(l, i + 1);
// belegte Zellen (info[8] = Belegungs-Rechtecke; fehlt es, gelten alle Zellen als belegt)
function cells(info) = let(SX = info[0], SY = info[1], xs = info[2], ys = info[3], O = len(info) > 8 ? info[8] : [])
    [for (iy = [0 : len(ys)], ix = [0 : len(xs)])
        let(r = [ix == 0 ? -1e9 : band_a(xs, ix) + gap, iy == 0 ? -1e9 : band_a(ys, iy) + gap,
                 ix == len(xs) ? 1e9 : band_b(xs, ix, SX) - gap, iy == len(ys) ? 1e9 : band_b(ys, iy, SY) - gap])
        if (len(O) == 0 || len([for (o = O) if (rect_hit(r, o)) 1]) > 0) [ix, iy]];
function n_pieces(info) = len(cells(info));
function occ(M, ox, oy) = [for (m = M) let(L = norm(m[1] - m[0]), n = max(1, ceil(L / 3)))
    for (k = [0 : n]) let(p = m[0] + k / n * (m[1] - m[0])) [p[0] - m[2] / 2 + ox, p[1] - m[2] / 2 + oy, p[0] + m[2] / 2 + ox, p[1] + m[2] / 2 + oy]];
function clip_count(info) = let(SX = info[0], SY = info[1], xs = info[2], ys = info[3], kp = info[4], S = info[7])
    lsum([for (k = [0 : 1 : len(xs) - 1], iy = [0 : len(ys)]) len(clips_v(xs[k], band_a(ys, iy), band_b(ys, iy, SY), kp, S, SY, SEP(info)))]) +
    lsum([for (k = [0 : 1 : len(ys) - 1], ix = [0 : len(xs)]) len(clips_h(ys[k], band_a(xs, ix), band_b(xs, ix, SX), kp, S, SX, SEP(info)))]);
function crosses(S, ax, at, a, b) = len(S) == 0 || len([for (q = S) if (q[ax] < at && q[ax + 2] > at && q[3 - ax] > a && q[1 - ax] < b) 1]) > 0;
function zero_seams(info) = let(SX = info[0], SY = info[1], xs = info[2], ys = info[3], kp = info[4], S = info[7])
    len([for (k = [0 : 1 : len(xs) - 1], iy = [0 : len(ys)]) let(a = band_a(ys, iy), b = band_b(ys, iy, SY))
         if (crosses(S, 0, xs[k], a, b) && len(clips_v(xs[k], a, b, kp, S, SY, SEP(info))) == 0) 1]) +
    len([for (k = [0 : 1 : len(ys) - 1], ix = [0 : len(xs)]) let(a = band_a(xs, ix), b = band_b(xs, ix, SX))
         if (crosses(S, 1, ys[k], a, b) && len(clips_h(ys[k], a, b, kp, S, SX, SEP(info))) == 0) 1]);
function bad_at(v, bads) = len([for (b = bads) if (v > b[0] && v < b[1]) 1]) > 0;
function seam_pick(t, bads, lo, hi, k = 0) =
    k > 4000 ? t :
    let(d = (k % 2 == 0 ? 1 : -1) * floor((k + 1) / 2) * 0.5, v = t + d)
    (v > lo && v < hi && !bad_at(v, bads)) ? v : seam_pick(t, bads, lo, hi, k + 1);
function seams_n(S, bads, margin, n) = [for (k = [1 : 1 : n - 1]) seam_pick(k * S / n, bads, margin, S - margin)];
function max_gap(l, S) = max([for (i = [0 : len(l)]) band_b(l, i, S) - band_a(l, i)]);
// so viele Nähte, dass jedes Stück trotz verschobener Nahtlage aufs Bett passt
function seams_at(S, bads, margin, n = 0) = let(n0 = max(1, ceil(S / usable)), nn = n == 0 ? n0 : n, l = seams_n(S, bads, margin, nn))
    (max_gap(l, S) <= usable || nn > n0 + 8) ? l : seams_at(S, bads, margin, nn + 1);
// Stoßbleche, wo eine Naht einen Stab [p, q, w] kreuzt
function pads(M, xs, ys) = concat(
    [for (m = M, x = xs) let(p = m[0], q = m[1]) if ((p[0] - x) * (q[0] - x) < 0)
        let(t = (x - p[0]) / (q[0] - p[0]), c = p + t * (q - p), h = max(m[2] / 2 / max(0.2, abs(cos(atan2(q[1] - p[1], q[0] - p[0])))), mw + 0.5))
        [x - spw / 2, c[1] - h, x + spw / 2, c[1] + h]],
    [for (m = M, y = ys) let(p = m[0], q = m[1]) if ((p[1] - y) * (q[1] - y) < 0)
        let(t = (y - p[1]) / (q[1] - p[1]), c = p + t * (q - p), h = max(m[2] / 2 / max(0.2, abs(sin(atan2(q[1] - p[1], q[0] - p[0])))), mw + 0.5))
        [c[0] - h, y - spw / 2, c[0] + h, y + spw / 2]]);
function shift_r(rs, ox, oy) = [for (r = rs) [r[0] + ox, r[1] + oy, r[2] + ox, r[3] + oy]];

module split_out(info, stk) {
    SX = info[0]; SY = info[1]; xs = info[2]; ys = info[3]; kp = info[4]; top = info[5]; zt2 = info[6]; S = info[7];
    nx = len(xs) + 1; ny = len(ys) + 1;
    C = cells(info);
    if (nx * ny == 1) children();
    else for (ci = [0 : len(C) - 1]) {
        ix = C[ci][0]; iy = C[ci][1]; idx = ci + 1;
        xa = band_a(xs, ix); xb = band_b(xs, ix, SX);
        ya = band_a(ys, iy); yb = band_b(ys, iy, SY);
        bx0 = ix == 0 ? -500 : xa + gap;  bx1 = ix == nx - 1 ? SX + 500 : xb - gap;
        by0 = iy == 0 ? -500 : ya + gap;  by1 = iy == ny - 1 ? SY + 500 : yb - gap;
        if (stk == 0 || stk == idx)
            translate(stk == 0 ? [ix * 8, iy * 8, 0] : [-xa, -ya, 0])
            difference() {
                intersection() { children(); translate([bx0, by0, -500]) cube([bx1 - bx0, by1 - by0, 1000]); }
                if (ix > 0)      for (y = clips_v(xa, ya, yb, kp, S, SY, SEP(info))) translate([xa, y, 0]) clip_cut(0, top, zt2);
                if (ix < nx - 1) for (y = clips_v(xb, ya, yb, kp, S, SY, SEP(info))) translate([xb, y, 0]) clip_cut(0, top, zt2);
                if (iy > 0)      for (x = clips_h(ya, xa, xb, kp, S, SX, SEP(info))) translate([x, ya, 0]) clip_cut(90, top, zt2);
                if (iy < ny - 1) for (x = clips_h(yb, xa, xb, kp, S, SX, SEP(info))) translate([x, yb, 0]) clip_cut(90, top, zt2);
            }
    }
}



function starts(sx, p) = len(sx) >= len(p) && len([for (i = [0 : len(p) - 1]) if (sx[i] != p[i]) 1]) == 0;
module poly(ap) rotate(ad / 2) circle(r = ap / tc, $fn = N_d);
function sidec(k) = k * ad;                     // Seitenmitte
function vtx(j) = (j + 0.5) * ad;               // Ecke
function spts(bl, bh, a0, a1) = let(N = 24) concat([for (i = [0 : N]) pol(bh, a0 + i * (a1 - a0) / N)],
                                                  bl > 0.01 ? [for (i = [0 : N]) pol(bl, a0 + i * (a1 - a0) / N)] : [[0, 0]]);
function fit_pts(P, a0, a1) = let(r0 = 90 - (a0 + a1) / 2,
        ok = [for (d = [0, 10, -10, 20, -20, 30, -30, 45, -45, 60, -60, 90]) let(b = bb([for (p = P) rotp(p, r0 + d)]))
              if (b[2] - b[0] <= usable && b[3] - b[1] <= usable) r0 + d])
    len(ok) > 0 ? ok[0] : undef;
module wedge_mask(a0, a1, R) difference() {
    polygon(concat([[0, 0]], [for (i = [0 : 36]) pol(2 * R + 10, a0 + i * (a1 - a0) / 36)]));
    for (a = [a0, a1]) rotate(a) translate([0, -gap]) square([2 * R + 20, 2 * gap]);
}
module side_frame(k, ap) rotate(sidec(k)) translate([ap, 0, 0]) children();   // x = radial, y = tangential

// =====================================================================
//  Zusatz-Hilfen
// =====================================================================
function cr(p0, p1, p2, p3, t) = 0.5 * ((2 * p1) + (-p0 + p2) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t + (-p0 + 3 * p1 - 3 * p2 + p3) * t * t * t);
function smooth(P, k = 5) = let(n = len(P)) concat([for (i = [0 : n - 2], j = [0 : k - 1])
    cr(P[max(i - 1, 0)], P[i], P[i + 1], P[min(i + 2, n - 1)], j / k)], [P[n - 1]]);
// Strichzug: Punkte [x, y, Breite], Maßstab f, Mindeststrich wmin
module stroke(P, f = 1, wmin = 0) for (i = [0 : len(P) - 2]) hull() {
    translate([P[i][0] * f, P[i][1] * f]) circle(d = max(P[i][2] * f, wmin), $fn = 16);
    translate([P[i + 1][0] * f, P[i + 1][1] * f]) circle(d = max(P[i + 1][2] * f, wmin), $fn = 16);
}
// Kanäle mit 45°-Giebel (Hohlräume, unten offen): Breite x0..x1, Höhe h, Stegbreite w
module gables_2d(x0, x1, h, w) {
    W = x1 - x0; n = max(1, ceil(W / (2 * max(h, 0.5))));
    hw = W / n / 2 - w / 2;
    if (hw > 0.6) for (j = [0 : n - 1]) let(c = x0 + (j + 0.5) * W / n)
        polygon([[c - hw, -1], [c + hw, -1], [c + hw, 0], [c, hw], [c - hw, 0]]);
}
module cyc() multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();   // (x,y,z) -> (z,x,y)
module poly12(ap) rotate(am / 2) circle(r = ap / tcm, $fn = N_m);

// ---------------------------------------------------------------------
//  Polar-Teilung runder Teile: Stück = [r0, r1, a0, a1, innen?, außen?]
// ---------------------------------------------------------------------
NLIST = [1, 2, 4, 8, 16, 32, 48, 64, 96, 128];
function pp_fit(p) = (p[3] - p[2] >= 359.9) ? (2 * p[1] <= usable ? 0 : undef) : fit_pts(spts(p[0], p[1], p[2], p[3]), p[2], p[3]);
function pp_ring(r0, r1, ab, ci, co, n) = n == 1 ? [[r0, r1, ab, ab + 360, ci, co]]
    : [for (j = [0 : n - 1]) [r0, r1, ab + j * 360 / n, ab + (j + 1) * 360 / n, ci, co]];
function pp_ok(P) = len([for (p = P) if (pp_fit(p) == undef) 1]) == 0;
function pp_band(r0, r1, ab, ci, co, i = 0) = let(P = pp_ring(r0, r1, ab, ci, co, NLIST[i]))
    (pp_ok(P) || i >= len(NLIST) - 1) ? P : pp_band(r0, r1, ab, ci, co, i + 1);
function polar_pieces(Ri, Ro, ab) =
    let(wedges = Ri < 0.01 ? [for (n = [1, 2, 4]) let(P = pp_ring(0, Ro, ab, false, false, n)) if (pp_ok(P)) P] : [])
    len(wedges) > 0 ? wedges[0] :
    let(Rc = Ri < 0.01 ? min(usable / 2 - 2, Ro) : Ri,
        nb = max(1, ceil((Ro - Rc) / (usable * 0.75))),
        B = [for (b = [0 : nb - 1]) [Rc + b * (Ro - Rc) / nb, Rc + (b + 1) * (Ro - Rc) / nb]])
    concat(Ri < 0.01 ? [[0, Rc, 0, 360, false, true]] : [],
           [for (b = [0 : nb - 1]) each pp_band(B[b][0], B[b][1], ab, Ri < 0.01 || b > 0, b < nb - 1)]);
module pp_mask(p, R) difference() {
    intersection() {
        circle(r = p[5] ? p[1] - gap : R + 50, $fa = 1);
        if (p[3] - p[2] < 359.9) polygon(concat([[0, 0]], [for (i = [0 : 36]) pol(2 * R + 100, p[2] + i * (p[3] - p[2]) / 36)]));
    }
    if (p[4]) circle(r = p[0] + gap, $fa = 1);
    if (p[3] - p[2] < 359.9) for (a = [p[2], p[3]]) rotate(a) translate([0, -gap]) square([2 * R + 100, 2 * gap]);
}
function pp_seams(P) = [for (p = P) if (p[3] - p[2] < 359.9) p[2]];
// Clip-Lagen [x, y, Drehung] entlang der radialen und der Kreis-Nähte
function pp_clips(P, rmin, rmax, sp = 40) = let(SE = pp_seams(P)) concat(
    [for (p = P) if (p[3] - p[2] < 359.9) let(r0 = max(p[0], rmin) + mi, r1 = min(p[1], rmax) - mw, n = r1 < r0 ? 0 : floor((r1 - r0) / sp) + 1)
        for (k = [0 : 1 : n - 1]) concat(pol(n == 1 ? (r0 + r1) / 2 : r0 + k * (r1 - r0) / (n - 1), p[2]), [p[2] + 90])],
    [for (p = P) if (p[4] && p[0] > rmin + mw && p[0] < rmax - mw) let(L = (p[3] - p[2]) * PI / 180 * p[0], n = max(1, round(L / sp)))
        for (k = [0 : n - 1]) let(a = p[2] + (k + 0.5) * (p[3] - p[2]) / n)
        if (min(concat([999], [for (sa = SE) adiff(a, sa) * PI / 180 * p[0]])) > spw + 1) concat(pol(p[0], a), [a])]);
function pp_rot(p) = let(r = pp_fit(p)) r == undef ? 90 - (p[2] + p[3]) / 2 : r;
function pp_bb(p, rot, flip) = (p[3] - p[2] >= 359.9) ? [-p[1], -p[1], p[1], p[1]] :
    bb([for (q = spts(p[0], p[1], p[2], p[3])) let(v = rotp(q, rot)) flip ? [v[0], -v[1]] : v]);
// Druck eines polar geteilten Teils: children() = Weltgeometrie zwischen zb und zt
module pp_druck(P, stk, R, zb, zt, flip = false) {
    for (i = [0 : len(P) - 1]) if (stk == 0 || stk == i + 1) {
        p = P[i]; r = pp_rot(p); b = pp_bb(p, r, flip);
        translate([(stk == 0 ? (i % 4) * (usable + 10) : 0) - b[0], (stk == 0 ? floor(i / 4) * (usable + 10) : 0) - b[1], flip ? zt : -zb])
            rotate([flip ? 180 : 0, 0, 0]) rotate([0, 0, r])
            intersection() { children(); translate([0, 0, zb - 1]) linear_extrude(zt - zb + 2) pp_mask(p, R); }
    }
}
function near(p, L, d) = len([for (q = L) if (norm([p[0] - q[0], p[1] - q[1]]) < d) 1]) > 0;

// ---- Ausgabe-Hilfen ----
module druck(t, n, fp, f, m) if (m > 0) echo(str("DRUCK|", t, "|", n, "|", fp, "|", f, "|", m));
module farben_echo() for (f = FARBEN) echo(str("FARBE|", f[0], "|", f[1]));
module mass_echo(x, y, z) echo(str("MASS|", r2(x), "|", r2(y), "|", r2(z)));
// Vorschau: Farbe aus FARBEN, render() damit OpenCSG mehrfarbige Teile richtig zeigt
module vorschau_farbe(f) color(fhex(f)) render(convexity = 6) children();
// Clip-Platten: n Clips, stk = 0 alle Platten, sonst Platte stk
module verbinder_platten(n, stk) {
    px = floor((usable + 3) / (cL + 3)); py = floor((usable + 3) / (cw1 + 3));
    npl = ceil(n / (px * py));
    for (pl = [0 : npl - 1]) if (stk == 0 || stk == pl + 1)
        translate(stk == 0 ? [pl * (usable + 10), 0, 0] : [0, 0, 0])
        for (i = [pl * px * py : min(n, (pl + 1) * px * py) - 1]) let(j = i - pl * px * py)
            translate([(j % px) * (cL + 3), floor(j / px) * (cw1 + 3), 0]) clip();
}

// =====================================================================
//  Hilfen
// =====================================================================
module bunt(f) color(fhex(f)) render(convexity = 6) children();
module rohr(p, q, d) hull() { translate(p) sphere(d = d, $fn = 10); translate(q) sphere(d = d, $fn = 10); }
// Rohr entlang y mit flacher Unterseite (für Brücken im Druck)
module dprofil(d) intersection() { circle(d = d, $fn = 16); translate([-d, -d]) square([2 * d, d + 0.175 * d]); }
module rohr_y(x, z, ya, yb, d) translate([x, ya, z]) rotate([-90, 0, 0]) linear_extrude(yb - ya) dprofil(d);

// =====================================================================
//  Traversenturm (Welt: links, Mitte y_t0; rechts um 180° gedreht)
// =====================================================================
function zz(z0, z1) = let(n = max(1, ceil((z1 - z0) / (a_g * tan(alpha))))) [for (i = [0 : n]) z0 + i * (z1 - z0) / n];
module turm_links() let(xa = r_c, xb = A - r_c, ya = y_t0 - a_g / 2, yb = y_t0 + a_g / 2,
                         P = [[xa, ya], [xb, ya], [xb, yb], [xa, yb]], z0 = t_f, z1 = Hc - t_k, Z = zz(z0, z1)) difference() {
    union() {
        // Fußplatte mit Fase
        hull() { translate([A / 2 - fx / 2, -fx, 0]) cube([fx, fx, 0.01]);
                 translate([A / 2 - fx / 2 + c_f, -fx + c_f, 0]) cube([fx - 2 * c_f, fx - 2 * c_f, t_f]); }
        // Sockel und Kopfplatte
        translate([0, y_t0 - A / 2, t_f - 0.01]) cube([A, A, max(M(0.08), 1.0)]);
        translate([0, y_t0 - A / 2, Hc - t_k]) cube([A, A, t_k]);
        // Gurte
        for (p = P) translate([p[0], p[1], z0 - 0.01]) cylinder(d = d_ch, h = z1 - z0 + 0.02, $fn = 16);
        // Diagonalen: Zickzack in jeder Seite
        for (k = [0 : 3]) let(p = P[k], q = P[(k + 1) % 4]) for (i = [0 : len(Z) - 2])
            rohr([(i + k) % 2 == 0 ? p[0] : q[0], (i + k) % 2 == 0 ? p[1] : q[1], Z[i]],
                 [(i + k) % 2 == 0 ? q[0] : p[0], (i + k) % 2 == 0 ? q[1] : p[1], Z[i + 1]], d_dg);
        // Zapfen oben (Fase 45°)
        translate([A / 2, y_t0, Hc - 0.01]) hull() {
            translate([-lpx / 2, -lpy / 2, 0]) cube([lpx, lpy, l_p - c_p]);
            translate([-lpx / 2 + c_p, -lpy / 2 + c_p, 0]) cube([lpx - 2 * c_p, lpy - 2 * c_p, l_p]);
        }
    }
    if (rennbahn_taschen) { translate([A / 2 - fx / 2, -fx / 2, 0]) rb_slot(); translate([A / 2 + fx / 2, -fx / 2, 0]) rotate(180) rb_slot(); }
}
module turm_welt(i) if (i == 0) turm_links(); else translate([A / 2, yc, 0]) rotate(180) translate([-A / 2, -yc, 0]) turm_links();
module turm_druck() translate([fx / 2 - A / 2, fx, 0]) turm_links();

// =====================================================================
//  Querträger (Welt: x 0..A, z Hc..Hc+A, y y0..y1)
// =====================================================================
T_seams = Lb > usable ? seams_at(Lb, [], mi + 2) : [];
spw2  = max(spw, A * 0.8);                       // Mittelwürfel (Länge)
// feste Blöcke [ya, yb]: Eckwürfel und Mittelwürfel
BLK = concat([[y0, y0 + A]], [for (s = T_seams) [y0 + s - spw2 / 2, y0 + s + spw2 / 2]], [[y1 - A, y1]]);
SEG = [for (i = [0 : len(BLK) - 2]) [BLK[i][1], BLK[i + 1][0]]];
zb    = Hc + 0.75 * r_c;                         // Untergurt (unten abgeflacht)
zt    = Hc + A - r_c;                            // Obergurt
xf    = r_c;  xh = A - r_c;
s_dg  = 2 * (zt - zb) / tan(alpha);
function knoten(sg) = let(n = max(1, ceil((sg[1] - sg[0]) / s_dg))) [for (i = [0 : n]) sg[0] + i * (sg[1] - sg[0]) / n];
module traverse_welt() difference() {
    intersection() {
        union() {
            for (b = BLK) translate([0, b[0], Hc]) cube([A, b[1] - b[0], A]);
            // Gurte
            for (x = [xf, xh]) { translate([x, y0, zb]) rotate([-90, 0, 0]) cylinder(d = d_ch, h = Lb, $fn = 16); rohr_y(x, zt, y0, y1, d_ch); }
            for (sg = SEG) let(K = knoten(sg)) for (i = [0 : len(K) - 2]) let(ya = K[i], ym = (K[i] + K[i + 1]) / 2, yb = K[i + 1]) {
                // Seitenwände: Zickzack 60°
                for (x = [xf, xh]) { rohr([x, ya, zb], [x, ym, zt], d_dg); rohr([x, ym, zt], [x, yb, zb], d_dg); }
                // Obergurt-Sprossen über den Knoten: flache Strebe, bündig mit der Gurt-Oberkante,
                // Unterseite über der Gurt-Unterseite (sonst setzt der Slicer Stützen)
                translate([xf, ym - d_ch / 2, zt + r_c - r_c]) cube([xh - xf, d_ch, r_c]);
                // Untergurt-Ebene: Zickzack, liegt auf dem Bett
                rohr([xf, ya, Hc + d_dg * 0.3], [xh, ym, Hc + d_dg * 0.3], d_dg);
                rohr([xh, ym, Hc + d_dg * 0.3], [xf, yb, Hc + d_dg * 0.3], d_dg);
            }
            // Schellen für die Tafelzungen am vorderen Untergurt
            for (k = [-1, 1]) translate([xf - t_s / 2 - es - w_b, yc + k * u_tg - w_t / 2 - es - w_b, Hc]) cube([t_s + 2 * es + 2 * w_b, w_t + 2 * es + 2 * w_b, h_b]);
        }
        translate([-5, y0 - 1, Hc]) cube([A + 10, Lb + 2, A + 1]);
    }
    // Zapfenlöcher in den Eckwürfeln
    for (y = [y_t0, y_t1]) translate([A / 2 - lpx / 2 - spiel, y - lpy / 2 - spiel, Hc - 1]) cube([lpx + 2 * spiel, lpy + 2 * spiel, l_p + 0.3 + 1]);
    // Schlitze der Schellen
    for (k = [-1, 1]) translate([xf - t_s / 2 - es, yc + k * u_tg - w_t / 2 - es, Hc - 1]) cube([t_s + 2 * es, w_t + 2 * es, l_tb + 0.3 + 1]);
}
T_kp = [[-10, -1e4, A / 2 - mw - 0.01, 1e4], [A / 2 + mw + 0.01, -1e4, A + 10, 1e4]];   // Clip mittig in der Tiefe
T_info = [A, Lb, [], T_seams, T_kp, false, A, [[0, 0, A, Lb]]];
module traverse_druck(stk) split_out(T_info, stk) translate([0, -y0, -Hc]) traverse_welt();

// =====================================================================
//  Tafeln (lokal: u in Leserichtung von vorn, v nach oben, w nach außen;
//  Tafel w = -t_s .. 0, Vorderseite w = 0)
// =====================================================================
function lay(st) = let(H = st ? H_st : H_wt, h_ck = st && zielflagge ? H * 0.25 : 0, ov = max(0.5, H * 0.025),
        h_s = max(H * 0.05, ov + 0.8), vs0b = st ? h_ck + H * 0.04 : H * 0.12, vs1 = H - H * 0.08 - h_s,
        th = st ? H * 0.9 - (vs0b + h_s - ov) : vs1 - H * 0.08 - (vs0b + h_s - ov),
        Wc = st ? (AM ? W_p + 2 * M(0.2) : M(0.4)) : M(0.15) + 2 * M(0.2),
        Wf = (W_s - Wc) / 2 - 2 * M(0.15),
        TL = st ? text_links : werbung_links, TR = st ? text_rechts : werbung_rechts,
        the = min(th, Wf * 0.92 / (max(len(TL), len(TR), 1) * 0.85)),
        vs0 = st ? vs0b : vs0b + (vs1 - H * 0.08 - vs0b - (h_s - ov + the)) / 2)
    // 0 H, 1 h_ck, 2 ov, 3 h_s, 4 vs0, 5 vs1, 6 Höhe Schrift, 7 Wf, 8 TL, 9 TR, 10 v_t0
    [H, h_ck, ov, h_s, vs0, vs1, the, Wf, TL, TR, vs0 + h_s - ov];
LS = lay(true);  LW = lay(false);
// Ampelfeld [u0, u1, v0, v1] und Lampen
AF = [W_s / 2 - W_p / 2, W_s / 2 + W_p / 2, LS[1] - 0.01, LS[0] - LS[0] * 0.07];
v_lc = (AF[2] + AF[3]) / 2;
function lampen() = [for (i = [0 : 4], j = [0 : 1]) [W_s / 2 + (i - 2) * p_l, v_lc + (j - 0.5) * p_l]];
PK = [W_s / 2 - 2 * p_l - d_l / 2 - pm, W_s / 2 + 2 * p_l + d_l / 2 + pm, v_lc - p_l / 2 - d_l / 2 - pm, v_lc + p_l / 2 + d_l / 2 + pm];
KA = [PK[0] - max(M(0.06), 1.2), PK[1] + max(M(0.06), 1.2), PK[2] - max(M(0.06), 1.2), min(PK[3] + max(M(0.06), 1.2), LS[0])];   // Ampelkasten hinten

module schrift_2d(L, t, uc) if (len(t) > 0) translate([uc, L[10]])
    resize([0, L[6]], auto = [true, false]) text(t, size = 10, font = schrift_font, halign = "center", valign = "bottom");
// B: Schrift + Streifen (Werbung: + Rahmen oben + Mittelsteg); Ampelfeld unterbricht den Streifen vorn
module tafel_b_2d(st, vorn) let(L = st ? LS : LW) difference() {
    union() {
        schrift_2d(L, L[8], M(0.15) + L[7] / 2);
        schrift_2d(L, L[9], W_s - M(0.15) - L[7] / 2);
        translate([-0.01, L[4]]) square([W_s + 0.02, L[3]]);
        if (!st) { translate([-0.01, L[5]]) square([W_s + 0.02, L[3]]);
                   translate([W_s / 2 - M(0.075), L[4]]) square([M(0.15), L[5] + L[3] - L[4]]); }
    }
    if (st && AM && vorn) translate([AF[0], AF[2]]) square([AF[1] - AF[0], AF[3] - AF[2]]);
}
// hinten: verdeckter Ring im Ampelkasten um die Lichter-Tasche – verbindet die Streifenhälften,
// falls die Tasche den Streifen schneidet (1:87)
module ring_b_2d() intersection() {
    difference() { translate([PK[0] - 0.9, PK[2] - 0.9]) square([PK[1] - PK[0] + 1.8, PK[3] - PK[2] + 1.8]);
                   translate([PK[0] - 0.3, PK[2] - 0.3]) square([PK[1] - PK[0] + 0.6, PK[3] - PK[2] + 0.6]); }
    translate([KA[0], KA[2]]) square([KA[1] - KA[0], KA[3] - KA[2]]);
}
// C: Zielflagge (Karos mit Eckbrücken) + Ampelfeld (nur vorn)
module tafel_c_2d(vorn) let(h = LS[1], q = h / 2, br = max(0.6, q * 0.14)) {
    if (h > 0) intersection() {
        translate([-0.01, 0]) square([W_s + 0.02, h]);
        let(u0 = W_s / 2 - q / 2, n = ceil(W_s / 2 / q) + 1) union() {
            for (i = [-n : n], j = [0 : 1]) if ((i + j + 2 * n) % 2 == 0) translate([u0 + i * q - 0.02, j * q - 0.02]) square(q + 0.04);
            for (i = [-n : n + 1]) translate([u0 + i * q, q]) square(br, center = true);
        }
    }
    if (AM && vorn) translate([AF[0], max(AF[2], 0)]) square([AF[1] - AF[0], AF[3] - max(AF[2], 0)]);
}
// Einleger: vorn (w -d_in..0), hinten gespiegelt (w -t_s..-t_s+d_in), über die Kanten (u = 0 / W_s)
module einleger(st, f, ex) let(L = st ? LS : LW) {
    translate([0, 0, -d_in]) linear_extrude(d_in + ex) offset(delta = ex > 0 ? 0.02 : 0) if (f == "B") tafel_b_2d(st, true); else tafel_c_2d(true);
    translate([W_s, 0, -t_s - ex]) mirror([1, 0, 0]) linear_extrude(d_in + ex) offset(delta = ex > 0 ? 0.02 : 0)
        if (f == "B") { tafel_b_2d(st, false); if (st && AM) translate([W_s, 0]) mirror([1, 0]) ring_b_2d(); } else tafel_c_2d(false);
    for (u = [-ex, W_s - d_in]) {
        if (f == "B") { translate([u, L[4], -t_s - ex]) cube([d_in + ex, L[3], t_s + 2 * ex]);
                        if (!st) translate([u, L[5], -t_s - ex]) cube([d_in + ex, L[3], t_s + 2 * ex]); }
        if (f == "C" && L[1] > 0) translate([u, 0, -t_s - ex]) cube([d_in + ex, L[1], t_s + 2 * ex]);
    }
}
module ampel_loecher() if (AM) {
    for (p = lampen()) translate([p[0], p[1], -t_fp - 0.01]) cylinder(d = d_l, h = t_fp + 1, $fn = 32);
    translate([PK[0], PK[2], -T_h - 1]) cube([PK[1] - PK[0], PK[3] - PK[2], T_h + 1 - t_fp]);
}
module tafel_lokal(st, fp) let(L = st ? LS : LW, H = L[0]) {
    if (inc(fp, "A")) difference() {
        union() {
            translate([0, 0, -t_s]) cube([W_s, H, t_s]);
            for (k = [-1, 1]) translate([W_s / 2 + k * u_tg - w_t / 2, H - 0.01, -t_s]) cube([w_t, l_tb + gap_t + 0.01, t_s]);
            if (st && AM) translate([KA[0], KA[2], -T_h]) cube([KA[1] - KA[0], KA[3] - KA[2], T_h - t_s + 0.01]);
        }
        einleger(st, "B", 1);
        if (st) einleger(st, "C", 1);
        if (st) ampel_loecher();
    }
    if (inc(fp, "B")) difference() { einleger(st, "B", 0); if (st) ampel_loecher(); }
    if (inc(fp, "C") && st) difference() { einleger(st, "C", 0); ampel_loecher(); }
}
module lichter_lokal() {
    translate([PK[0] + es, PK[2] + es, -T_h]) cube([PK[1] - PK[0] - 2 * es, PK[3] - PK[2] - 2 * es, t_ip]);
    for (p = lampen()) translate([p[0], p[1], -t_fp - 0.01]) cylinder(d = d_l - 2 * es, h = t_fp - r_rec + 0.01, $fn = 32);
}
// lokal -> Welt: x = Vorderseite - w, y = linke Kante (von vorn gesehen) - u, z = Unterkante + v
module tafel_t(st) let(H = st ? H_st : H_wt)
    translate([xf - t_s / 2, yc + W_s / 2, Hc - gap_t - H]) multmatrix([[0, 0, -1, 0], [-1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
module tafel_welt(st, fp) tafel_t(st) tafel_lokal(st, fp);
module lichter_welt() if (AM) tafel_t(true) lichter_lokal();
// Druck: Vorderseite nach unten (Drehung 180° um u)
module tafel_druck(st, fp) let(H = st ? H_st : H_wt) translate([0, H + l_tb + gap_t, 0]) rotate([180, 0, 0]) tafel_lokal(st, fp);
module lichter_druck() translate([-PK[0], 0, T_h]) lichter_lokal();

// =====================================================================
//  Zusammenbau
// =====================================================================
module startzielbruecke(ex = 0) {
    for (i = [0, 1]) translate([0, (i == 0 ? -1 : 1) * ex * 0.6, 0]) color(fhex(farbe_traverse)) turm_welt(i);
    translate([0, 0, ex * 1.2]) {
        if (ex > 0) for (s = T_seams) translate([A / 2, y0 + s, Hc - ex * 0.5]) rotate(90) color(fhex(farbe_traverse)) clip();
        for (k = [0 : len(T_seams)]) let(ya = k == 0 ? y0 - 1 : y0 + T_seams[k - 1] + 0.05, yb = k == len(T_seams) ? y1 + 1 : y0 + T_seams[k] - 0.05)
            translate([0, ((ya + yb) / 2 - yc) / max(Lb / 2, 1) * ex * 0.4, 0]) color(fhex(farbe_traverse))
                intersection() { traverse_welt(); translate([-10, ya, 0]) cube([A + 20, yb - ya, Hc + A + 10]); }
    }
    st = tafel == "startziel";
    translate([-ex * 0.8, 0, -ex * 0.3]) {
        bunt(st ? farbe_tafel : farbe_werbetafel) tafel_welt(st, "A");
        bunt(st ? farbe_schrift : farbe_werbeschrift) tafel_welt(st, "B");
        if (st) bunt(farbe_flagge) tafel_welt(st, "C");
        if (st) translate([ex * 0.6, 0, 0]) bunt(farbe_lichter) lichter_welt();
    }
}

// =====================================================================
//  Info und Ausgabe
// =====================================================================
NT = n_pieces(T_info);
CLIPS = clip_count(T_info) + (rennbahn_taschen ? 4 : 0);
echo(str("Traversen-Brücke 1:", den, " | Durchfahrt ", r2(B), " mm (zwischen den Fußplatten), Traverse ", r2(A), " mm, Rohre ", r2(d_ch), " / ", r2(d_dg), " mm | Querträger ", r2(Lb), " mm in ", NT, " Stück(en)"));
echo(str("Höhen: Traverse unten ", r2(Hc), " mm, gesamt ", r2(Hc + A), " mm | lichte Höhe unter Werbetafel ", r2(Hc - gap_t - H_wt), " mm, unter Start-Ziel-Tafel ", r2(Hc - gap_t - H_st), " mm"));
echo(str("Tafeln ", r2(W_s), " mm breit, ", r2(t_s), " mm dick: Start-Ziel ", r2(H_st), " mm (Schrift ", r2(LS[6]), "), Werbung ", r2(H_wt), " mm (Schrift ", r2(LW[6]), ") | Ampel ", AM ? str(r2(W_p), " mm, Lampe ", r2(d_l)) : "aus"));
echo(str("Mindestmaße: Gurt ", r2(d_ch), " | Diagonale ", r2(d_dg), " | Zapfen ", r2(lpx), " x ", r2(lpy), " | Zunge ", r2(w_t), " x ", r2(l_tb), " | Karo ", r2(LS[1] / 2), " | Clip ", cL, " x ", cw1, " | Fußplatte ", r2(fx), " x ", r2(t_f)));
if (Hc + l_p > usable) echo("WARNUNG: Turm höher als das Druckbett");
if (fx > usable) echo("WARNUNG: Fußplatte größer als das Druckbett");
if (LS[7] < 10 || LW[7] < 10) echo("WARNUNG: Schriftfelder zu schmal");
if (A < 2 * mw) echo("WARNUNG: Traverse zu schmal für den Clip");
if (AM && (AF[3] - AF[2] < PK[3] - PK[2] || KA[3] > H_st)) echo("WARNUNG: Ampel passt nicht in die Start-Ziel-Tafel");
mass_echo(max(fx, A + T_h), B + 2 * fx, Hc + A);

druck("turm", 1, "alle", farbe_traverse, 2);
druck("traverse", NT, "alle", farbe_traverse, 1);
druck("tafel_start", 1, "A", farbe_tafel, 1);
druck("tafel_start", 1, "B", farbe_schrift, 1);
druck("tafel_start", 1, "C", farbe_flagge, zielflagge || AM ? 1 : 0);
druck("lichter", 1, "alle", farbe_lichter, AM ? 1 : 0);
druck("tafel_werbung", 1, "A", farbe_werbetafel, 1);
druck("tafel_werbung", 1, "B", farbe_werbeschrift, 1);
druck("verbinder", 1, "alle", farbe_traverse, 1);
farben_echo();

if (teil == "aufbau") startzielbruecke();
else if (teil == "explosion") startzielbruecke(max(M(1.5), 12));
else if (teil == "turm") turm_druck();
else if (teil == "traverse") traverse_druck(stueck);
else if (teil == "tafel_start") tafel_druck(true, farbteil);
else if (teil == "lichter") lichter_druck();
else if (teil == "tafel_werbung") tafel_druck(false, farbteil);
else if (teil == "verbinder") verbinder_platten(max(CLIPS, 4), stueck);
