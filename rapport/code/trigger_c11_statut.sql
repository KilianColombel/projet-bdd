CREATE OR REPLACE TRIGGER c11_statut
BEFORE DELETE OR UPDATE ON RESULTAT

FOR EACH ROW
DECLARE


BEGIN

IF (:OLD.statut = 'valide') THEN 
    IF DELETING THEN 
        RAISE_APPLICATION_ERROR(-20005, 'C11 : impossible de supprimer quand le statut est valide');
    END IF;

    IF UPDATING THEN

        IF (:NEW.id_equipe != :OLD.id_equipe 
            OR :NEW.id_epreuve != :OLD.id_epreuve
            OR (:NEW.classement != :OLD.classement 
                OR (:OLD.classement IS NULL AND :NEW.classement IS NOT NULL)
                OR (:OLD.classement IS NOT NULL AND :NEW.classement IS NULL) 
                )
            OR (:NEW.medaille != :OLD.medaille 
                OR (:OLD.medaille IS NULL AND :NEW.medaille IS NOT NULL)
                OR (:OLD.medaille IS NOT NULL AND :NEW.medaille IS NULL) 
                )
            OR :NEW.issue != :OLD.issue
        ) THEN

            RAISE_APPLICATION_ERROR(-20006, 'C11 : impossible de modifier les colonnes de la table quand le statut est valide');
        END IF;

    END IF;

END IF;
END;
/
