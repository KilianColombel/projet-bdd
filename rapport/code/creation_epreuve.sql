-- date_epreuve contient le jour à minuit.
-- heure_debut et heure_fin contiennent aussi la date.
CREATE TABLE epreuve (
    id_epreuve    INTEGER,
    date_epreuve  DATE NOT NULL,
    heure_debut   DATE NOT NULL,
    heure_fin     DATE NOT NULL,
    phase         VARCHAR(40) NOT NULL,
    sexe_concerne VARCHAR(6) NOT NULL,
    annulee       VARCHAR(3) DEFAULT 'non' NOT NULL,
    id_lieu       INTEGER NOT NULL,
    id_categorie  INTEGER NOT NULL,
    CONSTRAINT pk_epreuve PRIMARY KEY (id_epreuve),
    CONSTRAINT fk_epreuve_lieu 
        FOREIGN KEY (id_lieu) REFERENCES lieu (id_lieu),
    CONSTRAINT fk_epreuve_categorie 
        FOREIGN KEY (id_categorie) REFERENCES categorie (id_categorie),
    CONSTRAINT ck_epreuve_sexe    
        CHECK (sexe_concerne IN ('hommes', 'femmes', 'mixte')),
    CONSTRAINT ck_epreuve_annulee CHECK (annulee IN ('oui', 'non')),
    CONSTRAINT ck_epreuve_creneau CHECK (heure_debut < heure_fin)
);
