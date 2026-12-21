#!/bin/sh
# Usage : sh chargement.sh login/motdepasse
for table in athlete pratique compose specialise encadre participe resultat; do
    sqlldr userid="$1" control=chargement_$table.ctl log=chargement_$table.log
done
