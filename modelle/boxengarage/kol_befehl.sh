#!/bin/bash
# Kollisionsprüfung Boxengarage (2 Boxen, Tor 0 zu / Tor 1 ganz oben); Maßstab als 1. Argument
# Erwartet: 4 Schnitte à ca. 0,09 mm³ = Federnocken der Rolltore (klemmen absichtlich um tor_klemmung in der Wandnut)
cd "$(dirname "$0")/../.."; m=${1:-43}; o=ausgabe/kol/boxengarage_$m
python3 werkzeuge/inline.py modelle/boxengarage/boxengarage_src.scad modelle/boxengarage/boxengarage.scad > /dev/null
bash werkzeuge/kol_export.sh modelle/boxengarage/kol_boxengarage.scad $o $m \
  boden0=boden,0,0 boden1=boden,0,1 rueckwand0=rueckwand,0,0 rueckwand1=rueckwand,0,1 blende0=blende,0,0 blende1=blende,0,1 \
  tor0=tor,0,0 tor1=tor,1,1 dach0=dach,0,0 dach1=dach,0,1 gelaender0=gelaender,0,0 gelaender1=gelaender,0,1 \
  trennwand=trennwand endwand_l=endwand_l endwand_r=endwand_r clips=clips dachclip=dachclip
python3 werkzeuge/kollision.py $o
