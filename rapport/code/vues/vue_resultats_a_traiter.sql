CREATE OR REPLACE VIEW V_RESULTATS_A_TRAITER AS

SELECT  p.id_epreuve,
        p.id_equipe, 
        d.nom AS discipline,
        c.libelle AS categorie, 
        CASE 
            WHEN r.statut IS NULL THEN 'a saisir'
            WHEN r.statut = 'provisoire' THEN 'a valider'
        END AS action

FROM PARTICIPE p 
LEFT JOIN RESULTAT r ON p.id_equipe = r.id_equipe AND p.id_epreuve = r.id_epreuve
JOIN EPREUVE e ON e.id_epreuve = p.id_epreuve
JOIN CATEGORIE c ON c.id_categorie = e.id_categorie
JOIN DISCIPLINE d ON d.id_discipline = c.id_discipline

WHERE p.statut = 'active'
AND e.annulee != 'oui'
AND e.heure_fin <= SYSDATE
AND (r.statut IS NULL OR r.statut != 'valide')
;
