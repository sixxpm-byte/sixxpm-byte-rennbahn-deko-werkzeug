#!/bin/bash
# Kollisionsprüfung Start-Ziel-Brücke (Maßstab als 1. Argument, Standard 43)
cd "$(dirname "$0")/../.."; m=${1:-43}; o=ausgabe/kol/startzielbruecke_$m
python3 werkzeuge/inline.py modelle/startzielbruecke/startzielbruecke_src.scad modelle/startzielbruecke/startzielbruecke.scad > /dev/null
if [ "$m" = "43" ]; then T="traverse0=traverse,0,0 traverse1=traverse,0,1 clip=clip"; P=kol_paare.txt; else T="traverse0=traverse,0,0"; P=kol_paare_87.txt; fi
bash werkzeuge/kol_export.sh modelle/startzielbruecke/kol_startzielbruecke.scad $o $m \
  turm0=turm,0,0 turm1=turm,0,1 $T tafel_start=tafel_start lichter=lichter tafel_werbung=tafel_werbung
python3 werkzeuge/kollision.py $o modelle/startzielbruecke/$P
