-- Données de test - Gestion d'un restaurant
-- À exécuter APRÈS schema.sql :
-- sudo -u postgres psql -d restaurant_db -f db/seed.sql

-- ============================
-- TABLE_RESTAURANT
-- ============================
INSERT INTO table_restaurant (idtable, designation, occupation) VALUES
('T01', 'Table 01 - Terrasse', FALSE),
('T02', 'Table 02 - Terrasse', FALSE),
('T03', 'Table 03 - Salle principale', TRUE),
('T04', 'Table 04 - Salle principale', FALSE),
('T05', 'Table 05 - VIP', FALSE);

-- ============================
-- MENU
-- ============================
INSERT INTO menu (idplat, nomplat, pu) VALUES
('P01', 'Jus naturel', 1500),
('P02', 'Mine sao poulet', 10000),
('P03', 'Riz au poulet', 8000),
('P04', 'Romazava', 12000),
('P05', 'Ravitoto porc', 11000),
('P06', 'Brochette de zébu', 9500),
('P07', 'Soupe chinoise', 6000),
('P08', 'Salade composée', 5000),
('P09', 'Poisson grillé', 15000),
('P10', 'Dessert du jour', 3000);

-- ============================
-- COMMANDE (en-têtes) - réparties sur les 6 derniers mois pour l'histogramme
-- ============================
INSERT INTO commande (idcom, nomcli, typecom, idtable, datecom) VALUES
('A0050', 'RAKOTO', 'SUR_TABLE', 'T03', NOW() - INTERVAL '5 months'),
('A0051', 'RASOA', 'A_EMPORTER', NULL, NOW() - INTERVAL '4 months'),
('A0052', 'ANDRY', 'SUR_TABLE', 'T01', NOW() - INTERVAL '4 months'),
('A0053', 'HERY', 'SUR_TABLE', 'T02', NOW() - INTERVAL '3 months'),
('A0054', 'MIORA', 'A_EMPORTER', NULL, NOW() - INTERVAL '2 months'),
('A0055', 'FANOMEZANTSOA', 'SUR_TABLE', 'T04', NOW() - INTERVAL '1 month'),
('A0056', 'MARIA', 'SUR_TABLE', 'T03', NOW());

-- ============================
-- LIGNE_COMMANDE (détail plats + quantités)
-- ============================
INSERT INTO ligne_commande (idcom, idplat, quantite) VALUES
-- A0050
('A0050', 'P02', 2),
('A0050', 'P01', 2),
-- A0051
('A0051', 'P03', 1),
('A0051', 'P08', 1),
-- A0052
('A0052', 'P04', 2),
('A0052', 'P01', 3),
-- A0053
('A0053', 'P06', 3),
('A0053', 'P07', 1),
-- A0054
('A0054', 'P09', 1),
('A0054', 'P10', 1),
-- A0055
('A0055', 'P05', 2),
('A0055', 'P02', 1),
('A0055', 'P01', 2),
-- A0056 (correspond à l'exemple du sujet)
('A0056', 'P01', 3),
('A0056', 'P02', 2);

-- ============================
-- RESERVER
-- ============================
INSERT INTO reserver (idreserv, idtable, date_de_reserv, date_reserve, nomcli) VALUES
('R001', 'T05', NOW(), NOW() + INTERVAL '1 day', 'TAHIANA'),
('R002', 'T01', NOW(), NOW() + INTERVAL '2 days' + INTERVAL '3 hours', 'NIRINA'),
('R003', 'T04', NOW(), NOW() + INTERVAL '5 hours', 'ZO');
