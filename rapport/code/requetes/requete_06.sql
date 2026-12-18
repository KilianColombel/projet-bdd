SELECT lieu.id_lieu, lieu.nom AS lieu, lieu.ville
FROM lieu

WHERE EXISTS (
    SELECT *
    FROM epreuve epr

    WHERE epr.id_lieu = lieu.id_lieu
    AND epr.phase = 'finale'
    AND epr.annulee = 'non'
)
ORDER BY lieu.nom, lieu.id_lieu;
