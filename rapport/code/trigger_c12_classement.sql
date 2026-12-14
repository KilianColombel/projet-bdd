CREATE OR REPLACE TRIGGER c12_classement
BEFORE INSERT OR UPDATE OF classement ON RESULTAT

FOR EACH ROW
DECLARE 
nb_inscrits_actifs NUMBER;

BEGIN 

SELECT COUNT(id_epreuve) INTO nb_inscrits_actifs
FROM PARTICIPE
WHERE statut = 'active'
AND id_epreuve = :NEW.id_epreuve
;

IF (:NEW.classement > nb_inscrits_actifs) THEN
    RAISE_APPLICATION_ERROR(-20004, 'C12 : classement > nombre d''inscrits actifs a l''epreuve');
END IF;

END;
/
