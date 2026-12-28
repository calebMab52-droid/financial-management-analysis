-- 1. Quelles sont les dépenses payées ?
SELECT id_depense, date_depense, libelle, montant, statut
FROM depenses
WHERE statut = 'Payée'
ORDER BY date_depense DESC;

-- 2. Quelles dépenses dépassent 500 000 FCFA ?
SELECT libelle, categorie, montant
FROM depenses
WHERE montant > 500000
ORDER BY montant DESC;

-- 3. Combien de dépenses ont été enregistrées par statut ?
SELECT statut, COUNT(*) AS nombre_depenses
FROM depenses
GROUP BY statut
ORDER BY nombre_depenses DESC;

-- 4. Quel est le montant total des dépenses payées ?
SELECT SUM(montant) AS total_depenses_payees
FROM depenses
WHERE statut = 'Payée';

-- 5. Quels sont les montants minimum, maximum et moyen des dépenses ?
SELECT
    MIN(montant) AS depense_minimale,
    MAX(montant) AS depense_maximale,
    AVG(montant) AS depense_moyenne
FROM depenses;

-- 6. Quel est le total des dépenses payées par département ?
SELECT d.nom_departement, SUM(x.montant) AS total_depenses
FROM depenses x
JOIN departements d ON d.id_departement = x.id_departement
WHERE x.statut = 'Payée'
GROUP BY d.nom_departement
ORDER BY total_depenses DESC;

-- 7. Quels départements ont plus d'une dépense enregistrée ?
SELECT d.nom_departement, COUNT(*) AS nombre_depenses
FROM depenses x
JOIN departements d ON d.id_departement = x.id_departement
GROUP BY d.nom_departement
HAVING COUNT(*) > 1
ORDER BY nombre_depenses DESC;

-- 8. Quels sont les cinq fournisseurs associés aux dépenses payées
-- les plus élevées (montant cumulé) ?
SELECT f.nom_fournisseur, SUM(x.montant) AS total_paye
FROM depenses x
JOIN fournisseurs f ON f.id_fournisseur = x.id_fournisseur
WHERE x.statut = 'Payée'
GROUP BY f.nom_fournisseur
ORDER BY total_paye DESC
LIMIT 5;

-- 9. Quel est le taux de consommation du budget par département ?
SELECT
    d.nom_departement,
    b.montant_budget,
    COALESCE(SUM(x.montant), 0) AS depenses_payees,
    ROUND(
        COALESCE(SUM(x.montant), 0) * 100.0 / NULLIF(b.montant_budget, 0),
        2
    ) AS taux_consommation_pct
FROM budgets b
JOIN departements d ON d.id_departement = b.id_departement
LEFT JOIN depenses x
    ON x.id_budget = b.id_budget
   AND x.statut = 'Payée'
WHERE b.exercice = 2026
GROUP BY d.nom_departement, b.montant_budget
ORDER BY taux_consommation_pct DESC;

-- 10. Quelles catégories représentent plus de 700 000 FCFA
-- de dépenses payées au total ?
SELECT categorie, SUM(montant) AS total_depense
FROM depenses
WHERE statut = 'Payée'
GROUP BY categorie
HAVING SUM(montant) > 700000
ORDER BY total_depense DESC;