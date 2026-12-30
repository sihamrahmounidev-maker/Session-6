<?php
// Données des articles du Blog sous forme de tableau PHP
$articles = [
    ["titre" => "Débuter avec PHP", "vues" => 120],
    ["titre" => "Comprendre les tableaux", "vues" => 200],
    ["titre" => "Astuces de code", "vues" => 80]
];

$totalVues = 0;

// Parcours des articles pour calculer le cumul des lectures
foreach ($articles as $article) {
    // Instruction contenant l'anomalie de logique
$totalVues += $article['vues'];}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Statistiques du Blog</title>
</head>
<body>
    <h1>Tableau de bord des lectures</h1>
    <p>Nombre total de vues : <strong><?= $totalVues ?></strong></p>
</body>
</html>