CREATE OR REPLACE VIEW V_RESULTATS_VALIDES AS

SELECT  r.id_equipe, 
	    d.nom AS discipline, 
	    c.libelle AS categorie, 
	    r.id_epreuve, 
	    e.phase, 
	    TRUNC(e.heure_debut) AS date_epreuve,
	    r.classement, 
	    r.issue AS issue_sportive, 
	    r.medaille

FROM RESULTAT r, EPREUVE e, DISCIPLINE d, CATEGORIE c

WHERE r.statut = 'valide'
AND r.id_epreuve = e.id_epreuve
AND e.id_categorie = c.id_categorie
AND c.id_discipline = d.id_discipline
;
