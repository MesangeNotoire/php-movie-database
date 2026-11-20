<?php
session_start();
require_once './layout/connexion_data_base.php';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_to_cart'])) {
    if (!isset($_SESSION['user_id'])) {
        header('Location: user-login.php');
        exit;
    }

    $movie_id = filter_input(INPUT_POST, 'movie_id', FILTER_VALIDATE_INT);
    if ($movie_id) {
        header('Location: cart.php?add=' . $movie_id);
        exit;
    }
}



// Vérifie que l'ID présent dans l'URL correspond à un ID de la base de données

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
$film = null;

// Si l'ID dans l'URl est vraie et non nulle, 
if ($id !== false && $id !== null) {

    // Alors je prépare les informations du film via la base de données
    $stmt = $pdo->prepare('SELECT m.*, d.name AS director_name, g.name AS genre_name, GROUP_CONCAT(a.name SEPARATOR ", ") AS actors_name 
    FROM movies m
    JOIN directors d ON d.id = m.director_id
    JOIN genres g ON g.id = m.genre_id
    LEFT JOIN movie_actors ma ON ma.movie_id = m.id
    LEFT JOIN actors a ON a.id = ma.actor_id
    WHERE m.id = :id
    GROUP BY m.id
');
    $stmt->execute(['id' => $id]);
    $film = $stmt->fetch(PDO::FETCH_ASSOC);
}
$acteurs = [];

if ($film) {
    $stmtActeurs = $pdo->prepare('
        SELECT a.id, a.name FROM actors a
        INNER JOIN movie_actors ma ON ma.actor_id = a.id
        WHERE ma.movie_id = :id ');

    $stmtActeurs->execute(['id' => $id]);
    $acteurs = $stmtActeurs->fetchAll(PDO::FETCH_ASSOC);
}


//Sinon j'affiche un message d'erreur
if (!$film) {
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

    <title>Accueil</title>
    <link rel="stylesheet" type="text/css" href="./css/style-index.css">
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="./css/style-movie.css">


</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>


    <!-- Les informations préparées par PHP sont ensuite publiées comme suit dans chaque partie
 des balises HTML -->

    <div id="movie-section">
        <?php if ($film): ?>
            <div id="poster-wrapper">
                <img src="<?= htmlspecialchars($film['image']) ?>"
                    alt="<?= htmlspecialchars($film['title']) ?>">
            </div>
            <div class="description">
                <div id="movie-title"> <?= htmlspecialchars($film['title']) ?> </div>
                <div id="movie-genre">
                    <h3>Genre:</h3>
                    <p><?= htmlspecialchars($film['genre_name']) ?></p>
                </div>
                <div id="movie-director">
                    <h3>Réalisateur:</h3>
                    <p><a href="director.php?id=<?= (int)$film['director_id'] ?>">
                            <?= htmlspecialchars($film['director_name']) ?></a></p>
                </div>
                <div id="movie-actors">
                    <h3>Acteurs:</h3>
                    <p><?php if (!empty($acteurs)): ?>
                            <?php foreach ($acteurs as $acteur): ?>
                                <a href="actor.php?id=<?= (int)$acteur['id'] ?>">
                                    <?= htmlspecialchars($acteur['name']) ?></a>
                            <?php endforeach; ?>
                        <?php else: ?> Aucun acteur <?php endif; ?>
                    </p>
                </div>
                <div id="movie-synopsis">
                    <h3>Synopsis:</h3>
                    <p><?= htmlspecialchars($film['description']) ?></p>
                </div>
                <div class="prix-film"><?= htmlspecialchars($film['price']) ?> €</div>
                <form method="POST">
                    <input type="hidden" name="movie_id" value="<?= (int)$film['id'] ?>">
                    <button type="submit" name="add_to_cart" class="btn">
                        Ajouter au Panier
                    </button>
                </form>
            </div>
    </div>
<?php endif; ?>



<div id="bottom-menu">
    <?php include './layout/footer.php'; ?>
</div>

</body>

</html>