CREATE OR REPLACE PROCEDURE verifier_c5_equipes AS
    nb_conflits INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_conflits
    FROM participe p1
    JOIN participe p2 ON p2.id_epreuve = p1.id_epreuve
                    AND p1.id_equipe < p2.id_equipe
    JOIN compose c1 ON c1.id_equipe = p1.id_equipe
    JOIN compose c2 ON c2.id_equipe = p2.id_equipe
                AND c2.id_athlete = c1.id_athlete
    WHERE p1.statut = 'active'
    AND p2.statut = 'active';


    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20015, 'C5 : un athlète est dans deux équipes inscrites à la même épreuve');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c5_participe
AFTER INSERT OR UPDATE ON participe
BEGIN
    verifier_c5_equipes;
END;
/