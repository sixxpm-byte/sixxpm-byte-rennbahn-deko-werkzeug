// ============================================================================
//  WEIHNACHTS-BOOK-NOOK  –  parametrischer Steck-Bausatz (OpenSCAD 2021.01+)
//  Beleuchtete Weihnachtsgasse fürs Bücherregal
// ----------------------------------------------------------------------------
//  AUFBAU   Außengehäuse (Boden, 2 Seiten, Rückwand, Deckel, Frontrahmen),
//           darin die Häuserzeilen und die Kulisse mit Abstand zur Außenwand.
//           Im Spalt dahinter liegt eine Draht-Lichterkette (USB, 2–3 m):
//           Fenster, Sterne und Giebellichter leuchten von hinten.
//  MONTAGE  1. Häuser auf die Stifte der Seitenwände stecken
//           2. Seitenwände mit Häusern in den Boden stecken
//           3. Kulisse auf die Rückwand stecken, Rückwand von hinten aufschieben
//           4. Lichterkette um die Stifte legen, Kabel hinten herausführen
//           5. Zubehör, Girlanden, dann Rahmen (vorne) und Deckel (oben)
//  DRUCK    alle Teile stützfrei, Schichthöhe 0,16–0,2 mm, Düse 0,4 mm,
//           höchstens 4 Farben je Teil. Fenster (Farbteil B) in transluzentem
//           Gelb oder Natur drucken.
//  AUSGABE  teil = "aufbau" zeigt alles; teil = "<name>" + farbteil = A/B/C/D
//           gibt ein einzelnes Druckteil aus. Teileliste: siehe Konsole.
// ============================================================================

/* [Maßstab] */
// 1:43 = große Fenster, gut druckbar (empfohlen); 1:87 = mehr Stockwerke, sehr fein
massstab = 43; // [43:1/43 empfohlen, 87:1/87 H0]

/* [Ausgabe] */
teil = "aufbau"; // [aufbau:Alles zusammengebaut, explosion:Explosionsansicht, rahmen:Frontrahmen, boden:Boden, seite_l:Seitenwand links, seite_r:Seitenwand rechts, rueckwand:Rückwand, deckel:Deckel, kulisse:Kulisse, haus_l1:Haus links 1 (vorne), haus_l2:Haus links 2, haus_l3:Haus links 3, haus_r1:Haus rechts 1 (vorne), haus_r2:Haus rechts 2, haus_r3:Haus rechts 3, girlande:Girlande (Nr. über stueck), kranz:Türkranz, baum:Weihnachtsbaum, stand:Marktstand, standdach:Marktstand-Dach, laterne:Laterne, schneemann:Schneemann, geschenke:Geschenke, none:nichts]
// Nummer bei mehreren verschiedenen Stücken (Girlanden)
stueck = 0;
farbteil = "alle"; // [alle, A, B, C, D]
// In der Vorschau den Deckel weglassen
deckel_zeigen = true;

/* [Gehäuse (mm)] */
// Gesamtbreite im Regal
breite = 100;  // [80:1:160]
// Gesamttiefe
tiefe = 170;   // [120:1:210]
// Gesamthöhe
hoehe = 205;   // [140:1:210]
// Platz für die Lichterkette hinter den Fassaden
lichtspalt = 9; // [6:0.5:15]
// Gasse wird nach hinten je Seite so viel enger (Tiefenwirkung)
verjuengung = 8; // [0:0.5:14]
// Kabelöffnung hinten (USB-A-Stecker passt bei 15 x 8)
kabel_b = 15;  // [5:1:25]
kabel_h = 8;   // [4:1:15]

/* [Frontrahmen] */
// Text oben auf dem Rahmen (z. B. Familienname)
name_text = "Weihnachtsgasse";
schrift = "Liberation Serif:style=Bold"; // [Liberation Serif:style=Bold, Liberation Sans:style=Bold, Liberation Sans Narrow:style=Bold]
rahmen_form = "rundbogen"; // [rundbogen:Rundbogen, spitzbogen:Spitzbogen, rechteck:Rechteck]
rahmen_deko = "tanne"; // [tanne:Tannengirlande mit Kugeln, zuckerstange:Zuckerstange, schlicht:Schlicht]
rahmen_schnee = true;

/* [Kulisse und Himmel] */
kulisse_motiv = "kirche"; // [kirche:Kirche, wald:Tannenwald, spiegel:Spiegel (Gasse wirkt doppelt so lang)]
himmel = "mond"; // [mond:Mond, komet:Weihnachtsstern mit Schweif, beide:Beides, nur_sterne:Nur Sterne]
sterne = 22; // [0:1:50]

/* [Zufall] */
// 0 = eigene Auswahl unten; jede andere Zahl würfelt Häuser, Läden und Farben neu
zufall = 0; // [0:1:999]

/* [Häuser links (1 = vorne)] */
haeuser_links = 3; // [1, 2, 3]
form_l1 = "fachwerk"; // [fachwerk:Fachwerk, stufen:Stufengiebel, spitz:Spitzgiebel, schweif:Barockgiebel]
schild_l1 = "BÄCKEREI";
farbe_l1 = "creme"; // [creme, ziegelrot, ocker, hellblau, mint, rosa, sand, hellgrau]
akzent_l1 = "braun"; // [braun, dunkelbraun, weinrot, dunkelgruen, dunkelblau, anthrazit]
form_l2 = "stufen"; // [fachwerk:Fachwerk, stufen:Stufengiebel, spitz:Spitzgiebel, schweif:Barockgiebel]
schild_l2 = "";
farbe_l2 = "ziegelrot"; // [creme, ziegelrot, ocker, hellblau, mint, rosa, sand, hellgrau]
akzent_l2 = "dunkelgruen"; // [braun, dunkelbraun, weinrot, dunkelgruen, dunkelblau, anthrazit]
form_l3 = "spitz"; // [fachwerk:Fachwerk, stufen:Stufengiebel, spitz:Spitzgiebel, schweif:Barockgiebel]
schild_l3 = "KERZEN";
farbe_l3 = "ocker"; // [creme, ziegelrot, ocker, hellblau, mint, rosa, sand, hellgrau]
akzent_l3 = "dunkelblau"; // [braun, dunkelbraun, weinrot, dunkelgruen, dunkelblau, anthrazit]

/* [Häuser rechts (1 = vorne)] */
haeuser_rechts = 2; // [1, 2, 3]
form_r1 = "schweif"; // [fachwerk:Fachwerk, stufen:Stufengiebel, spitz:Spitzgiebel, schweif:Barockgiebel]
schild_r1 = "SPIELWAREN";
farbe_r1 = "hellblau"; // [creme, ziegelrot, ocker, hellblau, mint, rosa, sand, hellgrau]
akzent_r1 = "weinrot"; // [braun, dunkelbraun, weinrot, dunkelgruen, dunkelblau, anthrazit]
form_r2 = "fachwerk"; // [fachwerk:Fachwerk, stufen:Stufengiebel, spitz:Spitzgiebel, schweif:Barockgiebel]
schild_r2 = "BÜCHER";
farbe_r2 = "sand"; // [creme, ziegelrot, ocker, hellblau, mint, rosa, sand, hellgrau]
akzent_r2 = "dunkelbraun"; // [braun, dunkelbraun, weinrot, dunkelgruen, dunkelblau, anthrazit]
form_r3 = "stufen"; // [fachwerk:Fachwerk, stufen:Stufengiebel, spitz:Spitzgiebel, schweif:Barockgiebel]
schild_r3 = "TEE";
farbe_r3 = "rosa"; // [creme, ziegelrot, ocker, hellblau, mint, rosa, sand, hellgrau]
akzent_r3 = "dunkelgruen"; // [braun, dunkelbraun, weinrot, dunkelgruen, dunkelblau, anthrazit]

/* [Weihnachtsdeko an den Häusern] */
schnee = true;
// kleine Lichtpunkte entlang der Giebel (leuchten durch)
giebel_lichter = true;
kraenze = true;
markisen = true;
girlanden = 2; // [0, 1, 2, 3]
girlande_art = "lampen"; // [lampen:Lichterkette mit Birnen, sterne:Sterne, tanne:Tannengrün mit Kugeln]

/* [Zubehör in der Gasse] */
baum = true;
// Höhe des Baums in Metern (Vorbild)
baum_hoehe_m = 2.6; // [1.5:0.1:4]
marktstand = true;
stand_text = "GLÜHWEIN";
schneemann = true;
geschenke = true;
laternen = 2; // [0, 1, 2]

/* [Plätze (x: -100 links … 100 rechts, y: 0 vorne … 100 hinten)] */
baum_x = -46;       // [-100:1:100]
baum_y = 47;        // [0:1:100]
stand_x = 0;        // [-100:1:100]
stand_y = 87;       // [0:1:100]
schneemann_x = 56;  // [-100:1:100]
schneemann_y = 27;  // [0:1:100]
geschenke_x = -20;  // [-100:1:100]
geschenke_y = 26;   // [0:1:100]
laterne1_x = 76;    // [-100:1:100]
laterne1_y = 54;    // [0:1:100]
laterne2_x = -80;   // [-100:1:100]
laterne2_y = 14;    // [0:1:100]

/* [Farben Gehäuse] */
farbe_gehaeuse = "nachtblau"; // [nachtblau, schwarz, dunkelbraun, anthrazit, dunkelgruen, weinrot]
farbe_rahmen = "dunkelbraun"; // [nachtblau, schwarz, dunkelbraun, anthrazit, dunkelgruen, weinrot]
farbe_pflaster = "hellgrau"; // [hellgrau, anthrazit, sand]
farbe_licht = "lichtgelb"; // [lichtgelb, natur]

/* [Druck & Passung] */
// nutzbar ist das Bett abzüglich Rand
druckbett = 220;
rand = 5;
// Spiel je Seite an Steckverbindungen
spiel = 0.15;  // [0.05:0.01:0.4]

/* [Hidden] */
nur_farbe = "";            // nur diese Farbe im Aufbau zeigen (für Renderings)
nur_teil = "";             // nur dieses Teil im Aufbau zeigen (für Prüfungen)
$fn = 32;
e = 0.01;

// ---------------------------------------------------------------------------
//  Farben und Umrechnung
// ---------------------------------------------------------------------------
FARBEN = [["creme", "#f0e2c0"], ["ziegelrot", "#a8452f"], ["ocker", "#d99a3c"], ["hellblau", "#8fb9cf"], ["mint", "#9cc9ae"],
  ["rosa", "#dba3a0"], ["sand", "#d8c39a"], ["hellgrau", "#9a9ea3"], ["braun", "#7a4a26"], ["dunkelbraun", "#4a2c1a"],
  ["weinrot", "#8c1f2c"], ["dunkelgruen", "#1f5a38"], ["dunkelblau", "#23406e"], ["anthrazit", "#3a3d42"], ["schwarz", "#1c1c1e"],
  ["nachtblau", "#17233f"], ["weiss", "#f6f8fa"], ["rot", "#c8202b"], ["gruen", "#2f7d43"], ["gold", "#d9a520"], ["orange", "#ef7d1a"],
  ["lichtgelb", "#ffd34d"], ["natur", "#f3ead2"]];
function fhex(n) = let(f = [for (p = FARBEN) if (p[0] == n) p[1]]) len(f) > 0 ? f[0] : n;
function M(m, mn = 0) = max(m * 1000 / massstab, mn);
function r2(x) = round(x * 100) / 100;
function sum(l, n, i = 0) = i >= n ? 0 : l[i] + sum(l, n, i + 1);
function pol(r, a) = [r * cos(a), r * sin(a)];
// geschätzte Textbreite bei Schriftgröße 1 (textmetrics gibt es in 2021.01 nicht)
function enth(c, l) = len([for (x = l) if (x == c) 1]) > 0;
function zb(c, k) = enth(c, "iljtfrI.,:;-'! ()|1") ? 0.42 : enth(c, "mwMWÄÖ@&") ? 0.95 : (ord(c) >= 65 && ord(c) <= 90) || enth(c, "Ü") ? 0.78 : k;
function textb(s, k = 0.6, i = 0) = i >= len(s) ? 0.01 : 1.39 * zb(s[i], k) + textb(s, k, i + 1);   // k = Breite der Kleinbuchstaben
module druck(t, n, fp, f, m) if (m > 0) echo(str("DRUCK|", t, "|", n, "|", fp, "|", f, "|", m));

// ---------------------------------------------------------------------------
//  Maße
// ---------------------------------------------------------------------------
W = breite; D = tiefe; H = hoehe;
tw = 2.4;                 // Seitenwand
tb = 4;                   // Boden
tl = 3;                   // Deckel
tf = 4;                   // Rahmen
tr = 3;                   // Rückwand
ov = 2;                   // Rand außerhalb der Seitenwand
t  = 2;                   // Fassade / Kulisse
tg = 0.6;                 // Glas (erste Schichten)
rb = 0.8;                 // Relief
hv = H - tl - tb;         // lichte Höhe innen
y0 = tf + 0.4;            // Fassaden vorne
spk = 11;                 // Spalt hinter der Kulisse
yK = D - tr - spk - t;    // Kulisse Vorderseite
y1 = yK - 1.4;            // Fassaden hinten
xb0 = ov + tw + lichtspalt;
th = atan(verjuengung / (y1 - y0));
LS = (y1 - y0) / cos(th);                       // Länge einer Häuserzeile
function xf(y) = xb0 + (y - y0) * tan(th) + t / cos(th);   // Fassaden-Vorderseite links
function halb(y) = W / 2 - xf(y);                          // halbe Gassenbreite
SW = D - tr - tf;         // Seitenwand Länge
SH = H - tl - tb;         // Seitenwand Höhe
zt = 14;                  // Zapfenlänge
usable = druckbett - 2 * rand;

h_eg = M(3.1); h_og = M(2.7);
hfrei = hv - 3;
n_og = max(0, floor((hfrei - h_eg - M(1.2, 12)) / h_og));
wh = M(1.15); sill = M(0.85);

// Häuser: [Breite, u-Start, Form, Schild, Farbe, Akzent, Seite, Nummer, Körperhöhe, Giebelhöhe, Tür links?]
GEW = [[1], [1.06, 0.94], [1, 1.1, 0.9]];
function wahl(l, k) = l[floor(rands(0, len(l) - 0.001, 1, zufall * 131 + k * 17)[0])];
FORMEN = ["fachwerk", "stufen", "spitz", "schweif"];
SCHILDER = ["BÄCKEREI", "SPIELWAREN", "BÜCHER", "KERZEN", "TEE", "KAFFEE", "", "", "GESCHENKE", "SCHOKOLADE", "UHREN", "APOTHEKE"];
WANDF = ["creme", "ziegelrot", "ocker", "hellblau", "mint", "rosa", "sand", "hellgrau"];
AKZF = ["braun", "dunkelbraun", "weinrot", "dunkelgruen", "dunkelblau", "anthrazit"];
WAHL = [[[form_l1, schild_l1, farbe_l1, akzent_l1], [form_l2, schild_l2, farbe_l2, akzent_l2], [form_l3, schild_l3, farbe_l3, akzent_l3]],
        [[form_r1, schild_r1, farbe_r1, akzent_r1], [form_r2, schild_r2, farbe_r2, akzent_r2], [form_r3, schild_r3, farbe_r3, akzent_r3]]];
NH = [haeuser_links, haeuser_rechts];
wstart = zufall == 0 ? 0 : floor(rands(0, 7.99, 1, zufall)[0]);
function hs(sd, i) = let(
    n = NH[sd], g = GEW[n - 1], gs = sum(g, n), bw = LS * g[i] / gs - 0.2, c = LS * sum(g, i) / gs + 0.1,
    q = sd * 3 + i,
    w = zufall == 0 ? WAHL[sd][i] : [wahl(FORMEN, q), wahl(SCHILDER, q + 10), WANDF[(wstart + q * 3) % 8], wahl(AKZF, q + 30)],
    hb0 = h_eg + n_og * h_og, luft = max(0, hfrei - hb0),
    hb = hb0 + min(M(0.3), luft * 0.12) * ((i + sd) % 2),
    hg = min(bw * 0.82, (hfrei - hb) * [0.94, 0.8, 0.88, 1, 0.84, 0.9][q]))
  [bw, sd == 0 ? c : LS - c - bw, w[0], w[1], w[2], w[3], sd, i, hb, hg, (i + sd) % 2 == 0];

// Girlanden: y-Lage abseits der Hausfugen
FUGEN = concat([for (sd = [0, 1], i = [0 : 1 : NH[sd] - 1]) let(h = hs(sd, i), a = sd == 0 ? h[1] : LS - h[1] - h[0]) for (x = [a, a + h[0]]) y0 + x * cos(th)]);
function frei_y(y) = min([for (f = FUGEN) abs(f - y)]) > 5;
function such_y(y, k = 0) = k > 40 ? y : frei_y(y + k) ? y + k : frei_y(y - k) ? y - k : such_y(y, k + 1);
GY = [for (i = [0 : 1 : girlanden - 1]) such_y(y0 + (y1 - y0) * (i + 0.62) / (girlanden + 0.1))];
gt = 1.8;                                       // Dicke der Girlande
gkh = min(6, M(0.25, 3));                       // Höhe der Konsole
function gv(i) = n_og == 0 || i % 2 == 1 ? h_eg + M(0.08, 1.8) : h_eg + h_og - M(0.45);

// ---------------------------------------------------------------------------
//  Fassaden
// ---------------------------------------------------------------------------
// Giebelhöhe über der Traufe an der Stelle q = 0 (Mitte) … 1 (Rand)
function giebel(f, q) = f == "stufen" ? (q > 0.8 ? 0.2 : q > 0.6 ? 0.4 : q > 0.4 ? 0.6 : q > 0.2 ? 0.8 : 1) :
    f == "schweif" ? (q > 0.88 ? 0.12 : q > 0.5 ? 0.12 + 0.38 * pow((0.88 - q) / 0.38, 1.8) : q > 0.42 ? 0.5 : 0.55 + 0.45 * sqrt(max(0, 1 - pow(q / 0.42, 2)))) :
    1 - q;
function top_h(h, u) = h[8] + h[9] * giebel(h[2], min(1, abs(u - h[0] / 2) / (h[0] / 2)));
module umriss(h) {
  bw = h[0]; hb = h[8]; hg = h[9];
  square([bw, hb]);
  if (h[2] == "stufen") for (k = [1 : 5]) let(w = bw * (1.2 - 0.2 * k)) translate([(bw - w) / 2, hb - e]) square([w, hg * 0.2 * k + e]);
  else let(N = 96) polygon(concat([[bw, hb - e], [0, hb - e]], [for (i = [0 : N]) [bw * i / N, max(hb - e, top_h(h, bw * i / N))]]));
}
sn = M(0.19, 2.2);
module giebelschnee(h) intersection() {
  umriss(h);
  let(bw = h[0], N = 120, L = [for (i = [0 : N]) let(u = bw * i / N) [u, top_h(h, u)]])
    polygon(concat([for (p = L) [p[0], p[1] + 5]],
      [for (i = [N : -1 : 0]) let(p = L[i]) [p[0], p[1] - sn * (h[2] == "stufen" ? 0.75 : 1.15) * (1 + 0.28 * sin(p[0] * 47) + 0.18 * sin(p[0] * 83 + 40))]]));
}
// Fensterraster
function fn(h) = max(1, round(h[0] / M(1.2)));
function fw(h) = min(M(0.78), h[0] / fn(h) * 0.58);
function og_fenster(h) = [for (s = [0 : 1 : n_og - 1], k = [0 : 1 : fn(h) - 1]) let(p = h[0] / fn(h)) [p * (k + 0.5) - fw(h) / 2, h_eg + s * h_og + sill, fw(h), wh]];
// Erdgeschoss
mrg = M(0.15, 2.4);
function tw_(h) = min(M(0.85), h[0] * 0.32);
function tuer(h) = [h[10] ? mrg + 0.6 : h[0] - mrg - 0.6 - tw_(h), 1.6, tw_(h), M(2.0)];
function laden(h) = len(h[3]) > 0;
function eg_fenster(h) = let(d = tuer(h), a = h[10] ? d[0] + d[2] + mrg * 1.2 : mrg + 0.6, w = h[0] - d[2] - mrg * 3.2 - 1.2)
  laden(h) ? [[a, M(0.55), w, M(1.45)]] : let(ww = min(w, M(0.95))) [[a + (w - ww) / 2, M(0.85), ww, M(1.15)]];
function fenster(h) = concat(og_fenster(h), eg_fenster(h));
function rund_r(h) = min(M(0.3), h[0] * 0.13, h[9] * 0.2);
function rund_v(h) = h[8] + h[9] * (h[2] == "schweif" ? 0.42 : 0.3);
function rund_ok(h) = rund_r(h) > 2;
module rk(r, o = 0) translate([r[0] - o, r[1] - o]) square([r[2] + 2 * o, r[3] + 2 * o]);
module loecher(h, o = 0) { for (f = fenster(h)) rk(f, o); rk(tuer(h), o); if (rund_ok(h)) translate([h[0] / 2, rund_v(h)]) circle(r = rund_r(h) + o); }
function lichtpunkte(h) = !giebel_lichter ? [] : let(bw = h[0], st = max(M(0.28), 4.6), N = floor((bw - 6) / st),
    P = [for (i = [0 : N]) let(u = bw / 2 + (i - N / 2) * st, tp = min(top_h(h, u - 1.6), top_h(h, u + 1.6))) [u, tp - sn * (h[2] == "stufen" ? 1.15 : 1.9) - 1.6]])
    [for (p = P) if (p[1] > h_eg + n_og * h_og - (n_og > 0 ? M(0.35) : 0) + 1.5
        && (!rund_ok(h) || norm(p - [bw / 2, rund_v(h)]) > rund_r(h) + 2.6)
        && norm(p - [bw / 2, stift(h)[1][1]]) > 3.6 && konsol_frei(h, p)) p];
function konsol_u(h, i) = let(s = (GY[i] - y0) / cos(th)) (h[6] == 0 ? s : LS - s) - h[1];
function konsol_frei(h, p) = len([for (i = [0 : 1 : girlanden - 1]) if (abs(p[0] - konsol_u(h, i)) < 5 && p[1] > gv(i) - 4 && p[1] < gv(i) + gkh + 3) 1]) == 0;
// Haltestifte der Seitenwand (Rückseite der Fassade)
function stift(h) = [[h[0] / 2, h_eg + M(0.3, 3.2)], [h[0] / 2, h_eg + n_og * h_og - (n_og > 0 ? M(0.22, 2.2) : -M(0.9))]];
sd_ = 3;                                                    // Stift-Durchmesser
function fz(h) = let(z = min(10, h[0] * 0.22)) [[2, z], [h[0] - 2 - z, z]];   // Fußzapfen [u, Länge]

module bal(p, q, w) hull() { translate(p) circle(d = w, $fn = 8); translate(q) circle(d = w, $fn = 8); }
module fachwerk_2d(h) {
  bw = h[0]; hb = h[8]; hg = h[9]; w = M(0.13, 1.2); F = og_fenster(h); nf = fn(h); p = bw / nf;
  difference() {
    intersection() {
      umriss(h);
      union() {
        for (x = [w / 2, bw - w / 2]) translate([x - w / 2, 0]) square([w, hb]);
        for (s = [0 : n_og]) translate([0, h_eg + s * h_og - w / 2]) square([bw, w]);
        translate([0, hb - w / 2]) square([bw, w]);
        for (s = [0 : 1 : n_og - 1]) let(v = h_eg + s * h_og) {
          translate([0, v + sill - w * 1.2]) square([bw, w * 0.8]);
          translate([0, v + sill + wh + w * 0.4]) square([bw, w * 0.8]);
          for (k = [0 : 1 : nf]) translate([k * p - w / 2, v]) square([w, h_og]);
          for (k = [0 : 1 : nf - 1]) { bal([k * p, v], [(k + 1) * p, v + sill - w], w * 0.75); bal([(k + 1) * p, v], [k * p, v + sill - w], w * 0.75); }
        }
        bal([bw * 0.08, hb], [bw / 2, hb + hg * 0.72], w * 0.85); bal([bw * 0.92, hb], [bw / 2, hb + hg * 0.72], w * 0.85);
        translate([bw / 2 - w / 2, hb]) square([w, hg]);
        translate([0, hb + hg * 0.56]) square([bw, w * 0.9]);
      }
    }
    loecher(h, 1.3);
    for (l = lichtpunkte(h)) translate(l) circle(r = 1.7);
    giebelschnee(h);
  }
}
module ziegel_2d(h) {
  bw = h[0]; a = M(0.26, 3); b = M(0.09, 1.1); N = 46; R = rands(0, 1, N * 2, 7 + h[6] * 3 + h[7]);
  difference() {
    intersection() { offset(delta = -1) umriss(h);
      for (i = [0 : N - 1]) let(z = floor(R[i] * (h[8] + h[9]) / (b * 1.5)), u = floor(R[N + i] * bw / (a * 1.15)) * a * 1.15 + (z % 2) * a / 2) translate([u, z * b * 1.5]) square([a, b]); }
    loecher(h, 2.4); giebelschnee(h);
    if (laden(h)) rk(schild_r(h), 1);
    for (l = lichtpunkte(h)) translate(l) circle(r = 1.7);
  }
}
function schild_r(h) = [mrg, M(2.33), h[0] - 2 * mrg, M(0.42, 5)];
module fensterband(f) difference() { rk(f); rk(f, -max(1, M(0.05))); }
module sprossen(f, nx, ny) { w = max(0.85, M(0.03));
  for (k = [1 : 1 : nx - 1]) translate([f[0] + f[2] * k / nx - w / 2, f[1]]) square([w, f[3]]);
  for (k = [1 : 1 : ny - 1]) translate([f[0], f[1] + f[3] * k / ny - w / 2]) square([f[2], w]); }
module schneebank(x, y, w, hh) translate([x, y]) intersection() { translate([0, 0]) square([w, hh * 2]);
  union() { square([w, hh * 0.55]); for (i = [0 : 4]) translate([w * (0.12 + i * 0.19), hh * 0.45]) scale([1, hh * (0.5 + 0.18 * ((i * 7) % 3)) / (w * 0.14)]) circle(r = w * 0.14); } }
function laden_offen(h) = (h[0] / fn(h) - fw(h)) / 2 - 1.6;    // Breite der Fensterläden
module markise(h, fp) {
  f = eg_fenster(h)[0]; v1 = M(2.29); v0 = f[1] + f[3] + 0.15; dp = M(0.22, 3); n = max(4, round(f[2] / M(0.16, 2.2)));
  b = (f[2] + 2) / n; x0 = f[0] - 1;
  for (k = [0 : n - 1]) if ((k % 2 == 0) == (fp == "C"))
    translate([x0 + k * b, 0, t - e]) rotate([90, 0, 90]) linear_extrude(b)
      polygon([[v0, 0], [v1, 0], [v1, 0.6], [v0 + 0.8, dp], [v0, dp]]);
}
module konsolen(h) for (i = [0 : 1 : girlanden - 1]) let(s = (GY[i] - y0) / cos(th), u = (h[6] == 0 ? s : LS - s) - h[1])
  if (u > 0 && u < h[0]) translate([u, gv(i), t - e]) linear_extrude(3 + e) {
    for (m = [-1, 1]) translate([m * (gt / 2 + spiel + 0.15 + 0.7) - 0.7, -1.4]) square([1.4, gkh + 1.4]);
    translate([-gt / 2 - 1.2, -1.4]) square([gt + 2.4, 1.4]);
  }
module konsol_zone(h) for (i = [0 : 1 : girlanden - 1]) let(s = (GY[i] - y0) / cos(th), u = (h[6] == 0 ? s : LS - s) - h[1])
  if (u > 0 && u < h[0]) translate([u - gt / 2 - 2, gv(i) - 1.6]) square([gt + 4, gkh + 2]);
kr_r = min(M(0.16), 4.2);                       // mittlerer Kranzradius
function kranz_pos(h) = let(d = tuer(h)) [d[0] + d[2] / 2, d[1] + d[3] * 0.68];

module haus(h, fp) {
  bw = h[0]; hb = h[8]; hg = h[9]; F = fenster(h); d = tuer(h); lo = laden_offen(h); sr = schild_r(h); fo = eg_fenster(h)[0];
  if (fp == "A") difference() {
    union() {
      linear_extrude(t) difference() { union() { umriss(h); for (z = fz(h)) translate([z[0], -tb + 0.3]) square([z[1], tb]); }
        loecher(h); for (l = lichtpunkte(h)) translate(l) circle(r = 1); }
      translate([0, 0, t - e]) linear_extrude(rb * 0.45 + e) if (h[2] == "stufen") ziegel_2d(h);
      if (h[2] != "fachwerk") translate([0, 0, t - e]) linear_extrude(rb + e) offset(delta = 0.45) offset(delta = -0.45) difference() {      // Gesimse und Sockel
        union() { for (s = [0 : n_og]) translate([0, h_eg + s * h_og - M(0.05, 0.8)]) square([bw, M(0.1, 1.2)]); square([bw, M(0.28, 2.5)]); }
        loecher(h, 1); giebelschnee(h); if (laden(h)) rk(sr, 0.4); konsol_zone(h); for (l = lichtpunkte(h)) translate(l) circle(r = 1.7); }
    }
    for (s = stift(h)) translate([s[0], s[1], -e]) cylinder(d = sd_ + 0.4 + 2 * spiel, h = 1.3);
  }
  if (fp == "B") {
    linear_extrude(tg) { for (f = F) rk(f); if (rund_ok(h)) translate([bw / 2, rund_v(h)]) circle(r = rund_r(h)); }
    linear_extrude(tg) for (l = lichtpunkte(h)) translate(l) circle(r = 1);
  }
  if (fp == "C") {
    for (f = F) { translate([0, 0, tg]) linear_extrude(t + 0.6 - tg) fensterband(f);
      translate([0, 0, tg]) linear_extrude(t - 0.5 - tg) sprossen(f, f[2] > M(1.1) ? 4 : 2, f[3] > M(1.3) ? 3 : 2); }
    if (rund_ok(h)) translate([bw / 2, rund_v(h), tg]) { r = rund_r(h);
      linear_extrude(t + 0.6 - tg) difference() { circle(r = r); circle(r = r - 1); }
      linear_extrude(t - 0.5 - tg) intersection() { circle(r = r); union() { square([0.9, 3 * r], center = true); square([3 * r, 0.9], center = true); } } }
    if (schnee) translate([0, 0, t - e]) { linear_extrude(1.4 + e) giebelschnee(h);
      for (f = og_fenster(h)) linear_extrude(1.6 + e) schneebank(f[0] - 1, f[1] - M(0.1, 1.6), f[2] + 2, M(0.1, 1.6) * 0.98 / 1.05);
      if (!laden(h)) linear_extrude(1.6 + e) schneebank(fo[0] - 1, fo[1] - M(0.1, 1.6), fo[2] + 2, M(0.1, 1.6) * 0.98 / 1.05); }
    if (laden(h)) { sg = min(M(0.21), (sr[2] - 2) / textb(h[3]));
      translate([sr[0] + sr[2] / 2, sr[1] + sr[3] / 2, t + 1 - e]) linear_extrude(0.6 + e) text(h[3], size = sg, font = "Liberation Sans:style=Bold", halign = "center", valign = "center"); }
    if (laden(h) && markisen) markise(h, "C");
  }
  if (fp == "D") {
    difference() {                                                                   // Tür mit Kassetten
      union() { linear_extrude(1.2) rk(d);
        translate([0, 0, 1.2 - e]) linear_extrude(0.6) difference() { rk(d); rk([d[0] + d[2] * 0.16, d[1] + d[3] * 0.08, d[2] * 0.68, d[3] * 0.32]); rk([d[0] + d[2] * 0.12, d[1] + d[3] * 0.48, d[2] * 0.76, d[3] * 0.44]); } }
      if (kraenze) for (m = [-1, 1]) translate([kranz_pos(h)[0] + m * kr_r, kranz_pos(h)[1], 0.4]) cylinder(d = 1.6 + 2 * spiel, h = 5, $fn = 16);
    }
    translate([0, 0, t - e]) {
      linear_extrude(rb + e) difference() { rk(d, 1.3); rk(d); translate([-5, -5]) square([bw + 10, 5]); if (laden(h)) rk(sr, 0.4); }
      if (laden(h)) linear_extrude(1 + e) rk(sr);
      if (h[2] == "fachwerk") linear_extrude(rb + e) difference() { fachwerk_2d(h); if (laden(h)) rk(sr, 0.4);
          if (schnee) for (f = og_fenster(h)) rk([f[0] - 1, f[1] - M(0.1, 1.6), f[2] + 2, M(0.1, 1.6)], 0.1); konsol_zone(h);
          if (!laden(h) && schnee) rk([fo[0] - 1, fo[1] - M(0.1, 1.6), fo[2] + 2, M(0.1, 1.6)], 0.1); }
      else if (lo > 1.8) linear_extrude(rb + e) for (f = og_fenster(h)) let(l = min(lo, f[2] * 0.42)) for (x = [f[0] - l - 1.1, f[0] + f[2] + 1.1])
          difference() { translate([x, f[1]]) square([l, f[3]]); if (l > 3) for (k = [0 : 1]) translate([x + 0.9, f[1] + f[3] * (0.08 + 0.46 * k)]) square([l - 1.8, f[3] * 0.38]); }
    }
    konsolen(h);
    if (laden(h) && markisen) markise(h, "D");
  }
}
module platz_haus(h) multmatrix(h[6] == 0 ?
  [[sin(th), 0, cos(th), xb0], [cos(th), 0, -sin(th), y0], [0, 1, 0, tb], [0, 0, 0, 1]] :
  [[sin(th), 0, -cos(th), W - xb0 - LS * sin(th)], [-cos(th), 0, -sin(th), y1], [0, 1, 0, tb], [0, 0, 0, 1]]) translate([h[1], 0, 0]) children();

// ---------------------------------------------------------------------------
//  Gehäuse
// ---------------------------------------------------------------------------
function zp(L) = [L * 0.2 - zt / 2, L * 0.8 - zt / 2];               // Lage der zwei Zapfen
zd = 2;                                                             // Zapfentiefe Rahmen/Deckel
module stern2(r, z = 5, f = 0.45) polygon([for (i = [0 : 2 * z - 1]) pol(i % 2 == 0 ? r : r * f, 90 + i * 180 / z)]);
function stift_w(sd) = [for (i = [0 : 1 : NH[sd] - 1]) let(h = hs(sd, i)) for (s = stift(h)) [h[1] + s[0], s[1]]];
// Seitenwand: a = Länge, b = Höhe, c = nach innen
module seite(sd, fp) {
  if (fp == "A") {
    linear_extrude(tw) { square([SW, SH]);
      for (a = zp(SW)) { translate([a, -tb + 0.3]) square([zt, tb]); translate([a, SH - e]) square([zt, zd]); }
      for (b = zp(SH)) { translate([sd == 0 ? -zd : SW - e, b]) square([zd + e, zt]); translate([sd == 0 ? SW - e : -tr + 0.2, b]) square([tr - 0.2 + e, zt]); } }
    // Stifte bis zur Rückseite der Fassade (nach Welt gerechnet, dann in die Wand-Lage)
    for (s = stift_w(sd)) let(dl = sd == 0 ? s[0] : LS - s[0], a0 = y0 - tf + dl * cos(th), a = sd == 0 ? a0 : SW - a0, c = lichtspalt + dl * sin(th), ks = sd == 0 ? -1 : 1)
      translate([a, s[1], tw]) {
        hull() { translate([-ks * sin(th) * c, 0, -e]) cylinder(d = 8, h = 0.4); translate([0, 0, c - 0.05]) rotate([0, ks * th, 0]) translate([0, 0, -0.5]) cylinder(d = 6, h = 0.5); }
        translate([0, 0, c]) rotate([0, ks * th, 0]) translate([0, 0, -0.3]) { cylinder(d = sd_, h = 0.9); translate([0, 0, 0.9 - e]) cylinder(d1 = sd_, d2 = sd_ - 0.8, h = 0.4); }
      }
  }
  if (fp == "B") { N = 26; R = rands(0, 1, 3 * N, 40 + sd); ST = stift_w(sd);                // Sterne am Himmel
    translate([0, 0, tw - e]) linear_extrude(0.6 + e) for (i = [0 : N - 1]) let(p = [8 + R[i] * (SW - 16), SH * 0.6 + R[N + i] * (SH * 0.4 - 6)])
      if (len([for (s = ST) let(dl = sd == 0 ? s[0] : LS - s[0], a0 = y0 - tf + dl * cos(th)) if (norm(p - [sd == 0 ? a0 : SW - a0, s[1]]) < 9) 1]) == 0
        && len([for (j = [0 : 1 : i - 1]) if (norm(p - [8 + R[j] * (SW - 16), SH * 0.6 + R[N + j] * (SH * 0.4 - 6)]) < 6) 1]) == 0)
        translate(p) rotate(R[2 * N + i] * 72) stern2(1.7 + R[2 * N + i] * 0.9); }
}
module platz_seite(sd) multmatrix(sd == 0 ? [[0, 0, 1, ov], [1, 0, 0, tf], [0, 1, 0, tb], [0, 0, 0, 1]]
                                         : [[0, 0, -1, W - ov], [-1, 0, 0, D - tr], [0, 1, 0, tb], [0, 0, 0, 1]]) children();
fb = 20;                                                             // Breite Bodenfeder
module boden(fp) {                                                   // Welt-Koordinaten
  vs_ = 1.3;                                                          // Abstand zu Sockel und Türrahmen
  gasse = [[xf(y0) + vs_, tf + 0.4], [W - xf(y0) - vs_, tf + 0.4], [W - xf(y1) - vs_, y1 - 0.4], [xf(y1) + vs_, y1 - 0.4]];
  if (fp == "A") {
    difference() {
      union() { translate([0, tf + 0.1, 0]) cube([W, D - tf - tr - 0.2, tb]);
        translate([W / 2 - fb / 2, tf - zd, 0]) cube([fb, zd + 1, tb]); translate([W / 2 - fb / 2, D - tr - 1, 0]) cube([fb, tr + 0.8, tb]); }
      for (sd = [0, 1]) for (a = zp(SW)) translate([sd == 0 ? ov - spiel : W - ov - tw - spiel, tf + (sd == 0 ? a : SW - a - zt) - spiel, -1]) cube([tw + 2 * spiel, zt + 2 * spiel, tb + 2]);
      for (sd = [0, 1], i = [0 : 1 : NH[sd] - 1]) let(h = hs(sd, i)) platz_haus(h) for (z = fz(h)) translate([z[0] - spiel, -tb - 1, -spiel]) cube([z[1] + 2 * spiel, tb + 2, t + 2 * spiel]);
      for (i = [0 : 1 : laternen - 1]) translate([LP(i)[0], LP(i)[1], tb / 2]) translate([-lat_w / 2 - spiel, -lat_t - spiel, -tb]) cube([lat_w + 2 * spiel, lat_t + 2 * spiel, 2 * tb]);
    }
    translate([0, 0, tb - e]) linear_extrude(0.7 + e) difference() { intersection() { offset(delta = -0.6) polygon(gasse); pflaster_2d(); } schnee_2d(gasse); lat_frei(); for (p = PLATZ) fuss_2d(p); }
    for (p = PLATZ) translate([p[1][0], p[1][1], tb - e]) { cylinder(d = pzd, h = pzh); translate([0, 0, pzh - e]) cylinder(d1 = pzd, d2 = pzd * 0.8, h = 0.3); }
  }
  if (fp == "B" && schnee) translate([0, 0, tb]) linear_extrude(1.3) difference() { schnee_2d(gasse); lat_frei(); for (p = PLATZ) fuss_2d(p); }
}
module fuss_2d(p) translate(p[1]) offset(delta = 0.35) {                // ebene Standfläche unter dem Zubehör
  if (p[0] == "baum") circle(r = br * 0.62 + 1.2);
  if (p[0] == "schneemann") circle(r = sm_r * 0.86);
  if (p[0] == "stand") translate([-st_b / 2, -st_t / 2 - 0.5]) square([st_b, st_t + 0.5]);
  if (p[0] == "geschenke") for (k = [0, 1]) translate([M(GES[k][0]), M(GES[k][1])]) rotate(GES[k][5]) square([M(GES[k][2]) + 1, M(GES[k][3]) + 1], center = true);
}
module lat_frei() for (i = [0 : 1 : laternen - 1]) translate([LP(i)[0] - lat_f / 2 - 0.4, LP(i)[1] - lat_t - 0.4]) square([lat_f + 0.8, lat_t + 0.8]);
module schnee_2d(g) if (schnee) intersection() {
  offset(delta = -0.4) polygon(g);
  union() { N = 40;
    for (m = [0, 1]) let(P = [for (i = [0 : N]) let(y = tf + (yK - tf) * i / N) [xf(y) + M(0.17, 2.4) * (1 + 0.45 * sin(y * 9 + m * 100) + 0.3 * sin(y * 23 + m * 60)), y]])
      let(Q = concat(P, [[0, yK], [0, tf]])) polygon(m == 0 ? Q : [for (q = Q) [W - q[0], q[1]]]);
    for (p = PLATZ) if (p[2] > 0) translate(p[1]) polygon([for (a = [0 : 10 : 350]) pol(p[2] * (1.12 + 0.1 * sin(a * 3 + p[2] * 20) + 0.06 * sin(a * 5)), a)]);
  }
}
module pflaster_2d() { a = M(0.17, 2.6); nx = ceil(W / a / 2) + 1; P = 9 * a;                // Segmentbogen-Pflaster
  for (j = [-3 : ceil(yK / a) + 1], i = [-nx : nx]) let(x = (i + 0.5 * (j % 2 == 0 ? 0 : 1)) * a, xm = x - P * round(x / P), y = j * a - xm * xm / P * 1.1, w = atan(-2.2 * xm / P))
    translate([W / 2 + x, y]) rotate(w) offset(r = 0.35, $fn = 8) square([a - 1.25, a - 1.25], center = true); }

module deckel(fp) if (fp == "A") difference() {                      // Druck: Oberseite unten; b läuft von hinten nach vorne
  cube([W, SW - 0.4, tl]);
  for (sd = [0, 1]) for (a = zp(SW)) translate([sd == 0 ? ov - spiel - 0.05 : W - ov - tw - spiel - 0.05, SW - 0.2 - (sd == 0 ? a : SW - a - zt) - zt - spiel - 0.05, tl - zd - 0.3])
    cube([tw + 2 * spiel + 0.1, zt + 2 * spiel + 0.1, tl]);
}
module schlitze_wand(tief) {                                         // a = x, b = z: Taschen für Seitenwand-Zapfen, Bodenfeder
  for (x = [ov, W - ov - tw]) for (b = zp(SH)) translate([x - spiel, tb + b - spiel, -e]) cube([tw + 2 * spiel, zt + 2 * spiel, tief + e]);
  translate([W / 2 - fb / 2 - spiel, -1, -e]) cube([fb + 2 * spiel, tb + 1 + spiel, tief + e]);
}
module rueckwand(fp) if (fp == "A") {                                // Außenseite unten, Stifte nach innen
  difference() {
    cube([W, H, tr]);
    translate([0, 0, -1]) schlitze_wand(tr + 2);
    translate([ov + tw + 3, tb + 1, -1]) cube([kabel_b, kabel_h, tr + 2]);
  }
  for (p = KS) translate([p[0], p[1] + tb, tr - e]) { cylinder(d1 = 8, d2 = 6, h = spk + e); cylinder(d = sd_, h = spk + 0.7); translate([0, 0, spk + 0.7 - e]) cylinder(d1 = sd_, d2 = sd_ - 0.8, h = 0.4); }
}
// Kulisse
kb = 2 * halb(y1) + 2 * min(5, lichtspalt + verjuengung - 5);         // Breite, bis hinter die Fassaden
kh = hv - 0.6;
KS = [for (x = [-1, 1], b = [14, kh - 8]) [W / 2 + x * (kb / 2 - 5), b]];
kx0 = (W - kb) / 2; gw = 2 * halb(y1);                                // sichtbare Breite
MOND = [kb / 2 + gw * 0.27, kh * 0.73]; mr = min(gw * 0.13, 9);
KOM = [kb / 2 - gw * 0.2, kh * 0.83];
hat_mond = himmel == "mond" || himmel == "beide"; hat_kom = himmel == "komet" || himmel == "beide";
module kirche_2d(o = 0) { tb_ = gw * 0.34; hs_ = kh * 0.52; offset(delta = o) translate([kb / 2, 0]) {
    translate([-tb_ / 2, 0]) square([tb_, hs_]); polygon([[-tb_ * 0.58, hs_ - e], [tb_ * 0.58, hs_ - e], [0, hs_ + kh * 0.2]]);
    translate([-0.8, hs_ + kh * 0.19]) square([1.6, kh * 0.05]); translate([-2.2, hs_ + kh * 0.218]) square([4.4, 1.4]);
    polygon([[-gw * 0.44, 0], [gw * 0.44, 0], [gw * 0.44, kh * 0.24], [0, kh * 0.42], [-gw * 0.44, kh * 0.24]]); } }
module bogenfenster(w, hh) { square([w, hh - w / 2]); translate([w / 2, hh - w / 2]) circle(d = w); }
module kirche_glas() { tb_ = gw * 0.34; translate([kb / 2, 0]) {
    for (x = [-1, 1]) translate([x * gw * 0.31 - gw * 0.045, kh * 0.09]) bogenfenster(gw * 0.09, kh * 0.13);
    translate([-gw * 0.05, kh * 0.25]) bogenfenster(gw * 0.1, kh * 0.11);
    for (x = [-1, 1]) translate([x * tb_ * 0.22 - tb_ * 0.13, kh * 0.4]) bogenfenster(tb_ * 0.26, kh * 0.07); } }
module tanne2(H_) for (k = [0 : 2]) translate([0, H_ * (0.1 + 0.27 * k)]) polygon([[-H_ * (0.26 - 0.06 * k), 0], [H_ * (0.26 - 0.06 * k), 0], [0, H_ * (0.42 - 0.02 * k)]]);
WALD = [for (i = [0 : 6]) [kb / 2 + gw * (-0.42 + 0.14 * i), kh * [0.36, 0.28, 0.44, 0.31, 0.4, 0.27, 0.38][i], kh * [0.1, 0.03, 0.12, 0.05, 0.1, 0.04, 0.11][i]]];
module huegel(z, a, ph) { N = 30; polygon(concat([[kb / 2 - gw / 2 + 0.5, 0]], [for (i = [0 : N]) let(x = -gw / 2 + 0.5 + (gw - 1) * i / N) [kb / 2 + x, z + a * sin(x * 360 / gw + ph)]], [[kb / 2 + gw / 2 - 0.5, 0]])); }
module motiv_2d() { if (kulisse_motiv == "kirche") kirche_2d(); if (kulisse_motiv == "wald") sichtfeld() for (w = WALD) translate([w[0], w[2]]) tanne2(w[1]); }
module sichtfeld() intersection() { translate([kb / 2 - gw / 2 + 0.6, 0]) square([gw - 1.2, kh]); children(); }
module wald_schnee() sichtfeld() for (i = [0 : len(WALD) - 1]) let(w = WALD[i]) difference() { translate([w[0], w[2]]) tanne2(w[1]); translate([w[0], w[2] - max(2, w[1] * 0.05)]) tanne2(w[1]);
  if (i % 2 == 0) for (j = [1 : 2 : len(WALD) - 1]) translate([WALD[j][0], WALD[j][2]]) offset(delta = 0.3) tanne2(WALD[j][1]); huegel(kh * 0.055, 2.2, 40); }
module komet_2d(o = 0) translate(KOM) offset(delta = o) { stern2(min(5.5, gw * 0.1), 4, 0.35); rotate(45) stern2(min(3.6, gw * 0.065), 4, 0.45); polygon([pol(2, 50), pol(2, 80), [gw * 0.32, kh * 0.09]]); }
function st_ok(p, L) = len([for (q = L) if (norm(p - q) < 7) 1]) == 0;
module sterne_2d() { R = rands(0, 1, 3 * sterne + 3, 12); P = [for (i = [0 : 1 : sterne - 1]) [kb / 2 + (R[i] - 0.5) * (gw - 6), kh * (0.46 + 0.5 * R[sterne + i])]];
  difference() { for (i = [0 : 1 : sterne - 1]) let(p = P[i]) if (st_ok(p, [for (j = [0 : 1 : i - 1]) P[j]]) && st_ok(p, [for (k = KS) [k[0] - kx0, k[1]]]) && (!hat_mond || norm(p - MOND) > mr + 4))
      translate(p) rotate(R[2 * sterne + i] * 50) stern2(1.3 + 1.1 * R[2 * sterne + i], 4, 0.42);
    offset(delta = 1.6) motiv_2d(); if (hat_kom) komet_2d(1.5); } }
module kulisse(fp) {
  sp = kulisse_motiv == "spiegel";
  if (fp == "A") difference() {
    union() { linear_extrude(t) difference() { square([kb, kh]); if (!sp) licht_k(); }
      if (sp) translate([0, 0, t - e]) linear_extrude(1 + e) translate([kb / 2 - gw / 2 + 0.6, 0]) square([gw - 1.2, 2]); }
    for (p = KS) translate([p[0] - kx0, p[1], -e]) cylinder(d = sd_ + 0.4 + 2 * spiel, h = 1.4);
  }
  if (!sp) {
    if (fp == "B") linear_extrude(tg) licht_k();
    if (fp == "C") { translate([0, 0, t - e]) linear_extrude(1.4 + e) huegel(kh * 0.055, 2.2, 40);
      if (kulisse_motiv == "kirche") translate([0, 0, t + rb - e]) linear_extrude(0.6 + e) difference() { kirche_schnee(); offset(delta = 0.1) huegel(kh * 0.055, 2.2, 40); }
      if (kulisse_motiv == "wald") translate([0, 0, t + rb - e]) linear_extrude(0.6 + e) offset(delta = 0.35) offset(delta = -0.35) wald_schnee(); }
    if (fp == "D") translate([0, 0, t - e]) linear_extrude(rb + e) difference() { motiv_2d(); if (kulisse_motiv == "kirche") kirche_glas(); huegel(kh * 0.055, 2.2, 40); }
  }
}
module licht_k() { sterne_2d(); if (hat_mond) difference() { translate(MOND) difference() { circle(r = mr); translate([mr * 0.55, mr * 0.25]) circle(r = mr * 0.85); } offset(delta = 1) motiv_2d(); }
  if (hat_kom) difference() { komet_2d(); offset(delta = 1) motiv_2d(); } if (kulisse_motiv == "kirche") kirche_glas(); }
module kirche_schnee() { tb_ = gw * 0.34; hs_ = kh * 0.52; translate([kb / 2, 0]) {
    difference() { polygon([[-tb_ * 0.58, hs_], [tb_ * 0.58, hs_], [0, hs_ + kh * 0.2]]); translate([0, -4]) polygon([[-tb_ * 0.58, hs_], [tb_ * 0.58, hs_], [0, hs_ + kh * 0.2]]); }
    difference() { polygon([[-gw * 0.44, kh * 0.2], [gw * 0.44, kh * 0.2], [gw * 0.44, kh * 0.24], [0, kh * 0.42], [-gw * 0.44, kh * 0.24]]); translate([0, -2.6]) polygon([[-gw * 0.45, 0], [gw * 0.45, 0], [gw * 0.45, kh * 0.236], [0, kh * 0.42], [-gw * 0.45, kh * 0.236]]);
      translate([-tb_ / 2, 0]) square([tb_, hs_]); } } }

// Frontrahmen: a = x, b = z, c = nach vorne
po = xb0 + t + 0.8;                                                   // Breite der Pfosten
zs = tb + 2.4;                                                       // Schwelle
zo = H - 28;                                                         // Scheitel der Öffnung
R_ = (W - 2 * po) / 2;
SPB = [for (i = [0 : 24]) let(x = 1 - i / 24) [R_ * x, R_ * 1.25 * (1 - pow(x, 1.7))]];
module oeffnung() translate([W / 2, 0]) {
  if (rahmen_form == "rundbogen") { translate([-R_, zs]) square([2 * R_, zo - R_ - zs]); translate([0, zo - R_ - e]) circle(r = R_, $fn = 96); }
  if (rahmen_form == "spitzbogen") { translate([-R_, zs]) square([2 * R_, zo - R_ * 1.25 - zs]); translate([0, zo - R_ * 1.25 - e]) polygon(concat(SPB, [for (i = [24 : -1 : 0]) [-SPB[i][0], SPB[i][1]]])); }
  if (rahmen_form == "rechteck") translate([-R_, zs]) square([2 * R_, zo - zs]);
}
// Pfad der Deko im Abstand dg um die Öffnung
dg = 4.6; Rd = R_ + dg;
PFR = concat([[-Rd, 11]],
  rahmen_form == "rundbogen" ? [for (a = [180 : -3 : 0]) [Rd * cos(a), zo - R_ + Rd * sin(a)]] :
  rahmen_form == "spitzbogen" ? let(ho = zo - R_ * 1.25, f = Rd / R_) concat([for (i = [0 : 24]) [-SPB[i][0] * f, ho + SPB[i][1] * f]], [for (i = [23 : -1 : 0]) [SPB[i][0] * f, ho + SPB[i][1] * f]]) :
  [[-Rd, zo + dg], [Rd, zo + dg]], [[Rd, 11]]);
function plen(P, i = 0) = i >= len(P) - 1 ? 0 : norm(P[i + 1] - P[i]) + plen(P, i + 1);
function pat(P, s, i = 0) = i >= len(P) - 1 ? [P[len(P) - 1], P[len(P) - 1] - P[len(P) - 2]] : let(l = norm(P[i + 1] - P[i])) s <= l || i == len(P) - 2 ? [P[i] + (P[i + 1] - P[i]) * min(1, s / l), P[i + 1] - P[i]] : pat(P, s - l, i + 1);
PL = plen(PFR);
module rahmen(fp) {
  if (fp == "A") difference() {
    union() { linear_extrude(tf) difference() { square([W, H]); oeffnung(); }
      translate([0, 0, tf - e]) linear_extrude(rb + e) difference() { square([W, H]); translate([2, 2]) square([W - 4, H - 4]); if (rahmen_schnee) rschnee(); } }
    schlitze_wand(zd + 0.3);
  }
  sz = min(9.5, (W - 10) / textb(name_text, schrift[11] == "S" && schrift[12] == "e" ? 0.5 : 0.6));
  if (fp == "B") translate([0, 0, tf - e]) {
    if (len(name_text) > 0) linear_extrude(1 + e) translate([W / 2, H - 12.4]) text(name_text, size = sz, font = schrift, halign = "center", valign = "center");
    if (rahmen_schnee) linear_extrude(1.6 + e) rschnee();
    if (rahmen_deko == "zuckerstange") linear_extrude(1.4 + e) streifen(0);
    if (rahmen_deko == "tanne") translate([0, 0, 1.2]) linear_extrude(1 + e) kugeln(1);
  }
  if (fp == "C" && rahmen_deko == "tanne") translate([W / 2, 0, tf - e]) linear_extrude(1.2 + e) { n = floor(PL / 3.9); for (i = [0 : n]) let(p = pat(PFR, i * PL / n)) translate(p[0]) rotate(i * 37) stern2(4.1, 7, 0.62); }
  if (fp == "D") translate([0, 0, tf - e]) { if (rahmen_deko == "tanne") translate([0, 0, 1.2]) linear_extrude(1 + e) kugeln(0);
    if (rahmen_deko == "zuckerstange") linear_extrude(1.4 + e) streifen(1); }
}
module kugeln(m) translate([W / 2, 0]) { n = 2 * floor(PL / 26) ; for (i = [0 : n]) if (i % 2 == m) let(p = pat(PFR, 2 + i * (PL - 4) / n)) translate(p[0]) circle(r = m == 0 ? 2 : 1.4); }
zn = 2 * floor(PL / 11) + 1; zsl = rahmen_form == "rundbogen" ? 2.2 : 0;    // Anzahl Streifen, Schräge (an Ecken gerade)
function zq(i, k, s) = let(p = pat(PFR, min(PL, max(0, (i + k / 6) * PL / zn + ((i == 0 && k == 0) || (i == zn - 1 && k == 6) ? 0 : s)))), d = p[1] / norm(p[1])) [p[0], [-d[1], d[0]]];
module stange(m) translate([W / 2, 0]) for (i = [0 : zn - 1]) if (i % 2 == m) for (k = [0 : 5]) hull()
  polygon([for (c = [[k, 1], [k + 1, 1], [k + 1, -1], [k, -1]]) let(v = zq(i, c[0], c[1] * zsl)) v[0] + c[1] * 2.8 * v[1]]);
module streifen(m) offset(delta = 0.08) offset(delta = -0.08) difference() { stange(m); if (m == 0) stange(1); }
module rschnee() { N = 60;
  polygon(concat([[0, H]], [for (i = [0 : N]) let(x = W * i / N) [x, H - 2.6 - 0.9 * sin(x * 17) - 0.7 * sin(x * 31 + 50)]], [[W, H]]));
  difference() { polygon(concat([[0, 0]], [for (i = [0 : N]) let(x = W * i / N) [x, 4.4 + 0.9 * sin(x * 13 + 30) + 0.6 * sin(x * 29)]], [[W, 0]])); translate([0, zs]) translate([po, 0]) square([W - 2 * po, 50]); } }

// ---------------------------------------------------------------------------
//  Girlanden, Kranz
// ---------------------------------------------------------------------------
module girlande(i, fp) { L = W - 2 * xf(GY[i]) - 0.7; dh = M(0.32, 4); hh = gkh; n = max(3, round(L / M(0.36, 6))); r = min(M(0.075, 1.6), 2.4);
  function kz(x) = hh / 2 - dh * (1 - pow(2 * x / L, 2));
  if (fp == "A") linear_extrude(gt) difference() { union() {
      for (k = [0 : 23]) bal([-L / 2 + 0.8 + (L - 1.6) * k / 24, kz(-L / 2 + 0.8 + (L - 1.6) * k / 24)], [-L / 2 + 0.8 + (L - 1.6) * (k + 1) / 24, kz(-L / 2 + 0.8 + (L - 1.6) * (k + 1) / 24)], 1.6);
      for (m = [-1, 1]) translate([m * (L / 2 - 1) - 1, 0.1]) square([2, hh - 0.1]);
      if (girlande_art == "tanne") for (k = [1 : 1 : floor(L / 3.4) - 1]) let(x = -L / 2 + 0.6 + (L - 1.2) * k / floor(L / 3.4)) if (abs(x) < L / 2 - 5.5) translate([x, kz(x)]) rotate(k * 37) stern2(3, 7, 0.6);
      if (girlande_art != "tanne") for (k = [1 : n - 1]) let(x = -L / 2 + L * k / n) translate([x, kz(x) - r * 0.5]) square([1.8, r + 1], center = true); }
    offset(delta = -0.02) gl(); }
  if (fp == "B") linear_extrude(gt) gl();
  module gl() for (k = [1 : n - 1]) let(x = -L / 2 + L * k / n) if (abs(x) < L / 2 - 4) translate([x, kz(x) - (girlande_art == "tanne" ? 0 : girlande_art == "sterne" ? 3.4 : r + 1)]) {
    if (girlande_art == "sterne") stern2(3.4, 5, 0.5); else if (girlande_art == "tanne") circle(r = 1.5); else { circle(r = r); translate([0, -r * 0.4]) scale([0.8, 1.2]) circle(r = r); } }
}
module kranz(fp) { w = min(2.4, kr_r * 0.75);                         // Schauseite unten, Zapfen oben
  module ku() for (a = [30, 100, 170, 240, 310]) translate(pol(kr_r, a)) circle(r = min(0.9, w * 0.4), $fn = 14);
  if (fp == "A") { linear_extrude(1.6) difference() { for (a = [0 : 30 : 330]) translate(pol(kr_r, a)) rotate(a) stern2(w * 0.72, 6, 0.7); circle(r = kr_r - w * 0.62); ku_loch(); }
    translate([0, 0, 0.6]) linear_extrude(1) intersection() { ku(); difference() { circle(r = kr_r + w * 0.5); circle(r = kr_r - w * 0.62); } }
    for (m = [-1, 1]) translate([m * kr_r, 0, 1.6 - e]) cylinder(d = 1.6, h = 1.2, $fn = 16); }
  module ku_loch() ku();
  if (fp == "B") linear_extrude(0.6) ku();
}

// ---------------------------------------------------------------------------
//  Zubehör
// ---------------------------------------------------------------------------
function lp(x, y) = let(yy = tf + 3 + (y1 - tf - 6) * y / 100) [W / 2 + x / 100 * halb(yy), yy];
bh = M(baum_hoehe_m); br = bh * 0.235;
st_b = M(1.55); st_t = M(0.95); st_h = M(1.95); st_c = M(0.95);
sm_r = M(0.27);
pzd = min(4, M(0.17)); pzh = min(2.6, M(0.11));          // Stellzapfen im Boden für das Zubehör
PLATZ = concat(baum ? [["baum", lp(baum_x, baum_y), br]] : [], marktstand ? [["stand", lp(stand_x, stand_y), 0]] : [],
  schneemann ? [["schneemann", lp(schneemann_x, schneemann_y), sm_r]] : [], geschenke ? [["geschenke", lp(geschenke_x, geschenke_y), 0]] : []);
module sockelloch() translate([0, 0, -e]) cylinder(d = pzd + 0.2 + 2 * spiel, h = pzh + 0.6);
module lobe(r) polygon([for (i = [0 : 31]) let(a = i * 11.25) pol(r * (0.86 + 0.14 * cos(a * 8)), a)]);
NB = 5;
function bz(k) = bh * 0.17 * k; function bro(k) = br * (1 - 0.165 * k); 
module baum_(fp) {
  th_ = bh * 0.275;
  module stufe(k, c) let(R = bro(k), r0 = k == 0 ? br * 0.62 : R * 0.6, hk = (R - r0) * 1.15) translate([0, 0, bz(k)]) rotate(k * 22) {
    if (!c) { linear_extrude(hk, scale = R / r0) lobe(r0); }
    translate([0, 0, hk - e]) linear_extrude(th_ - hk, scale = 0.12) lobe(R); }
// Schnee: Mantelstück der Stufe oberhalb des Randes, bis unter die nächste Stufe (os = Übermaß außen zum Ausschneiden)
  module schnee_ring(k, os) let(R = bro(k), r0 = k == 0 ? br * 0.62 : R * 0.6, hk = (R - r0) * 1.15, za = bz(k) + hk + bh * 0.012, zb = k < NB - 1 ? bz(k + 1) - 0.02 : bz(k) + th_ * 0.72)
    difference() { translate([0, 0, za]) if (os) cylinder(r = 2 * br, h = zb - za); else intersection() { translate([0, 0, -za]) stufe(k, true); cylinder(r = 2 * br, h = zb - za); }
      translate([0, 0, bz(k) + hk - 0.1]) rotate(k * 22) linear_extrude(th_ - hk + 0.1, scale = 0.12) lobe(max(0.8, R - max(1, R * 0.12))); }
  if (fp == "A" && $preview) { cylinder(r = br * 0.45, h = 1); for (k = [0 : NB - 1]) stufe(k, false); }
  if (fp == "A" && !$preview) difference() { union() { cylinder(r = br * 0.45, h = 1); for (k = [0 : NB - 1]) stufe(k, false); } if (schnee) for (k = [0 : NB - 1]) schnee_ring(k, true); sockelloch(); baumkugeln(); }
  if (fp == "B" && schnee && $preview) scale([1.03, 1.03, 1]) for (k = [0 : NB - 1]) schnee_ring(k, false);
  if (fp == "B" && schnee && !$preview) difference() { for (k = [0 : NB - 1]) schnee_ring(k, false); baumkugeln(); }
  module baumkugeln() for (k = [0 : NB - 2]) let(R = bro(k), n = max(3, 6 - k), r0 = k == 0 ? br * 0.62 : R * 0.6, hk = (R - r0) * 1.15) for (i = [0 : n - 1])
      translate([0, 0, bz(k) + hk + (th_ - hk) * 0.15]) rotate(k * 22 + round((i * 360 / n + k * 30) / 45) * 45) translate([R * 0.84, 0, 0]) kugel(M(0.05, 1.1));
  module kugel(r) { sphere(r = r, $fn = 14); translate([0, 0, -r * 1.25]) cylinder(r1 = 0.3, r2 = r * 0.72, h = r * 0.6, $fn = 14); }
  if (fp == "D") baumkugeln();
  if (fp == "C") { z = bz(NB - 1) + th_ - 0.8; r = max(M(0.09), 1.8); translate([0, 0, z]) { linear_extrude(r * 1.3, scale = r / 0.7) stern2(0.7 * 1.0, 5, 0.6); translate([0, 0, r * 1.3 - e]) linear_extrude(r * 1.9, scale = 0.15) stern2(r, 5, 0.6); } }
}
module stand(fp) { b = st_b; d = st_t; h = st_h; c = st_c; p = max(2.4, M(0.09)); tt = M(0.38);
  if (fp == "A") difference() { translate([-b / 2, -d / 2, 0]) union() {
      cube([b, d, 1.2]); cube([b, tt, c]);                              // Boden, Tresen
      translate([0, d - 1.8, 0]) cube([b, 1.8, h]);
      for (x = [0, b - 1.8]) translate([x, 0, 0]) cube([1.8, d, c]);
      for (x = [0, b - p]) translate([x, 0, 0]) cube([p, p, h]);
      translate([W * 0, 0, 0]) { nb = round(b / M(0.16, 2.6)); for (k = [0 : nb - 1]) translate([k * b / nb + 0.3, -0.5, 0]) cube([b / nb - 0.6, 0.6, c - 1.6]); } 
      translate([b / 2 - 5, d / 2 - 5, 0]) cube([10, min(10, d / 2 + 4), 3.8]); }
    sockelloch(); }
  if (fp == "B") for (x = [-0.3, -0.12, 0.2]) translate([b * x, -d / 2 + tt * 0.5, c - e]) cylinder(d = M(0.1, 1.8), h = M(0.12, 1.6), $fn = 16);
  if (fp == "D") translate([b * 0.36, -d / 2 + tt * 0.55, c - e]) cylinder(d1 = M(0.2), d2 = M(0.23), h = M(0.2), $fn = 20);
}
module standdach(fp) { b = st_b; d = st_t; u = M(0.12, 1.6); f = M(0.3, 4.2); p = max(2.4, M(0.09)); bb = b + 2 * u; dd = d + 2 * u; g = M(0.36);
  module schrift_d(o) if (len(stand_text) > 0) translate([0, -dd / 2 + 0.6, f / 2]) rotate([90, 0, 0]) linear_extrude(0.6 + o) text(stand_text, size = min(f * 0.62, (bb - 2) / textb(stand_text)), font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
  if (fp == "A") difference() { translate([-bb / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(bb) polygon([[-dd / 2, 0], [dd / 2, 0], [dd / 2, f], [0, f + g], [-dd / 2, f]]);
    schrift_d(1);
    for (x = [-1, 1]) translate([x * (b / 2 - p / 2), -d / 2 + p / 2, 1 - e]) cube([p + 2 * spiel, p + 2 * spiel, 2.02 + 0.02], center = true);
    translate([-b / 2 - spiel, d / 2 - 1.8 - spiel, -e]) cube([b + 2 * spiel, 1.8 + 2 * spiel, 2]); }
  if (fp == "C") { translate([-bb / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(bb) polygon([[-dd / 2, f], [0, f + g], [dd / 2, f], [dd / 2, f + 1.3], [0, f + g + 1.5], [-dd / 2, f + 1.3]]);
    schrift_d(0); }
}
module schneemann_(fp) { r = sm_r; r2_ = r * 0.74; r3 = r * 0.54; z1 = r * 0.82; z2 = z1 + r * 1.16; z3 = z2 + r2_ * 1.12;
  module koerper() intersection() { union() { translate([0, 0, z1]) sphere(r = r); translate([0, 0, z2]) sphere(r = r2_); translate([0, 0, z3]) sphere(r = r3); cylinder(r1 = r * 0.72, r2 = r * 0.9, h = z1 * 0.5); } translate([-2 * r, -2 * r, 0]) cube(4 * r + 20); }
  module hut() translate([0, 0, z3 + r3 * 0.52]) { cylinder(r1 = r3 * 0.8, r2 = r3 * 1.12, h = r3 * 0.36); translate([0, 0, r3 * 0.36 - e]) cylinder(r = r3 * 1.12, h = 0.6); cylinder(r = r3 * 0.72, h = r3 * 1.25); }
  module punkte() { for (z = [-0.08, 0.36]) translate([0, -r2_ * cos(asin(z)) + 0.35, z2 + r2_ * z]) sphere(r = max(0.7, r * 0.1), $fn = 12); for (m = [-1, 1]) translate([m * r3 * 0.36, -r3 * 0.9, z3 + r3 * 0.2]) sphere(r = max(0.55, r * 0.075), $fn = 12); }
  module nase() translate([0, -r3 * 0.85, z3 - r3 * 0.06]) rotate([80, 0, 0]) cylinder(r1 = max(0.8, r3 * 0.2), r2 = 0.3, h = r3 * 0.95, $fn = 12);
  module schal() { zz = z3 - r3 * 0.82; intersection() { union() { translate([0, 0, zz - r3 * 0.18]) cylinder(r1 = r3 * 0.8, r2 = r3 * 1.1, h = r3 * 0.33); translate([0, 0, zz + r3 * 0.15 - e]) cylinder(r1 = r3 * 1.1, r2 = r3 * 0.8, h = r3 * 0.24); } cube(1000, center = true); }
      intersection() { translate([0, 0, z2]) sphere(r = r2_ + 0.12); translate([r3 * 0.12, -2 * r, z2 - r2_ * 0.15]) cube([r3 * 0.45, 2 * r, r3 * 1.3]); } }
  if (fp == "A") difference() { koerper(); sockelloch(); hut(); punkte(); nase(); schal(); }
  if (fp == "B") { hut(); punkte(); }
  if (fp == "C") difference() { nase(); punkte(); hut(); schal(); }
  if (fp == "D") difference() { schal(); punkte(); hut(); }
}
GES = [[-0.02, 0, 0.42, 0.36, 0.34, 0], [0.36, -0.06, 0.28, 0.26, 0.22, 8], [-0.02, 0.0, 0.24, 0.22, 0.2, 14]];   // Kisten [x, y, b, t, h, Drehung]
module geschenke_(fp) {
  module kiste(k) let(g = GES[k]) translate([M(g[0]), M(g[1]), k == 2 ? M(GES[0][4]) - e : 0]) rotate(g[5]) children();
  module band(k) let(g = GES[k], b = M(g[2]), d = M(g[3]), h = M(g[4]), w = max(1.2, M(0.05)), o = 0.8) {
    difference() { union() { translate([-w / 2, -d / 2 - o, 0]) cube([w, d + 2 * o, h + o]); translate([-b / 2 - o, -w / 2, 0]) cube([b + 2 * o, w, h + o]); } translate([-b / 2, -d / 2, -1]) cube([b, d, h + 1]); }
    if (k > 0) translate([0, 0, h + o - e]) for (m = [-1, 1]) scale([1, 0.6, 1]) translate([m * w * 1.1, 0, 0]) cylinder(r1 = w, r2 = w * 0.9, h = w * 1.1, $fn = 16); }
  module block(k) let(g = GES[k]) translate([-M(g[2]) / 2, -M(g[3]) / 2, 0]) cube([M(g[2]), M(g[3]), M(g[4])]);
  if (fp == "A") difference() { kiste(0) block(0); sockelloch(); }
  if (fp == "C") difference() { kiste(1) block(1); kiste(0) block(0); kiste(0) band(0); }
  if (fp == "D") kiste(2) block(2);
  if (fp == "B") { difference() { kiste(0) band(0); kiste(2) block(2); } difference() { kiste(1) band(1); kiste(0) block(0); kiste(0) band(0); } difference() { kiste(2) band(2); kiste(0) band(0); } }
}
lat_h = M(2.7); lat_w = 2.4; lat_t = 2.4; lat_f = M(0.24, 4.4);
function LP(i) = lp([laterne1_x, laterne2_x][i], [laterne1_y, laterne2_y][i]);
module laterne(fp) { h = lat_h; hw = M(0.24, 5); hh = M(0.4, 7); z = h - hh;       // liegt auf der Rückseite; a = x, b = Höhe
  module kopf(o = 0) offset(delta = o) polygon([[-hw * 0.32, z], [hw * 0.32, z], [hw * 0.5, z + hh * 0.72], [-hw * 0.5, z + hh * 0.72]]);
  module scheibe() difference() { kopf(-0.9); translate([-0.45, z]) square([0.9, hh]); }
  if (fp == "A") { linear_extrude(lat_t) { translate([-lat_w / 2, -tb / 2 + 0.3]) square([lat_w, z + tb / 2 + 0.3]); translate([-lat_f / 2, 0]) square([lat_f, M(0.09, 1.6)]); translate([-lat_f * 0.36, 0]) square([lat_f * 0.72, M(0.28, 3)]);
      translate([-lat_f * 0.4, z * 0.82]) square([lat_f * 0.8, 1.4]); translate([-hw * 0.4, z - 1]) square([hw * 0.8, 1.6]); }
    linear_extrude(lat_t + 1.2) difference() { union() { kopf(); polygon([[-hw * 0.62, z + hh * 0.7], [hw * 0.62, z + hh * 0.7], [0, z + hh]]); } scheibe(); } }
  if (fp == "B") linear_extrude(lat_t + 0.6) scheibe();
  if (fp == "C" && schnee) translate([0, 0, lat_t + 1.2 - e]) linear_extrude(0.8) difference() { polygon([[-hw * 0.62, z + hh * 0.7], [hw * 0.62, z + hh * 0.7], [0, z + hh]]); translate([0, -max(1, hh * 0.1)]) translate([-hw, z]) square([2 * hw, hh * 0.78]); }
}

// ---------------------------------------------------------------------------
//  Teileliste: [Name, Stück-Nr., Farben [[Farbteil, Farbe] …], Menge]
// ---------------------------------------------------------------------------
HK = [for (sd = [0, 1], i = [0 : 1 : NH[sd] - 1]) hs(sd, i)];
function hid(h) = str("haus_", h[6] == 0 ? "l" : "r", h[7] + 1);
nk = kraenze ? len(HK) : 0;
s_ = schnee;
LISTE = concat(
  [["rahmen", 0, concat([["A", farbe_rahmen]], len(name_text) > 0 || rahmen_schnee || rahmen_deko != "schlicht" ? [["B", "weiss"]] : [], rahmen_deko == "tanne" ? [["C", "gruen"]] : [], rahmen_deko != "schlicht" ? [["D", "rot"]] : []), 1],
   ["boden", 0, concat([["A", farbe_pflaster]], s_ ? [["B", "weiss"]] : []), 1],
   ["seite_l", 0, [["A", farbe_gehaeuse], ["B", "weiss"]], 1], ["seite_r", 0, [["A", farbe_gehaeuse], ["B", "weiss"]], 1],
   ["rueckwand", 0, [["A", farbe_gehaeuse]], 1], ["deckel", 0, [["A", farbe_gehaeuse]], 1],
   ["kulisse", 0, kulisse_motiv == "spiegel" ? [["A", farbe_gehaeuse]] : [["A", "nachtblau"], ["B", farbe_licht], ["C", "weiss"], ["D", kulisse_motiv == "wald" ? "dunkelgruen" : "hellgrau"]], 1]],
  [for (h = HK) [hid(h), 0, [["A", h[4]], ["B", farbe_licht], ["C", "weiss"], ["D", h[5]]], 1]],
  [for (i = [0 : 1 : girlanden - 1]) ["girlande", i + 1, [["A", girlande_art == "tanne" ? "gruen" : "dunkelgruen"], ["B", girlande_art == "tanne" ? "rot" : farbe_licht]], 1]],
  nk > 0 ? [["kranz", 0, [["A", "gruen"], ["B", "rot"]], nk]] : [],
  baum ? [["baum", 0, concat([["A", "gruen"]], s_ ? [["B", "weiss"]] : [], [["C", "gold"], ["D", "rot"]]), 1]] : [],
  marktstand ? [["stand", 0, [["A", "braun"], ["B", "rot"], ["D", "anthrazit"]], 1], ["standdach", 0, [["A", "weinrot"], ["C", "weiss"]], 1]] : [],
  laternen > 0 ? [["laterne", 0, concat([["A", "anthrazit"], ["B", farbe_licht]], s_ ? [["C", "weiss"]] : []), laternen]] : [],
  schneemann ? [["schneemann", 0, [["A", "weiss"], ["B", "schwarz"], ["C", "orange"], ["D", "rot"]], 1]] : [],
  geschenke ? [["geschenke", 0, [["A", "rot"], ["B", "gold"], ["C", "gruen"], ["D", "dunkelblau"]], 1]] : []);

module geo(id, k, fp) {                                              // Druckausrichtung, Unterseite auf z = 0
  if (id == "rahmen") rahmen(fp);
  else if (id == "boden") boden(fp);
  else if (id == "seite_l") seite(0, fp);
  else if (id == "seite_r") seite(1, fp);
  else if (id == "rueckwand") rueckwand(fp);
  else if (id == "deckel") deckel(fp);
  else if (id == "kulisse") kulisse(fp);
  else if (id == "girlande") girlande(max(1, k) - 1, fp);
  else if (id == "kranz") kranz(fp);
  else if (id == "baum") baum_(fp);
  else if (id == "stand") stand(fp);
  else if (id == "standdach") standdach(fp);
  else if (id == "laterne") laterne(fp);
  else if (id == "schneemann") schneemann_(fp);
  else if (id == "geschenke") geschenke_(fp);
  else for (h = HK) if (hid(h) == id) haus(h, fp);
}
module stehend(y) multmatrix([[1, 0, 0, 0], [0, 0, -1, y], [0, 1, 0, 0], [0, 0, 0, 1]]) children();   // liegend gedruckt -> stehend, Schauseite nach vorne
function pl(n) = [for (p = PLATZ) if (p[0] == n) p[1]][0];
module platz(id, k, ex) {                                            // Druckteil -> Einbaulage; k = Exemplar
  if (id == "rahmen") translate([0, -60 * ex, 0]) stehend(tf) children();
  else if (id == "boden") translate([0, 0, -45 * ex]) children();
  else if (id == "seite_l") translate([-75 * ex, 0, 0]) platz_seite(0) children();
  else if (id == "seite_r") translate([75 * ex, 0, 0]) platz_seite(1) children();
  else if (id == "rueckwand") translate([0, 75 * ex, 0]) stehend(D) children();
  else if (id == "deckel") translate([0, 0, 55 * ex]) multmatrix([[1, 0, 0, 0], [0, -1, 0, D - tr - 0.2], [0, 0, -1, H], [0, 0, 0, 1]]) children();
  else if (id == "kulisse") translate([kx0, 40 * ex, tb + 0.2]) stehend(yK + t) children();
  else if (id == "girlande") translate([W / 2, 0, tb + gv(k - 1) + 0.1 + 45 * ex]) stehend(GY[k - 1] + gt / 2) children();
  else if (id == "kranz") { h = HK[k - 1]; q = kranz_pos(h); translate([(h[6] == 0 ? -1 : 1) * 35 * ex, 0, 0]) platz_haus(h) multmatrix([[-1, 0, 0, q[0]], [0, 1, 0, q[1]], [0, 0, -1, 1.8 + 1.65 + 6 * ex], [0, 0, 0, 1]]) children(); }
  else if (id == "standdach") translate([pl("stand")[0], pl("stand")[1], tb + st_h - 1.95 + 25 * ex]) children();
  else if (id == "laterne") translate([LP(k - 1)[0], 0, tb]) stehend(LP(k - 1)[1]) children();
  else if (id == "baum" || id == "stand" || id == "schneemann" || id == "geschenke") translate([pl(id)[0], pl(id)[1], tb]) children();
  else for (h = HK) if (hid(h) == id) translate([(h[6] == 0 ? -1 : 1) * 35 * ex, 0, 0]) platz_haus(h) children();
}
// aufwendige Teile in der Vorschau einmal ausrechnen (sonst wird der Vorschau-Baum zu groß)
rechnen = ["baum", "schneemann", "geschenke"];
function in(x, l) = len([for (q = l) if (q == x) 1]) > 0;
module F(f, id) if (nur_farbe == "" || nur_farbe == f) color(fhex(f)) { if (in(id, rechnen)) render(convexity = 10) children(); else children(); }
module aufbau(ex) for (l = LISTE) if ((nur_teil == "" || nur_teil == str(l[0], l[1] > 0 ? l[1] : "")) && (l[0] != "deckel" || deckel_zeigen || nur_teil != ""))
  for (k = [1 : l[3]]) for (f = l[2]) F(f[1], l[0]) platz(l[0], l[1] > 0 ? l[1] : k, ex) geo(l[0], l[1], f[0]);

// ---------------------------------------------------------------------------
//  Konsole und Ausgabe
// ---------------------------------------------------------------------------
echo(str("INFO: Maßstab 1:", massstab, ", außen ", W, " x ", D, " x ", H, " mm, Gasse vorne ", r2(2 * halb(y0)), " mm, hinten ", r2(2 * halb(y1)), " mm, Stockwerke ", n_og + 1, " + Giebel"));
if (kulisse_motiv == "spiegel") echo(str("INFO: Spiegel(folie) zuschneiden auf ", r2(gw - 1.4), " x ", r2(kh - 3), " mm, auf die Kulisse kleben"));
if (max(D - tr - tf + zd + tr, H) > usable) echo(str("WARNUNG: Gehäuse passt nicht aufs Druckbett (nutzbar ", usable, " mm)"));
if (halb(y1) < 15) echo("WARNUNG: Gasse hinten enger als 30 mm - Breite erhöhen oder Verjüngung/Lichtspalt verringern");
if (hfrei < h_eg + M(1.2, 12)) echo("WARNUNG: Höhe reicht nicht für Erdgeschoss und Giebel - Höhe vergrößern");
if (n_og == 0) echo("INFO: nur Erdgeschoss mit Giebel (für ein Obergeschoss Höhe vergrößern)");
function rr(p) = p[0] == "stand" ? [st_b / 2 + M(0.12, 1.6) + (markisen ? M(0.22, 3) : 0), st_t / 2 + M(0.12, 1.6)] : p[0] == "geschenke" ? [M(0.52), M(0.24)] : [p[2], p[2]];
function rmitte(p) = p[0] == "geschenke" ? [M(0.13), 0] : [0, 0];
for (i = [0 : 1 : len(PLATZ) - 1]) let(p = PLATZ[i], c = p[1] + rmitte(p), r = rr(p)) {
  if (abs(c[0] - W / 2) + r[0] > halb(c[1] + r[1]) - 0.8 || c[1] - r[1] < tf + 0.5 || c[1] + r[1] > y1 - 0.5) echo(str("WARNUNG: ", p[0], " stößt an Fassade, Rahmen oder Kulisse - Platz (x/y) anpassen"));
  for (j = [i + 1 : 1 : len(PLATZ) - 1]) let(q = PLATZ[j], d = q[1] + rmitte(q) - c, s = rr(q)) if (p[2] > 0 && q[2] > 0 ? norm(d) < p[2] + q[2] : abs(d[0]) < r[0] + s[0] && abs(d[1]) < r[1] + s[1])
    echo(str("WARNUNG: ", p[0], " und ", q[0], " stehen ineinander - Platz (x/y) anpassen"));
}
for (l = LISTE) if (l[1] <= 1) for (f = l[2]) druck(l[0], len([for (m = LISTE) if (m[0] == l[0]) 1]), f[0], f[1], l[3]);
for (f = FARBEN) echo(str("FARBE|", f[0], "|", f[1]));

if (teil == "aufbau") aufbau(0);
else if (teil == "explosion") aufbau(1);
else if (teil != "none") for (l = LISTE) if (l[0] == teil && (l[1] == 0 || l[1] == max(1, stueck)))
  for (f = l[2]) if (farbteil == "alle" || farbteil == f[0]) color(fhex(f[1])) geo(l[0], l[1], f[0]);
