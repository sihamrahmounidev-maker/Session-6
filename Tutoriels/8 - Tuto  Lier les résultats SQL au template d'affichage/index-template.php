<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mon Blog</title>
</head>
<body>

    <h1>Bienvenue sur mon blog</h1>
    <h2>Nos catégories</h2>

<ul>
    <?php foreach ($categories as $categorie): ?>
        <li>
            <?= htmlspecialchars($categorie['libelle']) ?>
        </li>
    <?php endforeach; ?>
</ul>


<h2>Nos derniers articles</h2>

<?php foreach ($articles as $article): ?>

    <article>
        <h3><?= htmlspecialchars($article['titre']) ?></h3>

        <p><?= htmlspecialchars($article['contenu']) ?></p>

        <span>
            <?= htmlspecialchars($article['categorie_libelle']) ?>
        </span>
    </article>

    <span style="background-color: <?= htmlspecialchars($article['categorie_couleur']) ?>;">
    <?= htmlspecialchars($article['categorie_libelle']) ?>
</span>

<?php endforeach; ?>



</body>
</html>