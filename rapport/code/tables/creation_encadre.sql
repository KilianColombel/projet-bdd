CREATE TABLE encadre (
    num_carte_pro       VARCHAR(10),
    id_equipe           INTEGER,
    CONSTRAINT pk_encadre
        PRIMARY KEY (num_carte_pro, id_equipe),
    CONSTRAINT fk_encadre_entraineur
        FOREIGN KEY (num_carte_pro) REFERENCES entraineur (num_carte_pro),
    CONSTRAINT fk_encadre_equipe
        FOREIGN KEY (id_equipe) REFERENCES equipe (id_equipe)
);