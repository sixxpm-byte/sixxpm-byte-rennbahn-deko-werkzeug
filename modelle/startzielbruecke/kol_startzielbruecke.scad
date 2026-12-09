include <startzielbruecke.scad>
// Kollisionsszene: obj = Bauteil, ii = Turm / Trägerstück.  Rendern mit -D teil="none".
obj = ""; d0 = 0; ii = 0;
if (obj == "turm") turm_welt(ii);
if (obj == "traverse") let(k = ii, ya = k == 0 ? y0 - 1 : y0 + T_seams[k - 1] + gap, yb = k == len(T_seams) ? y1 + 1 : y0 + T_seams[k] - gap)
    difference() { intersection() { traverse_welt(); translate([-10, ya, 0]) cube([A + 20, yb - ya, Hc + A + 10]); }
        for (s = T_seams) translate([A / 2, y0 + s, Hc]) clip_cut(90, false, 0); }   // Clip-Taschen wie in split_out
if (obj == "clip") for (s = T_seams) translate([A / 2, y0 + s, Hc]) rotate(90) clip();
if (obj == "tafel_start") tafel_welt(true, "alle");
if (obj == "lichter") lichter_welt();
if (obj == "tafel_werbung") tafel_welt(false, "alle");
