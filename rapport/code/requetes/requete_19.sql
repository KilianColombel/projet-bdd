SELECT  e.code_pays, COUNT(r.medaille) AS medailles
        
FROM RESULTAT r
JOIN EQUIPE e ON e.id_equipe = r.id_equipe
WHERE r.statut = 'valide'

GROUP BY e.code_pays
HAVING COUNT(r.medaille) >= 5
;
