SELECT epr.id_epreuve, TRUNC(epr.heure_debut) AS date_epreuve, epr.phase
FROM epreuve epr

WHERE epr.annulee = 'non'
AND EXISTS (
    SELECT *
    FROM participe part

    JOIN compose com ON com.id_equipe  = part.id_equipe
    JOIN athlete ath ON ath.id_athlete = com.id_athlete

    WHERE part.id_epreuve = epr.id_epreuve
    AND part.statut = 'active'
    AND ath.taille > 200
)
ORDER BY epr.heure_debut, epr.id_epreuve;
