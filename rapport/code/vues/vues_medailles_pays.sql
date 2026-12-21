CREATE OR REPLACE VIEW v_medailles_pays AS
SELECT 
    eq.code_pays,
    COUNT(CASE WHEN r.medaille = 'or'     THEN 1 END) AS nb_or,
    COUNT(CASE WHEN r.medaille = 'argent' THEN 1 END) AS nb_argent,
    COUNT(CASE WHEN r.medaille = 'bronze' THEN 1 END) AS nb_bronze,
    COUNT(r.medaille) AS total_medailles
FROM equipe eq
LEFT JOIN resultat r 
    ON eq.id_equipe = r.id_equipe 
    AND r.statut = 'valide'
GROUP BY eq.code_pays;