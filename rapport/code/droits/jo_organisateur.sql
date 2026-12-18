CREATE ROLE jo_organisateur;

GRANT SELECT, INSERT, UPDATE, DELETE  ON lieu       TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON discipline TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON categorie  TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON epreuve    TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON athlete    TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON equipe     TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON entraineur TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON compose    TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON encadre    TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON specialise TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON pratique   TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE, DELETE  ON resultat   TO jo_organisateur;
GRANT SELECT, INSERT, UPDATE (statut) ON participe  TO jo_organisateur;

GRANT SELECT ON v_suivi_preparation   TO jo_organisateur;
GRANT SELECT ON v_resultats_a_traiter TO jo_organisateur;

GRANT jo_public TO jo_organisateur;
