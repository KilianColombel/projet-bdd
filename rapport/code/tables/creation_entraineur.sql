CREATE TABLE entraineur (
    num_carte_pro          VARCHAR(5),
    nom                    VARCHAR(100) NOT NULL,
    prenom                 VARCHAR(100) NOT NULL,
    date_naissance         DATE NOT NULL,
    nationalite            VARCHAR(3) NOT NULL,
    CONSTRAINT pk_entraineur PRIMARY KEY (num_carte_pro),
    CONSTRAINT ck_entraineur_nationalite CHECK (
        LENGTH(nationalite) = 3 AND nationalite = UPPER(nationalite)),
    CONSTRAINT ck_entraineur_num_carte_pro CHECK (
        LENGTH(num_carte_pro) = 5)
);