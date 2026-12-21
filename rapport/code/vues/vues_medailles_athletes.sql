CREATE OR REPLACE VIEW v_medailles_athlete AS
SELECT 
    a.id_athlete,
    a.nom AS nom_athlete,
    a.prenom AS prenom_athlete,
    d.nom AS discipline,
    cat.libelle AS categorie,
    COUNT(CASE WHEN r.medaille = 'or'     THEN 1 END) AS nb_or,
    COUNT(CASE WHEN r.medaille = 'argent' THEN 1 END) AS nb_argent,
    COUNT(CASE WHEN r.medaille = 'bronze' THEN 1 END) AS nb_bronze,
    COUNT(r.medaille) AS total_medailles
FROM athlete a
JOIN compose c 
    ON a.id_athlete = c.id_athlete
JOIN resultat r 
    ON c.id_equipe = r.id_equipe
JOIN epreuve ep 
    ON r.id_epreuve = ep.id_epreuve
JOIN categorie cat 
    ON ep.id_categorie = cat.id_categorie
JOIN discipline d 
    ON cat.id_discipline = d.id_discipline
WHERE r.medaille IS NOT NULL
  AND r.statut = 'valide'
GROUP BY 
    a.id_athlete,
    a.nom,
    a.prenom,
    d.id_discipline,
    d.nom,
    cat.id_categorie,
    cat.libelle;