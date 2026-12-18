CREATE TABLE categorie (
    id_categorie  INTEGER,
    id_discipline INTEGER NOT NULL,
    libelle       VARCHAR(100) NOT NULL,
    poids_min     NUMBER,
    poids_max     NUMBER,
    
    CONSTRAINT pk_categorie PRIMARY KEY (id_categorie),
    CONSTRAINT fk_categorie_discipline
        FOREIGN KEY (id_discipline) REFERENCES discipline (id_discipline),
    CONSTRAINT uq_categorie_libelle UNIQUE (id_discipline, libelle),
    CONSTRAINT ck_categorie_poids_min CHECK (poids_min >= 0),
    CONSTRAINT ck_categorie_poids_max CHECK (poids_max > 0),
    CONSTRAINT ck_categorie_poids_ordre CHECK (poids_min < poids_max)
);
