SELECT lieu.id_lieu, lieu.nom AS lieu, lieu.ville,
       epr.id_epreuve, TRUNC(epr.heure_debut) AS date_epreuve, epr.phase
FROM lieu

LEFT OUTER JOIN epreuve epr ON epr.id_lieu = lieu.id_lieu

ORDER BY lieu.id_lieu, epr.heure_debut, epr.id_epreuve;
