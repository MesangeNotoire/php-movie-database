<?php
session_start();
require_once 'connexion_data_base.php';

$sql = "SELECT * FROM movies WHERE YEAR(release_date) = 2026  ORDER BY RAND() LIMIT 4"; // order by rand pour modifie chaque fois les films 
$stmt = $pdo->query($sql);
$films = $stmt->fetchAll(PDO::FETCH_ASSOC); ?>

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
    <link rel="stylesheet" type="text/css" href="../css/style-cards.css">

</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

    <div id="hero-banner">
        <div id="banner-wrapper">
            <img src="" alt="" id="first-picture">
            <div id="banner-elements">
                <div id="titles">
                    <h2> Movie Database & Co. </h2>
                    <h3> Un clic, un film. </h3>
                </div>
                <div class="presentation">
    <h2>Bienvenue sur Movie Database & Co.</h2>
    <p>Découvrez une large sélection de films de différents genres,
        explorez les nouveautés et consultez les informations de chaque film.
        Recherchez vos films préférés et ajoutez-les à votre panier
        pour préparer votre commande.</p>
    <p> Connectez-vous pour profiter pleinement de toutes les fonctionnalités
        de notre plateforme. Bonne découverte et bon cinéma ! </p>
</div>
                <div id="buttons">
                    <a href="user-login.php" class="button">Se connecter</a>
                    <a href="" class="button">Rechercher un film</a>
                </div>
            </div>
        </div>
    </div>
<div id="films-tendance">
    <h2>Les nouveautés de 2026</h2>
    <div class="films-container">
        <?php foreach ($films as $film) { ?>
            <div class="film-card">
                <img src="<?php echo htmlspecialchars($film['image']); ?>"
                alt="<?php echo htmlspecialchars($film['title']); ?>" >
                <h3><?php echo htmlspecialchars($film['title']); ?></h3>
                <p><?php echo htmlspecialchars($film['description']); ?></p>
                <?php if (isset($_SESSION['user_id'])) { ?>
                    <form action="cart.php" method="POST">
                        <input type="hidden" name="movie_id"
                            value="<?php echo htmlspecialchars($film['id']); ?>">
                        <button type="submit" class="button"> Ajouter au panier </button>
                    </form>
                <?php } else { ?>
                    <a href="user-login.php" class="button">Connectez-vous pour ajouter au panier </a>
                <?php } ?>
            </div>
        <?php } ?>
    </div>
</div>

        <!-- Paramétrer la recherche en temps réel, par titre de film ou par réalisateur
     - Mettre un filtre sur la barre de recherche -->



        <div id="bottom-menu">
            <?php include './layout/footer.php'; ?>
        </div>

</body>

</html>