# Usage : .\chargement.ps1 login/motdepasse
$u = $args[0]

sqlldr userid="$u" control=chargement_athlete.ctl    log=chargement_athlete.log
sqlldr userid="$u" control=chargement_pratique.ctl   log=chargement_pratique.log
sqlldr userid="$u" control=chargement_compose.ctl    log=chargement_compose.log
sqlldr userid="$u" control=chargement_specialise.ctl log=chargement_specialise.log
sqlldr userid="$u" control=chargement_encadre.ctl    log=chargement_encadre.log
sqlldr userid="$u" control=chargement_participe.ctl  log=chargement_participe.log
sqlldr userid="$u" control=chargement_resultat.ctl   log=chargement_resultat.log