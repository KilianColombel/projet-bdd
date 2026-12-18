CREATE TABLE lieu (
    id_lieu           INTEGER,
    nom               VARCHAR(20) NOT NULL,
    ville             VARCHAR(20) NOT NULL,
    capacite_accueil  INTEGER NOT NULL,
    adresse           VARCHAR(60) NOT NULL,
    
    CONSTRAINT pk_lieu PRIMARY KEY (id_lieu),
    CONSTRAINT ck_lieu_capacite CHECK (capacite_accueil >= 0)
);
