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

include <../../lib/deko_grundlagen.scad>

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

include <../../lib/deko_hilfen.scad>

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
