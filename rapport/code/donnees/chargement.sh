#!/bin/sh
# Usage : sh chargement.sh login/motdepasse

sqlldr userid="$1" control=chargement_athlete.ctl    log=chargement_athlete.log
sqlldr userid="$1" control=chargement_pratique.ctl   log=chargement_pratique.log
sqlldr userid="$1" control=chargement_compose.ctl    log=chargement_compose.log
sqlldr userid="$1" control=chargement_specialise.ctl log=chargement_specialise.log
sqlldr userid="$1" control=chargement_encadre.ctl    log=chargement_encadre.log
sqlldr userid="$1" control=chargement_participe.ctl  log=chargement_participe.log
sqlldr userid="$1" control=chargement_resultat.ctl   log=chargement_resultat.log
