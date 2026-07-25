-- Schéma PostgreSQL - Gestion d'un restaurant
-- À exécuter : psql -U postgres -d restaurant_db -f schema.sql

CREATE TABLE IF NOT EXISTS table_restaurant (
    idtable      VARCHAR(20) PRIMARY KEY,
    designation  VARCHAR(100) NOT NULL,
    occupation   BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS menu (
    idplat   VARCHAR(20) PRIMARY KEY,
    nomplat  VARCHAR(150) NOT NULL,
    pu       INTEGER NOT NULL CHECK (pu >= 0)
);

CREATE TABLE IF NOT EXISTS commande (
    idcom     VARCHAR(20) PRIMARY KEY,
    nomcli    VARCHAR(100) NOT NULL,
    typecom   VARCHAR(20) NOT NULL CHECK (typecom IN ('SUR_TABLE', 'A_EMPORTER')),
    idtable   VARCHAR(20) REFERENCES table_restaurant(idtable),
    datecom   TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_table_si_sur_place
        CHECK (
            (typecom = 'SUR_TABLE' AND idtable IS NOT NULL)
            OR (typecom = 'A_EMPORTER')
        )
);

-- Détail des plats commandés (nécessaire car une commande contient plusieurs plats + quantités)
CREATE TABLE IF NOT EXISTS ligne_commande (
    idcom     VARCHAR(20) REFERENCES commande(idcom) ON DELETE CASCADE,
    idplat    VARCHAR(20) REFERENCES menu(idplat),
    quantite  INTEGER NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (idcom, idplat)
);

CREATE TABLE IF NOT EXISTS reserver (
    idreserv        VARCHAR(20) PRIMARY KEY,
    idtable         VARCHAR(20) REFERENCES table_restaurant(idtable),
    date_de_reserv  TIMESTAMP NOT NULL,  -- date à laquelle la réservation est enregistrée
    date_reserve    TIMESTAMP NOT NULL,  -- date/heure pour laquelle la table est bloquée
    nomcli          VARCHAR(100) NOT NULL
);

-- Index utiles pour les recherches LIKE et les filtres par date
CREATE INDEX IF NOT EXISTS idx_menu_nomplat ON menu (nomplat);
CREATE INDEX IF NOT EXISTS idx_commande_nomcli ON commande (nomcli);
CREATE INDEX IF NOT EXISTS idx_commande_datecom ON commande (datecom);
CREATE INDEX IF NOT EXISTS idx_reserver_date_reserve ON reserver (date_reserve);
