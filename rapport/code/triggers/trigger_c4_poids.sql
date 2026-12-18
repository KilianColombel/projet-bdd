CREATE OR REPLACE PROCEDURE verifier_c4_poids AS
    nb_conflits INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_conflits
    FROM participe par

    JOIN epreuve epr   ON epr.id_epreuve   = par.id_epreuve
    JOIN categorie cat ON cat.id_categorie = epr.id_categorie
    JOIN compose comp  ON comp.id_equipe   = par.id_equipe
    JOIN athlete ath   ON ath.id_athlete   = comp.id_athlete

    WHERE par.statut = 'active'
    AND (cat.poids_min IS NOT NULL OR cat.poids_max IS NOT NULL)
    AND (ath.poids IS NULL OR ath.poids <= cat.poids_min OR ath.poids > cat.poids_max);

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20014, 'C4 : Le poids est manquant ou hors catégorie.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c4_participe
AFTER INSERT OR UPDATE ON participe
BEGIN
    verifier_c4_poids;
END;
/

CREATE OR REPLACE TRIGGER trg_c4_compose
AFTER INSERT OR UPDATE OR DELETE ON compose
BEGIN
    verifier_c4_poids;
END;
/

CREATE OR REPLACE TRIGGER trg_c4_athlete
AFTER UPDATE OF poids ON athlete
BEGIN
    verifier_c4_poids;
END;
/

CREATE OR REPLACE TRIGGER trg_c4_epreuve
AFTER UPDATE OF id_categorie ON epreuve
BEGIN
    verifier_c4_poids;
END;
/

CREATE OR REPLACE TRIGGER trg_c4_categorie
AFTER UPDATE OF poids_min, poids_max ON categorie
BEGIN
    verifier_c4_poids;
END;
/
