CREATE OR REPLACE PROCEDURE verifier_c6_chevauchement AS
    nb_conflits INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_conflits
    FROM participe par1
    JOIN epreuve epr1   ON epr1.id_epreuve = par1.id_epreuve
    JOIN epreuve epr2   ON epr1.id_epreuve < epr2.id_epreuve
    JOIN participe par2 ON par2.id_epreuve = epr2.id_epreuve

    WHERE par1.statut = 'active' AND par2.statut = 'active'
        AND epr1.heure_debut < epr2.heure_fin
        AND epr2.heure_debut < epr1.heure_fin
        AND (
            EXISTS (
                SELECT 1
                FROM compose comp1
                JOIN compose comp2 ON comp2.id_athlete = comp1.id_athlete

                WHERE comp1.id_equipe = par1.id_equipe
                AND   comp2.id_equipe = par2.id_equipe
            )
            OR EXISTS (
                SELECT 1
                FROM encadre enc1
                JOIN encadre enc2 ON enc2.num_carte_pro = enc1.num_carte_pro

                WHERE enc1.id_equipe = par1.id_equipe
                AND   enc2.id_equipe = par2.id_equipe
          )
      );

    IF nb_conflits > 0 THEN
        RAISE_APPLICATION_ERROR(-20016, 'C6 : Deux épreuves se chevauchent pour un athlète ou un entraîneur.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_c6_participe
AFTER INSERT OR UPDATE ON participe
BEGIN
    verifier_c6_chevauchement;
END;
/

CREATE OR REPLACE TRIGGER trg_c6_compose
AFTER INSERT OR UPDATE ON compose
BEGIN
    verifier_c6_chevauchement;
END;
/

CREATE OR REPLACE TRIGGER trg_c6_encadre
AFTER INSERT OR UPDATE ON encadre
BEGIN
    verifier_c6_chevauchement;
END;
/
