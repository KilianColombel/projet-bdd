CREATE OR REPLACE TRIGGER c7_composition
BEFORE INSERT OR DELETE OR UPDATE ON compose
FOR EACH ROW
DECLARE
    v_count  INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM participe
    WHERE id_equipe IN (
        :OLD.id_equipe, 
        :NEW.id_equipe
    );

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20017, 'C7 : composition figée après la première inscription');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER c7_effectifs
BEFORE UPDATE OF effectif_min, effectif_max ON discipline
FOR EACH ROW
DECLARE
    v_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM participe p
    JOIN EQUIPE e ON e.id_equipe = p.id_equipe
    WHERE e.id_discipline = :OLD.id_discipline;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20017, 'C7 : limites d''effectif figées après la première inscription');
    END IF;
END;
/