SELECT  discipline,
        COUNT(*) AS nombre_resultat,
        MIN(classement) AS meilleur_classement,
        ROUND(AVG(classement), 2) AS moyen_classement,
        MAX(classement) AS pire_classement

FROM V_RESULTATS_VALIDES 

GROUP BY discipline
;
