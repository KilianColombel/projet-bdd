SELECT  e.code_pays,
        COUNT(CASE WHEN medaille = 'or' THEN 1 END) AS medaille_or,
        COUNT(CASE WHEN medaille = 'argent' THEN 1 END) AS medaille_argent,
        COUNT(CASE WHEN medaille = 'bronze' THEN 1 END) AS medaille_bronze

FROM EQUIPE e
LEFT JOIN RESULTAT r ON r.id_equipe = e.id_equipe AND r.statut = 'valide'

GROUP BY code_pays
ORDER BY medaille_or DESC
;
