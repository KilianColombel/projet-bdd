CREATE TABLE pratique (
    id_athlete          INTEGER,
    id_discipline       INTEGER,
    CONSTRAINT pk_pratique
        PRIMARY KEY (id_athlete, id_discipline),
    CONSTRAINT fk_pratique_athlete
        FOREIGN KEY (id_athlete) REFERENCES athlete (id_athlete),
    CONSTRAINT fk_pratique_discipline
        FOREIGN KEY (id_discipline) REFERENCES discipline (id_discipline)
);