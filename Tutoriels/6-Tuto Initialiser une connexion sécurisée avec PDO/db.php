<?php

$host = "localhost";
$dbname = "blog_n1";
$user = "root";
$password = "23062005SIHAMRAHMOUNI#";

$dsn = "mysql:host=$host;dbname=$dbname;charset=utf8mb4";

try {
$pdo = new PDO($dsn, $user, $password, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
]);
}catch (PDOException $e) {
    die("Erreur de connexion : " . $e->getMessage());
}
echo "Connexion réussie !";