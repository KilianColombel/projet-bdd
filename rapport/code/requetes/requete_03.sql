SELECT epr.id_epreuve, dis.nom AS discipline, TRUNC(epr.heure_debut) AS date_epreuve

FROM epreuve epr

JOIN categorie cat  ON cat.id_categorie  = epr.id_categorie
JOIN discipline dis ON dis.id_discipline = cat.id_discipline

WHERE LOWER(dis.sport) = 'judo'
ORDER BY epr.heure_debut, epr.id_epreuve;
