
-- ==========================================
-- EXERCICE : GESTION D'UNE BIBLIOTHEQUE
-- ==========================================


-- PARTIE 1 : CREATION DE LA BASE DE DONNEES

CREATE DATABASE IF NOT EXISTS bibliotheque;

USE bibliotheque;


-- ==========================================
-- PARTIE 2 : CREATION DES TABLES
-- ==========================================

-- Table categorie

CREATE TABLE IF NOT EXISTS categorie (
    categorie_id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    description VARCHAR(150)
);


-- Table livres

CREATE TABLE IF NOT EXISTS livres (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL,
    auteur VARCHAR(100) NOT NULL,
    annee_publication INT,
    prix DECIMAL(6,2),
    disponible BOOLEAN,
    categorie_id INT,
    FOREIGN KEY (categorie_id) REFERENCES categorie(categorie_id)
);


-- ==========================================
-- PARTIE 3 : INSERTION DES DONNEES
-- ==========================================

-- Insertion dans la table categorie

INSERT INTO categorie (categorie_id, nom, description)
VALUES
(1, 'Informatique', 'Livres sur la programmation'),
(2, 'Roman', 'Romans et littérature'),
(3, 'Science', 'Livres scientifiques');


-- Insertion dans la table livres

INSERT INTO livres
(id, titre, auteur, annee_publication, prix, disponible, categorie_id)
VALUES
(1, 'PHP pour débutants', 'Jean Martin', 2022, 120, TRUE, 1),
(2, 'Apprendre SQL', 'Sara Ali', 2023, 150, TRUE, 1),
(3, 'Le Petit Prince', 'Antoine de Saint Exupéry', 1943, 80, TRUE, 2),
(4, 'Les Misérables', 'Victor Hugo', 1862, 100, FALSE, 2),
(5, 'L''Univers', 'Marc Dupont', 2021, 200, TRUE, 3),
(6, 'JavaScript moderne', 'Paul Bernard', 2024, 180, FALSE, 1),
(7, 'La science du vivant', 'Nadia Karim', 2020, 130, TRUE, 3);


-- ==========================================
-- PARTIE 4 : REQUETES SELECT SIMPLES
-- ==========================================

-- 5. Afficher tous les livres

SELECT * FROM livres;


-- 6. Afficher uniquement les titres et les auteurs des livres

SELECT titre, auteur
FROM livres;


-- 7. Afficher les livres dont le prix est supérieur à 120 DH

SELECT * FROM livres
WHERE prix >= 120;


-- 8. Afficher les livres disponibles

SELECT * FROM livres
WHERE disponible = TRUE;


-- 9. Afficher les livres publiés après l'année 2020

SELECT * FROM livres
WHERE annee_publication >= 2020;


-- 10. Afficher les livres dont le prix est compris entre 100 et 180 DH

SELECT * FROM livres
WHERE prix BETWEEN 100 AND 180;


-- 11. Afficher les livres dont le titre contient le mot JavaScript

SELECT * FROM livres
WHERE titre LIKE '%JavaScript%';


-- 12. Afficher les livres classés par prix décroissant

SELECT * FROM livres
ORDER BY prix DESC;


-- 13. Afficher les trois livres les plus chers

SELECT * FROM livres
ORDER BY prix DESC
LIMIT 3;


-- 14. Afficher le nombre total de livres

SELECT COUNT(*) AS total_livres
FROM livres;


-- 15. Afficher le prix moyen des livres

SELECT AVG(prix) AS prix_moyen
FROM livres;


-- 16. Afficher le prix le plus élevé parmi les livres

SELECT MAX(prix) AS prix_max
FROM livres;


-- 17. Afficher le livre le plus cher par catégorie

SELECT categorie_id, MAX(prix) AS prix_max
FROM livres
GROUP BY categorie_id;


-- 18. Afficher le nombre de livres disponibles

SELECT COUNT(*) AS livres_disponibles
FROM livres
WHERE disponible = TRUE;


-- 19. Afficher le nombre de livres pour chaque catégorie

SELECT categorie_id, COUNT(id) AS nombre_livres
FROM livres
GROUP BY categorie_id
HAVING COUNT(id) > 2;
--20
SELECT categorie_id, COUNT(*) AS nmbr_par_categorie
FROM livres
GROUP BY categorie_id;
--21
SELECT livres.titre, categorie.nom
FROM livres
JOIN categorie
ON livres.categorie_id = categorie.categorie_id;

--22
SELECT livres.titre, categorie.nom
FROM livres
JOIN categorie
ON livres.categorie_id = categorie.categorie_id
where categorie.nom = "informatique";

--23
SELECT livres.titre, categorie.nom
FROM livres
JOIN categorie
ON livres.categorie_id = categorie.categorie_id
where disponible = True;
--24
SELECT livres.titre, livres.auteur, categorie.nom
FROM livres
JOIN categorie
ON livres.categorie_id = categorie.categorie_id
WHERE annee_publication > 2020;
--25
SELECT categorie.nom AS categorie,
       COUNT(livres.id) AS nombre_livres
FROM categorie
JOIN livres
ON livres.categorie_id = categorie.categorie_id
GROUP BY categorie.nom;
--26
SELECT categorie.nom AS categorie,
       COUNT(livres.id) AS nombre_livres
FROM categorie
JOIN livres
ON livres.categorie_id = categorie.categorie_id
GROUP BY categorie.nom
HAVING COUNT(livres.id) > 2;

--27
SELECT categorie.nom AS categorie,
       COUNT(livres.id) AS nombre_livres
FROM categorie
LEFT JOIN livres
ON livres.categorie_id = categorie.categorie_id
GROUP BY categorie.nom
HAVING COUNT(livres.id) = 0;
