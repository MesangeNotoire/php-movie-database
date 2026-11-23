<?php
session_start();
require_once './layout/connexion_data_base.php'; // connexion à la base de données


//Préparation des films de 2026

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
    <link rel="stylesheet" type="text/css" href="./css/style-film-cards.css">

</head>


<body>

<!-- Chargement du menu du haut -->
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>


<!-- Hero banner avec la barre de recherche -->
    <div id="hero-banner">
        <div id="banner-wrapper">
            <img src="" alt="" id="first-picture">
            <div id="banner-elements">
                <div id="titles">
                    <h2> Movie Database & Co. </h2>
                    <h3> Un clic, un film. </h3>
                    <div id="searchbar">
                        <form method="GET" action="#searchbar" role="search" aria-label="rechercher un film" aria-labelledby="searchbar">
                            <input type="search" id="barre" name="s" placeholder="Rechercher un film par titre ou réalisateur"  required value="<?= isset($_GET['s']) ? htmlspecialchars($_GET['s'], ENT_QUOTES, 'UTF-8') : '' ?>">
                            <button type="submit" class="bouton-loupe" aria-label=""><img src="./images-ressources/magnifying-glass.svg" aria-label="Lancer la recherche" /></button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>


    <?php
    $recherche = isset($_GET['s']) ? trim($_GET['s']) : '';
    $allfilms = [];
    $alldir = [];
    $allact = [];

/*La recherche est préparée via la base de données avant que l'utilisateur ne tape
quoi que ce soit dans la barre de recherche, pour éviter les injections SQL */


    if ($recherche !== '') {

        $stmtFilms = $pdo->prepare('SELECT * FROM movies WHERE title LIKE :recherche ORDER BY id ASC');
        $stmtFilms->execute(['recherche' => '%' . $recherche . '%']);
        $allfilms = $stmtFilms->fetchAll(PDO::FETCH_ASSOC);

        $stmtDir = $pdo->prepare('SELECT * FROM directors WHERE `name` LIKE :recherche ORDER BY id ASC');
        $stmtDir->execute(['recherche' => '%' . $recherche . '%']);
        $alldir = $stmtDir->fetchAll(PDO::FETCH_ASSOC);

        $stmtDir = $pdo->prepare('SELECT * FROM actors WHERE `name` LIKE :recherche ORDER BY id ASC');
        $stmtDir->execute(['recherche' => '%' . $recherche . '%']);
        $allact = $stmtDir->fetchAll(PDO::FETCH_ASSOC);
    }
    ?>


<!-- Puis les résultats sont affichés sous formes de liste en catégories :
    Films, Réalisateurs, Acteurs -->

    <div id="results">
        <?php if (!empty($allfilms) || !empty($alldir) || !empty($allact)): ?>
            <?php if (!empty($allfilms)): ?>
                <h2 class="title-result">Films</h2>
                <ul class="list-container">
                    <?php foreach ($allfilms as $film): ?>
                        <li><a href="movie.php?id=<?= (int)$film['id'] ?>"><?= htmlspecialchars($film['title'], ENT_QUOTES, 'UTF-8') ?></a></li>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>

            <?php if (!empty($alldir)): ?>
                <h2 class="title-result">Réalisateurs</h2>
                <ul class="list-container">
                    <?php foreach ($alldir as $dir): ?>
                        <li><a href="director.php?id=<?= (int)$dir['id'] ?>"><?= htmlspecialchars($dir['name'], ENT_QUOTES, 'UTF-8') ?></a></li>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>
            <?php if (!empty($allact)): ?>
                <h2 class="title-result">Acteurs</h2>
                <ul class="list-container">
                    <?php foreach ($allact as $act): ?>
                        <li><a href="actor.php?id=<?= (int)$act['id'] ?>"><?= htmlspecialchars($act['name'], ENT_QUOTES, 'UTF-8') ?></a></li>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>
        <?php elseif (isset($_GET['s']) && trim($_GET['s']) !== ''): ?>
            <h2 class="title-result">Aucun résultat ne correspond à votre recherche</h2>
        <?php endif; ?>

    </div>
    </div>


    <!-- Chargement des films de 2026 de la base de données sous forme de cartes -->
    <div id="films-tendance">
        <h2>Les nouveautés de 2026</h2>
        <div class="films-container">
            <?php foreach ($films as $film) { ?>
                <div class="film-card">
                    <img src="<?php echo htmlspecialchars($film['image']); ?>"
                        alt="<?php echo htmlspecialchars($film['title']); ?>">
                    <div id="titre">
                        <h3><?php echo htmlspecialchars($film['title']); ?></h3>
                    </div>
                    <p><?php echo htmlspecialchars(mb_strimwidth($film['description'], 0, 110, '...')); ?>
                        <a href="./movie.php?id=<?= (int)$film['id'] ?>" id="voir-plus"> Voir plus </a>
                    </p>
                    <div id="caractéristiques">
                        <p>Année : <?= date('Y', strtotime($film['release_date'])) ?></p>
                        <p>Prix : <?= htmlspecialchars($film['price']) ?> €</p>
                    </div>
                    <a href="./movie.php?id=<?= (int)$film['id'] ?>" class="button">
                        Voir le film
                    </a>
                    <!-- Si l'utilisateur est conecté à sa session, alors le bouton Ajouter au Panier apparaît -->

                    <?php if (isset($_SESSION['user_id'])) { ?>
                        <form action="cart.php" method="POST">
                            <input type="hidden" name="movie_id"
                                value="<?php echo htmlspecialchars($film['id']); ?>">
                            <button type="submit" class="button"> Ajouter au panier </button>
                        </form>

                        <!-- Sinon, le bouton 'Se connecter' apparaît à la place -->

                    <?php } else { ?>
                        <p>Vous devez vous connecter pour ajouter un film au panier.</p>
                        <a href="user-login.php" class="button"> Se connecter </a>
                    <?php } ?>
                </div>
            <?php } ?>
        </div>
    </div>


<!-- Chargement du menu du bas -->
    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>