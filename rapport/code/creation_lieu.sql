-- Capacité d'accueil exprimée en nombre de spectateurs.
CREATE TABLE lieu (
    id_lieu           INTEGER,
    nom               VARCHAR(100) NOT NULL,
    ville             VARCHAR(100) NOT NULL,
    capacite_accueil  INTEGER NOT NULL,
    adresse           VARCHAR(200) NOT NULL,
    CONSTRAINT pk_lieu PRIMARY KEY (id_lieu),
    CONSTRAINT ck_lieu_capacite CHECK (capacite_accueil >= 0)
);
