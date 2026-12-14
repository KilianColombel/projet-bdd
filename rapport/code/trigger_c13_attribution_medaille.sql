CREATE OR REPLACE TRIGGER c13_attribution_medaille
BEFORE INSERT OR UPDATE ON RESULTAT

FOR EACH ROW
DECLARE
    e_phase EPREUVE.phase%type;

BEGIN 

    SELECT phase INTO e_phase
    FROM EPREUVE
    WHERE id_epreuve = :NEW.id_epreuve
    ;

    IF ((:NEW.issue = 'termine' OR :NEW.issue = 'elimine') AND e_phase = 'finale') THEN
        IF (:NEW.classement = 1) THEN
            :NEW.medaille := 'or';
        ELSIF (:NEW.classement = 2) THEN 
            :NEW.medaille := 'argent';
        ELSIF (:NEW.classement = 3) THEN 
            :NEW.medaille := 'bronze';
        ELSE 
            :NEW.medaille := NULL;
        END IF;
    ELSE 
        :NEW.medaille := NULL;
    END IF;

END;
/
