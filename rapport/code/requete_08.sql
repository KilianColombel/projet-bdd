SELECT id_equipe

FROM RESULTAT 
WHERE statut = 'valide'

GROUP BY id_equipe
HAVING COUNT(medaille) >= 1

MINUS 

SELECT id_equipe

FROM RESULTAT

WHERE statut = 'valide'
AND medaille = 'or'
;
