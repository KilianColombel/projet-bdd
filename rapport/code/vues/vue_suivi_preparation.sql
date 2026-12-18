CREATE OR REPLACE VIEW v_suivi_preparation AS

SELECT cal.id_epreuve, cal.discipline, cal.categorie,
       cal.date_epreuve, cal.heure_debut, cal.heure_fin,
       cal.lieu, cal.ville, cal.adresse

FROM v_calendrier cal

WHERE cal.heure_debut > SYSDATE
AND NOT EXISTS (
    SELECT 1
    FROM participe part
    WHERE part.id_epreuve = cal.id_epreuve
    AND part.statut = 'active'
);
