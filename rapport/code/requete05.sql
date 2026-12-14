SELECT UPPER(nom) || ' ' || prenom || ' Athlète ' || nationalite AS personne
FROM athlete
UNION ALL
SELECT UPPER(nom) || ' ' || prenom || ' Entraîneur ' || nationalite AS personne
FROM entraineur
ORDER BY personne ASC;