CREATE OR REPLACE PROCEDURE verifier_c1_discipline AS
    nb_conflits INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_conflits
    FROM participe p
    JOIN equipe e ON e.id_equipe = p.id_equipe
    JOIN epreuve ep ON ep.id_epreuve = p.id_epreuve
    JOIN categorie cat ON cat.id_categorie = ep.id_categorie
    WHERE e.id_discipline != cat.id_discipline;

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'C1 : équipe inscrite à une épreuve d''une autre discipline');
    END IF;

    SELECT COUNT(*) INTO nb_conflits
    FROM participe p
    JOIN equipe e ON e.id_equipe = p.id_equipe
    JOIN compose c ON c.id_equipe = e.id_equipe
    WHERE NOT EXISTS (
        SELECT 1
        FROM pratique pr
        WHERE pr.id_athlete = c.id_athlete
        AND pr.id_discipline = e.id_discipline
    );

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'C1 : un membre ne pratique pas la discipline de son équipe');
    END IF;

    SELECT COUNT(*) INTO nb_conflits
    FROM participe p
    JOIN equipe e ON e.id_equipe = p.id_equipe
    JOIN encadre enc ON enc.id_equipe = e.id_equipe
    WHERE NOT EXISTS (
        SELECT 1
        FROM specialise s
        WHERE s.num_carte_pro = enc.num_carte_pro
        AND s.id_discipline = e.id_discipline
    );

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'C1 : un entraîneur n''est pas spécialisé dans la discipline de son équipe');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_participe
AFTER INSERT OR UPDATE ON participe
BEGIN
    verifier_c1_discipline;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_encadre
AFTER INSERT OR UPDATE ON encadre
BEGIN
    verifier_c1_discipline;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_pratique
AFTER DELETE OR UPDATE ON pratique
BEGIN
    verifier_c1_discipline;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_specialise
AFTER DELETE OR UPDATE ON specialise
BEGIN
    verifier_c1_discipline;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_equipe
AFTER UPDATE OF id_discipline ON equipe
BEGIN
    verifier_c1_discipline;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_epreuve
AFTER UPDATE OF id_categorie ON epreuve
BEGIN
    verifier_c1_discipline;
END;
/

CREATE OR REPLACE TRIGGER trg_c1_categorie
AFTER UPDATE OF id_discipline ON categorie
BEGIN
    verifier_c1_discipline;
END;
/