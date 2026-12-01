-- Le Vélo Solidaire : base d'exercice (cahier 4, bootcamp Développement IA et cybersécurité)
-- Version SQL Server (SSMS).

CREATE TABLE velos (
  id INTEGER PRIMARY KEY,
  numero VARCHAR(10) NOT NULL,
  provenance VARCHAR(20) NOT NULL,      -- don, police, entreprise
  type_velo VARCHAR(20) NOT NULL,       -- classique, electrique
  date_arrivee DATE NOT NULL,
  statut VARCHAR(20) NOT NULL,          -- atelier, en_vente, vendu, demonte
  prix_vente DECIMAL(6,2),
  date_vente DATE
);

CREATE TABLE participants (
  id INTEGER PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  prenom VARCHAR(50) NOT NULL,
  commune VARCHAR(50) NOT NULL,
  cpas BIT NOT NULL                         -- 0 = non, 1 = oui
);

CREATE TABLE ateliers (
  id INTEGER PRIMARY KEY,
  titre VARCHAR(80) NOT NULL,
  date_atelier DATE NOT NULL,
  places INTEGER NOT NULL
);

CREATE TABLE inscriptions (
  id INTEGER PRIMARY KEY,
  atelier_id INTEGER NOT NULL REFERENCES ateliers(id),
  participant_id INTEGER NOT NULL REFERENCES participants(id),
  date_inscription DATE NOT NULL
);

INSERT INTO velos VALUES
 (1,  'VS-0601', 'don',        'classique',  '2026-09-02', 'vendu',    85.00,  '2026-10-03'),
 (2,  'VS-0602', 'police',     'classique',  '2026-09-02', 'vendu',    60.00,  '2026-10-10'),
 (3,  'VS-0603', 'don',        'electrique', '2026-09-09', 'vendu',    450.00, '2026-10-17'),
 (4,  'VS-0604', 'entreprise', 'classique',  '2026-09-15', 'en_vente', 120.00, NULL),
 (5,  'VS-0605', 'don',        'classique',  '2026-09-22', 'demonte',  NULL,   NULL),
 (6,  'VS-0606', 'police',     'classique',  '2026-09-29', 'en_vente', 45.00,  NULL),
 (7,  'VS-0607', 'don',        'classique',  '2026-10-06', 'vendu',    95.00,  '2026-11-04'),
 (8,  'VS-0608', 'don',        'electrique', '2026-10-06', 'atelier',  NULL,   NULL),
 (9,  'VS-0609', 'entreprise', 'classique',  '2026-10-13', 'en_vente', 75.00,  NULL),
 (10, 'VS-0610', 'police',     'classique',  '2026-10-20', 'atelier',  NULL,   NULL),
 (11, 'VS-0611', 'don',        'classique',  '2026-10-27', 'en_vente', 70.00,  NULL),
 (12, 'VS-0612', 'don',        'classique',  '2026-11-03', 'atelier',  NULL,   NULL);

INSERT INTO participants VALUES
 (1, 'Lemaire', 'Rosa',   'Charleroi',    0),
 (2, 'Haddad',  'Karim',  'Marcinelle',   1),
 (3, 'Noël',    'Julie',  'Gilly',        0),
 (4, 'Peeters', 'Marc',   'Charleroi',    0),
 (5, 'Diallo',  'Inès',   'Jumet',        1),
 (6, 'Dubois',  'Sarah',  'Charleroi',    0),
 (7, 'Martin',  'Luc',    'Montignies',   0),
 (8, 'Simon',   'Léa',    'Charleroi',    1);

INSERT INTO ateliers VALUES
 (1, 'Entretien de base',   '2026-11-17', 8),
 (2, 'Crevaisons et freins', '2026-11-19', 8),
 (3, 'Atelier libre',       '2026-11-21', 10);

INSERT INTO inscriptions VALUES
 (1,  1, 1, '2026-11-02'),
 (2,  1, 2, '2026-11-02'),
 (3,  1, 3, '2026-11-04'),
 (4,  1, 4, '2026-11-05'),
 (5,  2, 1, '2026-11-03'),
 (6,  2, 6, '2026-11-06'),
 (7,  2, 7, '2026-11-06'),
 (8,  2, 2, '2026-11-09'),
 (9,  3, 4, '2026-11-10'),
 (10, 1, 1, '2026-11-12');

SELECT 'velos' AS table_name, COUNT(*) AS nombre FROM velos
UNION ALL
SELECT 'participants', COUNT(*) FROM participants
UNION ALL
SELECT 'ateliers', COUNT(*) FROM ateliers
UNION ALL
SELECT 'inscriptions', COUNT(*) FROM inscriptions;
