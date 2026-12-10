include <boxengarage.scad>
// Kollisionsszene (2 Boxen): obj = Bauteil, ii = Box-Index, d0 = Torstellung 0..1.  Rendern mit -D teil="none".
obj = ""; d0 = 0; ii = 0;
translate([ii * B, 0, 0]) {
    if (obj == "boden") boden_welt("alle");
    if (obj == "rueckwand") rueckwand_welt();
    if (obj == "blende") blende_welt("alle", box_nummer + ii);
    if (obj == "tor") tor_welt(lift_max * d0);
    if (obj == "dach") dach_welt();
    if (obj == "gelaender") gelaender_welt();
}
if (obj == "trennwand") trennwand_welt(0.5 * B);
if (obj == "endwand_l") endwand_l_welt(-B / 2);
if (obj == "endwand_r") endwand_r_welt(1.5 * B);
if (obj == "clips") for (y = YJ) translate([B / 2, y, 0]) clip();
if (obj == "dachclip" && roof_clip) translate([B / 2, -ov_f / 2, Hg]) clip();
