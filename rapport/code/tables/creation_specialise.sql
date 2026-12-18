CREATE TABLE specialise (
    num_carte_pro       VARCHAR(5),
    id_discipline       INTEGER,
    CONSTRAINT pk_specialise
        PRIMARY KEY (num_carte_pro, id_discipline),
    CONSTRAINT fk_specialise_entraineur
        FOREIGN KEY (num_carte_pro) REFERENCES entraineur (num_carte_pro),
    CONSTRAINT fk_specialise_discipline
        FOREIGN KEY (id_discipline) REFERENCES discipline (id_discipline)
);