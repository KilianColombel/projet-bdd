CREATE OR REPLACE TRIGGER c10_verif_resultat 
BEFORE INSERT ON RESULTAT 

FOR EACH ROW
DECLARE
p_statut PARTICIPE.statut%TYPE;
e_annulee EPREUVE.annulee%TYPE;
e_heure_fin EPREUVE.heure_fin%TYPE;

BEGIN

    SELECT statut INTO p_statut
    FROM PARTICIPE
    WHERE id_epreuve = :NEW.id_epreuve
    AND id_equipe = :NEW.id_equipe;

    IF (p_statut != 'active') THEN
        RAISE_APPLICATION_ERROR(-20001, 'C10 : impossible de saisir un resultat, l''inscription de l''equipe a cette epreuve est annulee');
    END IF;

    SELECT annulee, heure_fin INTO e_annulee, e_heure_fin
    FROM EPREUVE
    WHERE id_epreuve = :NEW.id_epreuve;

    IF (e_annulee = 'oui') THEN
        RAISE_APPLICATION_ERROR(-20002, 'C10 : impossible de saisir un resultat, l''epreuve a ete annulee'); 
    END IF;

    IF (e_heure_fin > SYSDATE) THEN 
        RAISE_APPLICATION_ERROR(-20003, 'C10 : impossible de saisir un resultat, l''epreuve n''est pas encore terminee');
    END IF;

    :NEW.statut := 'provisoire';
END;
/
