SELECT 
    eq.id_equipe,
    eq.code_pays,
    eq.id_discipline,
    COUNT(enc.num_carte_pro) AS nb_entraineurs
FROM equipe eq
LEFT JOIN encadre enc 
    ON eq.id_equipe = enc.id_equipe
GROUP BY eq.id_equipe, eq.code_pays, eq.id_discipline
ORDER BY eq.id_equipe;