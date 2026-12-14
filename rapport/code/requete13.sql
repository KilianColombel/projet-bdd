SELECT 
    a.id_athlete,
    a.nom,
    a.prenom
FROM athlete a
JOIN pratique p 
    ON a.id_athlete = p.id_athlete
JOIN discipline d 
    ON p.id_discipline = d.id_discipline
WHERE LOWER(d.sport) = 'natation'
GROUP BY a.id_athlete, a.nom, a.prenom
HAVING COUNT(*) = (
    SELECT COUNT(*)
    FROM discipline
    WHERE LOWER(sport) = 'natation'
)
ORDER BY a.nom, a.prenom;