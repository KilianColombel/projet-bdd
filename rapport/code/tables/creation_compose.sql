CREATE TABLE compose (
    id_athlete        INTEGER,
    id_equipe         INTEGER,
    CONSTRAINT pk_compose
        PRIMARY KEY (id_athlete, id_equipe),
    CONSTRAINT fk_compose_athlete
        FOREIGN KEY (id_athlete) REFERENCES athlete (id_athlete),
    CONSTRAINT fk_compose_equipe
        FOREIGN KEY (id_equipe) REFERENCES equipe (id_equipe)
);