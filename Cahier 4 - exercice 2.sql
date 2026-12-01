-- Cahier 4 - Exercice 2 : Requetes SQL
-- A executer apres le chargement de Cahier 4 - velo-solidaire.sql.

-- 1. Velos en vente, du moins cher au plus cher.
SELECT numero, prix_vente
FROM velos
WHERE statut = 'en_vente'
ORDER BY prix_vente, numero;
-- Renvoie les numeros et prix des velos actuellement en vente, classes par prix croissant.

-- 2. Nombre de velos par provenance.
SELECT provenance, COUNT(*) AS nombre_velos
FROM velos
GROUP BY provenance
ORDER BY provenance;
-- Renvoie le nombre de velos provenant de chaque source.

-- 3. Velos vendus en octobre 2026 et total des ventes du mois.
;WITH ventes_octobre AS (
    SELECT numero, date_vente, prix_vente
    FROM velos
    WHERE statut = 'vendu'
      AND date_vente >= '20261001'
      AND date_vente < '20261101'
),
resultat AS (
    SELECT numero, date_vente, prix_vente, 0 AS ordre
    FROM ventes_octobre
    UNION ALL
    SELECT 'TOTAL', CAST(NULL AS DATE), SUM(prix_vente), 1
    FROM ventes_octobre
)
SELECT numero, date_vente, prix_vente
FROM resultat
ORDER BY ordre, date_vente, numero;
-- Renvoie les velos vendus en octobre et une ligne TOTAL avec le montant cumule.

-- 4. Participants inscrits a l'atelier « Crevaisons et freins », tries par nom.
SELECT p.prenom, p.nom
FROM participants AS p
JOIN inscriptions AS i ON i.participant_id = p.id
JOIN ateliers AS a ON a.id = i.atelier_id
WHERE a.titre = N'Crevaisons et freins'
ORDER BY p.nom, p.prenom;
-- Renvoie les prenoms et noms des participants inscrits a cet atelier.

-- 5. Places restantes par atelier, y compris les ateliers sans inscription.
SELECT a.titre,
       a.places - COUNT(i.id) AS places_restantes
FROM ateliers AS a
LEFT JOIN inscriptions AS i ON i.atelier_id = a.id
GROUP BY a.id, a.titre, a.places
ORDER BY a.id;
-- Renvoie le nombre de places encore disponibles pour chaque atelier.

-- 6. Beneficiaires du CPAS qui ne sont inscrits a aucun atelier.
SELECT p.prenom, p.nom
FROM participants AS p
WHERE p.cpas = 1
  AND NOT EXISTS (
      SELECT 1
      FROM inscriptions AS i
      WHERE i.participant_id = p.id
  )
ORDER BY p.nom, p.prenom;
-- Renvoie les beneficiaires du CPAS sans inscription.

-- 7. Inscriptions en double pour un meme participant et un meme atelier.
SELECT p.prenom, p.nom, a.titre, COUNT(*) AS nombre_inscriptions
FROM inscriptions AS i
JOIN participants AS p ON p.id = i.participant_id
JOIN ateliers AS a ON a.id = i.atelier_id
GROUP BY p.id, p.prenom, p.nom, a.id, a.titre
HAVING COUNT(*) > 1
ORDER BY p.nom, a.titre;
-- Renvoie les couples participant-atelier inscrits plusieurs fois et leur nombre d'inscriptions.

-- 8. Ajout du velo VS-0613.
INSERT INTO velos (id, numero, provenance, type_velo, date_arrivee, statut, prix_vente, date_vente)
OUTPUT inserted.numero, inserted.type_velo, inserted.date_arrivee, inserted.statut
VALUES (13, 'VS-0613', 'don', 'classique', '20261130', 'atelier', NULL, NULL);
-- Renvoie les informations du velo ajoute.

-- 9. Enregistrement de la vente du velo VS-0606 le 30 novembre 2026.
UPDATE velos
SET statut = 'vendu',
    date_vente = '20261130',
    prix_vente = 45.00
OUTPUT inserted.numero, inserted.statut, inserted.date_vente, inserted.prix_vente
WHERE numero = 'VS-0606';
-- Renvoie l'etat actualise du velo vendu.
