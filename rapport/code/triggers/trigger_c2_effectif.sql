CREATE OR REPLACE PROCEDURE verifier_c2_effectif AS
    nb_conflits INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_conflits
    FROM participe p
    WHERE p.statut = 'active'
    AND NOT EXISTS (
        SELECT 1
        FROM encadre enc
        WHERE enc.id_equipe = p.id_equipe
    );

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'C2 : une équipe inscrite n''a aucun entraîneur');
    END IF;

    SELECT COUNT(*) INTO nb_conflits
    FROM participe p
    JOIN equipe e ON e.id_equipe = p.id_equipe
    JOIN discipline d ON d.id_discipline = e.id_discipline
    WHERE p.statut = 'active'
    AND (
        SELECT COUNT(*)
        FROM compose c
        WHERE c.id_equipe = e.id_equipe
    ) NOT BETWEEN d.effectif_min AND d.effectif_max;

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'C2 : effectif hors des limites de la discipline');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c2_participe
AFTER INSERT OR UPDATE ON participe
BEGIN
    verifier_c2_effectif;
END;
/

CREATE OR REPLACE TRIGGER trg_c2_encadre
AFTER DELETE OR UPDATE ON encadre
BEGIN
    verifier_c2_effectif;
END;
/