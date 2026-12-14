CREATE TABLE RESULTAT (

    id_equipe int,
    id_epreuve int,
    medaille VARCHAR(6) CONSTRAINT ck_resultat_medaille CHECK (medaille in ('or', 'argent', 'bronze')),
    statut VARCHAR(10) DEFAULT 'provisoire' NOT NULL CONSTRAINT ck_resultat_statut CHECK (statut in ('provisoire', 'valide')),
    issue VARCHAR(11) NOT NULL CONSTRAINT ck_resultat_issue CHECK (issue in ('termine','elimine','disqualifie','abandon')),
    classement int CONSTRAINT ck_resultat_classement CHECK (classement >= 1),

    CONSTRAINT ck_resultat_issue_medaille CHECK (medaille IS NULL OR issue in ('termine','elimine') ),

    CONSTRAINT pk_resultat PRIMARY KEY (id_epreuve, id_equipe),

    -- Verifie que ce couple existe dans la table participe
    CONSTRAINT fk_resultat_participe FOREIGN KEY (id_epreuve, id_equipe) REFERENCES PARTICIPE (id_epreuve, id_equipe)    
);
