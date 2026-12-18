CREATE ROLE jo_public;

GRANT SELECT ON v_calendrier        TO jo_public;
GRANT SELECT ON v_resultats_valides TO jo_public;
GRANT SELECT ON v_medailles_pays    TO jo_public;
GRANT SELECT ON v_medailles_athlete TO jo_public;
