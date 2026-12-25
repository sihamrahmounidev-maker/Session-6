<?php
$hote = "localhost";
$base = "gestion_stagiaires";
$utilisateur = "root";
$motDePasse = "23062005SIHAMRAHMOUNI#";

try {
    $pdo = new PDO(
        "mysql:host=$hote;dbname=$base;charset=utf8mb4",
        $utilisateur,
        $motDePasse,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]
    );
    echo "connexion reusie";
} catch (PDOException $e) {
    die("Erreur de connexion : " . $e->getMessage());
}