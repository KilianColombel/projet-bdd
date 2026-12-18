CREATE TABLE PARTICIPE (

    date_inscription DATE DEFAULT SYSDATE NOT NULL,
    statut VARCHAR(6) DEFAULT 'active' NOT NULL CONSTRAINT ck_participe_statut CHECK (statut in ('active', 'annule')),
    id_epreuve int,
    id_equipe int,

    CONSTRAINT pk_participe PRIMARY KEY (id_epreuve, id_equipe),

    CONSTRAINT fk_participe_epreuve FOREIGN KEY (id_epreuve) REFERENCES EPREUVE (id_epreuve),
    CONSTRAINT fk_participe_equipe FOREIGN KEY (id_equipe) REFERENCES EQUIPE (id_equipe)
);
