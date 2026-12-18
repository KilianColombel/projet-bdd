CREATE OR REPLACE PROCEDURE verifier_c3_sexe AS
    nb_conflits INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_conflits
    FROM participe par
    JOIN epreuve epr ON epr.id_epreuve = par.id_epreuve
    JOIN categorie cat ON cat.id_categorie = epr.id_categorie
    JOIN discipline dis ON dis.id_discipline = cat.id_discipline
    
    WHERE par.statut = 'active'
    AND (

        -- Dans une épreuve hommes ou femmes, aucun membre ne doit avoir l'autre sexe.
        EXISTS (
            SELECT 1
            FROM compose comp
            JOIN athlete ath ON ath.id_athlete = comp.id_athlete
            
            WHERE comp.id_equipe = par.id_equipe
            AND ((epr.sexe_concerne = 'hommes' AND ath.sexe = 'femme') OR 
                 (epr.sexe_concerne = 'femmes' AND ath.sexe = 'homme'))
        )

        -- Une équipe collective mixte doit compter les deux sexes.
        OR (epr.sexe_concerne = 'mixte' 
            AND dis.format = 'équipe'
            AND (SELECT COUNT(DISTINCT ath.sexe)
                    FROM compose comp
                    JOIN athlete ath 
                    ON ath.id_athlete = comp.id_athlete
                    WHERE comp.id_equipe = par.id_equipe) < 2
        )
    );

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20013, 'C3 : La composition est incompatible avec le sexe impose par l''epreuve.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c3_participe
AFTER INSERT OR UPDATE ON participe
BEGIN
    verifier_c3_sexe;
END;
/

CREATE OR REPLACE TRIGGER trg_c3_compose
AFTER INSERT OR UPDATE OR DELETE ON compose
BEGIN
    verifier_c3_sexe;
END;
/

CREATE OR REPLACE TRIGGER trg_c3_athlete
AFTER UPDATE OF sexe ON athlete
BEGIN
    verifier_c3_sexe;
END;
/

CREATE OR REPLACE TRIGGER trg_c3_epreuve
AFTER UPDATE OF sexe_concerne, id_categorie ON epreuve
BEGIN
    verifier_c3_sexe;
END;
/

CREATE OR REPLACE TRIGGER trg_c3_categorie
AFTER UPDATE OF id_discipline ON categorie
BEGIN
    verifier_c3_sexe;
END;
/

CREATE OR REPLACE TRIGGER trg_c3_discipline
AFTER UPDATE OF format ON discipline
BEGIN
    verifier_c3_sexe;
END;
/
