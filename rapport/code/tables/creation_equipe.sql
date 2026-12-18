CREATE TABLE equipe (
    id_equipe     INTEGER,
    id_discipline INTEGER NOT NULL,
    code_pays     VARCHAR(3) NOT NULL,
    CONSTRAINT pk_equipe PRIMARY KEY (id_equipe),
    CONSTRAINT fk_equipe_discipline 
        FOREIGN KEY (id_discipline) REFERENCES discipline (id_discipline),
    CONSTRAINT ck_equipe_code_pays CHECK (
        LENGTH(code_pays) = 3 AND code_pays = UPPER(code_pays))
);