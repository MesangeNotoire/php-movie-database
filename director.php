<?php
session_start();
require_once './layout/connexion_data_base.php';

// Vérifie que l'ID présent dans l'URL correspond à un ID de la base de données
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

// Par défaut, n'affiche pas de résultat
$director = null;
$films = [];

// Si l'ID dans l'URL est valide et non nul
if ($id !== false && $id !== null) {
    // Alors je prépare les informations du réalisateur via la base de données
    $stmt = $pdo->prepare('SELECT * FROM directors WHERE id = :id');
    $stmt->execute(['id' => $id]);
    $director = $stmt->fetch(PDO::FETCH_ASSOC);

    // Et je charge les informations de ses différents films
    if ($director) {
        $stmtFilms = $pdo->prepare('
            SELECT *
            FROM movies
            WHERE director_id = :id
            ORDER BY release_date DESC
        ');
        $stmtFilms->execute(['id' => $id]);
        $films = $stmtFilms->fetchAll(PDO::FETCH_ASSOC);
    }
}

// Sinon j'affiche une erreur 404
if (!$director) {
    http_response_code(404);
}
?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&family=Source+Sans+3:ital,wght@0,200..900;1,200..900&display=swap" rel="stylesheet">

    <title>Réalisateur</title>
    <link rel="stylesheet" type="text/css" href="./css/style-director.css">
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
</head>


<!-- chargement du menu du haut -->

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>




    <!-- chargement des informations du réalisateur -->

    <div id="director-section">
        <?php if ($director): ?>
            <div class="picture-wrapper">
                <img src="<?= htmlspecialchars($director['photo']) ?>"
                    alt="<?= htmlspecialchars($director['name']) ?>" />
            </div>
            <div class="director description">
                <h1><?= htmlspecialchars($director['name'], ENT_QUOTES, 'UTF-8') ?></h1>
                <p><?= htmlspecialchars($director['description']) ?></p>
                <h2>Films</h2>
                <div class="director-films">
                    <?php if (count($films) > 0): ?>
                        <ul>
                            <?php foreach ($films as $film): ?>
                                <li>
                                    <a href="movie.php?id=<?= (int) $film['id'] ?>">
                                        <?= htmlspecialchars($film['title'], ENT_QUOTES, 'UTF-8') ?>
                                    </a>
                                </li>
                            <?php endforeach; ?>
                        </ul>
                </div>
            <?php else: ?>
                <p>Aucun film trouvé.</p>
            <?php endif; ?>

        <?php else: ?>
            <p>Réalisateur introuvable.</p>
        <?php endif; ?>

            </div>
    </div>


    <!-- Chargement du menu de bas -->

    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>
</body>

</html>