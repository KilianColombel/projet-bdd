SELECT lieu.ville
FROM lieu

JOIN epreuve epr ON epr.id_lieu = lieu.id_lieu
WHERE epr.annulee = 'non'
AND epr.sexe_concerne IN ('hommes', 'femmes')

GROUP BY lieu.ville
HAVING COUNT(DISTINCT epr.sexe_concerne) = 2
ORDER BY lieu.ville;
