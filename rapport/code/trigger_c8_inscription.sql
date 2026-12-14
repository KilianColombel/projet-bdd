CREATE OR REPLACE TRIGGER c8_inscription
BEFORE INSERT OR UPDATE OR DELETE ON PARTICIPE

FOR EACH ROW
DECLARE
    e_heure_debut EPREUVE.heure_debut%type;


BEGIN

    IF DELETING THEN
        RAISE_APPLICATION_ERROR(-20007, 'C8 : On ne peut pas supprimer une inscription');
    END IF;

    SELECT heure_debut INTO e_heure_debut
    FROM EPREUVE
    WHERE id_epreuve = :NEW.id_epreuve
    ;

    IF INSERTING THEN
        IF (e_heure_debut <= SYSDATE) THEN
            RAISE_APPLICATION_ERROR(-20008, 'C8 : impossible de creer une inscription, l''epreuve a deja commence');
        END IF;
    END IF;

    IF UPDATING THEN
        IF (:OLD.id_equipe != :NEW.id_equipe OR :OLD.id_epreuve != :NEW.id_epreuve OR :OLD.date_inscription != :NEW.date_inscription) THEN
            RAISE_APPLICATION_ERROR(-20009, 'C8 : impossible de modifier autre chose que le statut');
        ELSIF (e_heure_debut <= SYSDATE AND :OLD.statut != :NEW.statut) THEN
            RAISE_APPLICATION_ERROR(-20010, 'C8 : impossible de modifier le statut quand l''epreuve a deja commence');
        END IF;
    END IF;


END;
/
