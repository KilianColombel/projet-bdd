CREATE OR REPLACE VIEW v_calendrier AS

SELECT epr.id_epreuve, disc.nom AS discipline, cat.libelle AS categorie,
       epr.phase, epr.sexe_concerne,
       CASE WHEN epr.phase = 'finale' THEN 'or, argent, bronze'
            ELSE 'aucune'
            -- CASE ?????
       END AS medailles_en_jeu, -- TODO END AS ??? 
       TRUNC(epr.heure_debut) AS date_epreuve, epr.heure_debut, epr.heure_fin,
       lieu.nom AS lieu, lieu.ville, lieu.adresse

FROM epreuve epr

JOIN categorie cat ON cat.id_categorie = epr.id_categorie
JOIN discipline disc ON disc.id_discipline = cat.id_discipline
JOIN lieu ON lieu.id_lieu = epr.id_lieu

WHERE epr.annulee = 'non';
