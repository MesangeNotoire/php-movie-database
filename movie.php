<?php
session_start();
require_once 'connexion_data_base.php';



// Vérifie que l'ID présent dans l'URL correspond à un ID de la base de données

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
$film = null;

// Si l'ID dans l'URl est vraie et non nulle, 
if ($id !== false && $id !== null) {

// Alors je prépare les informations du film via la base de données
    $stmt = $pdo->prepare('SELECT m.*, d.name AS director_name, g.name AS genre_name, a.name AS actors_name 
    FROM movies m 
    JOIN directors d on d.id = m.director_id
    JOIN genres g on g.id = m.genre_id 
    JOIN actors a on a.id = m.genre_id
    WHERE m.id = :id');
    $stmt->execute(['id' => $id]);
    $film = $stmt->fetch(PDO::FETCH_ASSOC);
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
                    <h2>Genre:</h2>
                    <p><?= htmlspecialchars($film['genre_name']) ?></p>
                </div>
                <div id="movie-director">
                    <h2>Réalisateur:</h2>
                    <p><a href="realisateur.php?id=<?= (int)$film['director_id'] ?>">
                            <?= htmlspecialchars($film['director_name']) ?></p>
                </div>
                <div id="movie-actors">
                    <h2>Actors:</h2>
                    <p><?= htmlspecialchars($film['actors_name']) ?></p>
                </div>
                <div id="movie-synopsis">
                    <h2>Synopsis:</h2>
                    <p><?= htmlspecialchars($film['description']) ?></p>
                </div>
                <div class="prix-film"><?= htmlspecialchars($film['price']) ?> €</div>
                <button class="btn" role="button">Ajouter au Panier</button>
            </div>
    </div>
<?php endif; ?>



<div id="bottom-menu">
    <?php include './layout/footer.php'; ?>
</div>

</body>

</html>