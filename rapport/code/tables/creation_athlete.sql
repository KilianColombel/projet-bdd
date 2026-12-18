CREATE TABLE athlete (
    id_athlete          INTEGER,
    nom                 VARCHAR(100) NOT NULL,
    prenom              VARCHAR(100) NOT NULL,
    taille              NUMBER,
    date_naissance      DATE NOT NULL,
    sexe                VARCHAR(5) NOT NULL,
    poids               NUMBER,
    nationalite         VARCHAR(3) NOT NULL,
    CONSTRAINT pk_athlete PRIMARY KEY (id_athlete),
    CONSTRAINT ck_athlete_nationalite CHECK (
        LENGTH(nationalite) = 3 AND nationalite = UPPER(nationalite)),
    CONSTRAINT ck_athlete_taille CHECK (taille > 0),
    CONSTRAINT ck_athlete_poids CHECK (poids > 0),
    CONSTRAINT ck_athlete_sexe CHECK (sexe IN ('homme', 'femme'))
);