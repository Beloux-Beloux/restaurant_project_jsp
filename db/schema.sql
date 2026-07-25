-- Schéma PostgreSQL v2.0 — Gestion d'un restaurant
-- psql -U postgres -d restaurant_db -f schema.sql

-- Tables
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
    idtable   VARCHAR(20),
    datecom   TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_table_si_sur_place
        CHECK (
            (typecom = 'SUR_TABLE' AND idtable IS NOT NULL)
            OR (typecom = 'A_EMPORTER')
        )
);

CREATE TABLE IF NOT EXISTS ligne_commande (
    idcom     VARCHAR(20) NOT NULL,
    idplat    VARCHAR(20) NOT NULL,
    quantite  INTEGER NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (idcom, idplat)
);

CREATE TABLE IF NOT EXISTS reserver (
    idreserv        VARCHAR(20) PRIMARY KEY,
    idtable         VARCHAR(20) NOT NULL,
    date_de_reserv  TIMESTAMP NOT NULL,
    date_reserve    TIMESTAMP NOT NULL,
    nomcli          VARCHAR(100) NOT NULL
);

-- Contraintes de clés étrangères avec comportement en cascade
ALTER TABLE commande
    DROP CONSTRAINT IF EXISTS commande_idtable_fkey;
ALTER TABLE commande
    ADD CONSTRAINT commande_idtable_fkey
        FOREIGN KEY (idtable) REFERENCES table_restaurant(idtable)
        ON DELETE SET NULL;

ALTER TABLE ligne_commande
    DROP CONSTRAINT IF EXISTS ligne_commande_idcom_fkey;
ALTER TABLE ligne_commande
    ADD CONSTRAINT ligne_commande_idcom_fkey
        FOREIGN KEY (idcom) REFERENCES commande(idcom)
        ON DELETE CASCADE;

ALTER TABLE ligne_commande
    DROP CONSTRAINT IF EXISTS ligne_commande_idplat_fkey;
ALTER TABLE ligne_commande
    ADD CONSTRAINT ligne_commande_idplat_fkey
        FOREIGN KEY (idplat) REFERENCES menu(idplat)
        ON DELETE RESTRICT;

ALTER TABLE reserver
    DROP CONSTRAINT IF EXISTS reserver_idtable_fkey;
ALTER TABLE reserver
    ADD CONSTRAINT reserver_idtable_fkey
        FOREIGN KEY (idtable) REFERENCES table_restaurant(idtable)
        ON DELETE CASCADE;

-- Index optimisés pour les performances
CREATE INDEX IF NOT EXISTS idx_menu_nomplat ON menu (nomplat);
CREATE INDEX IF NOT EXISTS idx_commande_nomcli ON commande (nomcli);
CREATE INDEX IF NOT EXISTS idx_commande_datecom ON commande (datecom);
CREATE INDEX IF NOT EXISTS idx_commande_idtable ON commande (idtable);
CREATE INDEX IF NOT EXISTS idx_ligne_commande_idcom ON ligne_commande (idcom);
CREATE INDEX IF NOT EXISTS idx_ligne_commande_idplat ON ligne_commande (idplat);
CREATE INDEX IF NOT EXISTS idx_reserver_date_reserve ON reserver (date_reserve);
CREATE INDEX IF NOT EXISTS idx_reserver_idtable ON reserver (idtable);

-- Séquence auto-incrément pour les IDs
CREATE SEQUENCE IF NOT EXISTS seq_table START 1;
CREATE SEQUENCE IF NOT EXISTS seq_menu START 1;
CREATE SEQUENCE IF NOT EXISTS seq_commande START 1;
CREATE SEQUENCE IF NOT EXISTS seq_reservation START 1;