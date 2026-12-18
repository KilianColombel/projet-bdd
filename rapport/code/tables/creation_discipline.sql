CREATE TABLE discipline (
    id_discipline INTEGER,
    nom           VARCHAR(20) NOT NULL,
    sport         VARCHAR(20) NOT NULL,
    format        VARCHAR(10) NOT NULL,
    effectif_min  INTEGER NOT NULL,
    effectif_max  INTEGER NOT NULL,
    description   VARCHAR(100) NOT NULL,
    
    CONSTRAINT pk_discipline PRIMARY KEY (id_discipline),
    CONSTRAINT ck_discipline_effectifs CHECK (effectif_min <= effectif_max),
    CONSTRAINT ck_discipline_format CHECK (
        (format = 'individuel' AND effectif_min = 1 AND effectif_max = 1)
        OR (format = 'équipe' AND effectif_min >= 2)
    )
);
