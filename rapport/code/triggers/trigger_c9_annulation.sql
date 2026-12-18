CREATE OR REPLACE TRIGGER trg_c9_epreuve
BEFORE INSERT OR UPDATE OR DELETE ON epreuve
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        IF :NEW.annulee = 'oui' THEN
            RAISE_APPLICATION_ERROR(-20019, 'C9 : Une nouvelle épreuve doit être non annulée.');
        END IF;

    ELSIF DELETING THEN
        IF :OLD.annulee = 'oui' THEN
            RAISE_APPLICATION_ERROR(-20020, 'C9 : Une épreuve annulée ne peut pas être supprimée.');
        END IF;

    ELSE
        IF :NEW.heure_debut <> :OLD.heure_debut 
        OR :NEW.heure_fin   <> :OLD.heure_fin THEN
            RAISE_APPLICATION_ERROR(-20021, 'C9 : Le créneau ne peut pas être modifié.');
        END IF;

        IF :OLD.annulee  = 'oui' 
        AND :NEW.annulee = 'non' THEN
            RAISE_APPLICATION_ERROR(-20022, 'C9 : L''annulation est définitive.');
        END IF;

        IF :OLD.annulee  = 'non' 
        AND :NEW.annulee = 'oui'
        AND SYSDATE >= :OLD.heure_debut THEN
            RAISE_APPLICATION_ERROR(-20023, 'C9 : L''épreuve a déjà commencé.');
        END IF;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c9_annuler_inscriptions
AFTER UPDATE OF annulee ON epreuve
BEGIN
    UPDATE participe
    SET statut = 'annule'
    WHERE statut = 'active'
    AND id_epreuve IN (
        SELECT id_epreuve FROM epreuve WHERE annulee = 'oui'
    );
END;
/

CREATE OR REPLACE TRIGGER trg_c9_participe
BEFORE INSERT OR UPDATE ON participe
FOR EACH ROW
DECLARE
    est_annulee epreuve.annulee%TYPE;
BEGIN
    IF INSERTING OR :NEW.statut = 'active' THEN
        SELECT annulee INTO est_annulee
        FROM epreuve
        
        WHERE id_epreuve = :NEW.id_epreuve
        FOR UPDATE;

        IF est_annulee = 'oui' THEN
            RAISE_APPLICATION_ERROR(-20024, 'C9 : Inscription impossible à une épreuve annulée.');
        END IF;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c9_resultat
BEFORE UPDATE OF id_epreuve, id_equipe ON resultat
FOR EACH ROW
DECLARE
    nb_inscriptions INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_inscriptions
    FROM participe par

    JOIN epreuve epr ON epr.id_epreuve = par.id_epreuve

    WHERE par.id_epreuve = :NEW.id_epreuve 
    AND   par.id_equipe  = :NEW.id_equipe
    AND   par.statut     = 'active' 
    AND   epr.annulee    = 'non' 
    AND   epr.heure_fin <= SYSDATE;

    IF nb_inscriptions = 0 THEN
        RAISE_APPLICATION_ERROR(-20025, 'C9 : Une inscription active à une épreuve terminée et non annulée est exigée.');
    END IF;
END;
/
