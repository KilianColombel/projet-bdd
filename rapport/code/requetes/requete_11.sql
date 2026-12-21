SELECT 
    r.medaille,
    a.nom AS nom_athlete,
    a.prenom AS prenom_athlete,
    d.nom AS discipline,
    l.nom AS lieu,
    TRUNC(ep.heure_debut) AS date_epreuve
FROM resultat r
JOIN compose c 
    ON r.id_equipe = c.id_equipe
JOIN athlete a 
    ON c.id_athlete = a.id_athlete
JOIN epreuve ep 
    ON r.id_epreuve = ep.id_epreuve
JOIN lieu l 
    ON ep.id_lieu = l.id_lieu
JOIN categorie cat 
    ON ep.id_categorie = cat.id_categorie
JOIN discipline d 
    ON cat.id_discipline = d.id_discipline
WHERE r.medaille IS NOT NULL
  AND r.statut = 'valide'
ORDER BY 
    TRUNC(ep.heure_debut),
    d.nom,
    CASE r.medaille
        WHEN 'or'     THEN 1
        WHEN 'argent' THEN 2
        WHEN 'bronze' THEN 3
    END,
    a.nom,
    a.prenom;