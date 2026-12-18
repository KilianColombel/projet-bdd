SELECT 
    a.sexe,
    ROUND(STDDEV(a.taille), 2) AS ecart_type_taille,
    ROUND(AVG(a.poids), 2) AS poids_moyen
FROM athlete a
WHERE EXISTS (
    SELECT 1
    FROM compose c
    JOIN resultat r 
        ON c.id_equipe = r.id_equipe
    WHERE c.id_athlete = a.id_athlete
      AND r.medaille = 'or'
      AND r.statut = 'validé'
)
GROUP BY a.sexe
ORDER BY a.sexe;