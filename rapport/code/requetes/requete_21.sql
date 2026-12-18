SELECT dis.sport,
       COUNT(DISTINCT epr.id_epreuve) AS nb_epreuves,
       COUNT(DISTINCT ptc.id_equipe)  AS nb_equipes,
       COUNT(res.medaille) AS nb_medailles

FROM discipline dis

LEFT OUTER JOIN categorie cat 
ON cat.id_discipline = dis.id_discipline

LEFT OUTER JOIN epreuve epr 
ON  epr.id_categorie = cat.id_categorie
AND epr.annulee      = 'non'

LEFT OUTER JOIN participe ptc
ON  ptc.id_epreuve = epr.id_epreuve
AND ptc.statut     = 'active'

LEFT OUTER JOIN resultat res
ON res.id_epreuve = ptc.id_epreuve
AND res.id_equipe = ptc.id_equipe
AND res.statut = 'valide'
AND res.medaille IS NOT NULL

GROUP BY dis.sport
ORDER BY dis.sport;
