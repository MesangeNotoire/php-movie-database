<!-- Page qui affiche des informations sur les acteurs et redirige vers leurs films -->



<?php
session_start();
require_once './layout/connexion_data_base.php'; // script de connexion à la BDD



// Vérifie que l'ID présent dans l'URL correspond à un ID de la base de données
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);



// Par défaut, n'affiche pas de résultat
$actor = null;
$films = [];


// Si l'ID dans l'URL est valide et non nul
if ($id !== false && $id !== null) {

    // Alors je prépare les informations de l'acteur via la base de données
    // En me basant sur son ID tel qu'il est présent dans la base de données
    $stmt = $pdo->prepare('SELECT * FROM actors WHERE id = :id');
    $stmt->execute(['id' => $id]);
    $actor = $stmt->fetch(PDO::FETCH_ASSOC);

    // Et je charge les informations de ses différents films
    if ($actor) {
        $stmtFilms = $pdo->prepare('
            SELECT *
            FROM movies
            INNER JOIN movie_actors
            ON movies.id = movie_actors.movie_id
        WHERE movie_actors.actor_id = :id
        ORDER BY movies.release_date DESC
        ');
        $stmtFilms->execute(['id' => $id]);
        $films = $stmtFilms->fetchAll(PDO::FETCH_ASSOC);
    }
}

// Sinon j'affiche une erreur 404
if (!$actor) {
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

    <title>Acteur</title>
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="./css/style-actor.css">
</head>

<body>

<!-- chargement du menu du haut -->
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

<!-- chargement des informations de l'acteur -->
    <div id="actor-section">
        <?php if ($actor): ?>
            <div class="picture-wrapper">
                <img
                    src="<?= htmlspecialchars($actor['photo'] ?? '', ENT_QUOTES, 'UTF-8') ?>"
                    alt="<?= htmlspecialchars($actor['name'], ENT_QUOTES, 'UTF-8') ?>" />
            </div>
            <div class="actor-description">
                <h1><?= htmlspecialchars($actor['name'], ENT_QUOTES, 'UTF-8') ?></h1>

                <p> <?= htmlspecialchars($actor['description'] ?? '', ENT_QUOTES, 'UTF-8') ?>
                </p>
                <h2>Films</h2>
                <div class="actor-films">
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
            <p>Acteur introuvable.</p>
        <?php endif; ?>
            </div>
    </div>

<!-- Chargement du menu de bas -->

    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>
</body>

</html>