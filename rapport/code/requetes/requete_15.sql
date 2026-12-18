SELECT  l.id_lieu,
        l.nom,
        l.ville,
        e.id_epreuve,
        TRUNC(e.heure_debut) AS date_epreuve,
        e.phase

FROM LIEU l
FULL OUTER JOIN EPREUVE e ON e.id_lieu = l.id_lieu

ORDER BY l.id_lieu, e.id_epreuve
;
