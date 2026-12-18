SELECT lieu.id_lieu, lieu.nom AS lieu, jour.date_epreuve

FROM lieu,
     (SELECT TRUNC(heure_debut) AS date_epreuve

      FROM epreuve

      GROUP BY TRUNC(heure_debut)
    ) jour

ORDER BY lieu.id_lieu, jour.date_epreuve;
