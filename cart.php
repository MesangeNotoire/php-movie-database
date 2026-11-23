<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header('Location: user-login.php');
    exit;
}
require_once './layout/connexion_data_base.php'; // Script de connexion à la BDD

if (isset($_POST['remove_movie'])) { // supprimer le film du panier
    $movie_id = filter_input(INPUT_POST, 'movie_id', FILTER_VALIDATE_INT);
    if ($movie_id) {
        $sql = "DELETE FROM cart_items WHERE user_id = ? AND movie_id = ?";

        $stmt = $pdo->prepare($sql);
        $stmt->execute([$_SESSION['user_id'], $movie_id]);
    }
    header('Location: cart.php');
    exit;
}

if (isset($_POST['movie_id'])) {
    $movie_id = filter_input(INPUT_POST, 'movie_id', FILTER_VALIDATE_INT);
    $user_id = $_SESSION['user_id'];
    if ($movie_id) { // si l'utilisateur a deja acheté le film : le film ne sera pas ajouter au panier 
        $sql = "SELECT COUNT(*)FROM order_items oi
                INNER JOIN orders o ON o.id = oi.order_id
                WHERE oi.movie_id = ? AND o.user_id = ? AND o.status = 'completed'";
        $stmt = $pdo->prepare($sql);
        $stmt->execute([$movie_id, $user_id]);
        $deja_achete = $stmt->fetchColumn();
        if ($deja_achete > 0) {
            $_SESSION['cart_message'] = "Vous avez deja acheté ce film. Vous ne pouvez pas l'ajouter à nouveau au panier.";
        } else {
            $sql = "INSERT IGNORE INTO cart_items (user_id, movie_id)
                    SELECT ?, id FROM movies WHERE id = ?";
            $stmt = $pdo->prepare($sql);
            $stmt->execute([$user_id, $movie_id]);  }
    }
    header('Location: cart.php');
    exit;
}

if (isset($_GET['add']) || isset($_POST['movie_id'])) {  // ajouter le film au panier 

     if (isset($_GET['add'])) {
        $movie_id = filter_input(INPUT_GET, 'add', FILTER_VALIDATE_INT);
    } else {
        $movie_id = filter_input(INPUT_POST, 'movie_id', FILTER_VALIDATE_INT);
    }
    $user_id = $_SESSION['user_id'];
    if ($movie_id) {
        //on va  verifier si le film a été  deja acheté ou pas 
        $sql = "SELECT COUNT(*) FROM order_items oi
                INNER JOIN orders o ON o.id = oi.order_id
                WHERE oi.movie_id = ? AND o.user_id = ? AND o.status = 'completed'";

        $stmt = $pdo->prepare($sql);
        $stmt->execute([$movie_id, $user_id]);
        $deja_achete = $stmt->fetchColumn();

        if ($deja_achete > 0) {
         $_SESSION['cart_message'] = "Vous avez déjà acheté ce film. Vous ne pouvez pas l'ajouter à nouveau au panier.";
        } else {
            $sql = "INSERT IGNORE INTO cart_items (user_id, movie_id)
                    SELECT ?, id FROM movies WHERE id = ?";
            $stmt = $pdo->prepare($sql);
            $stmt->execute([$user_id, $movie_id]);
        }
    }
    header('Location: cart.php');
    exit;
}

// récupérer les films du panier
$sql = "SELECT movies.* FROM movies INNER JOIN cart_items ON movies.id = cart_items.movie_id
        WHERE cart_items.user_id = ?";

$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);

$films = $stmt->fetchAll(PDO::FETCH_ASSOC);



// calculer le total des films 
$sql = "SELECT SUM(movies.price) FROM movies INNER JOIN cart_items ON movies.id = cart_items.movie_id
WHERE cart_items.user_id = ?";
$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);
$total = $stmt->fetchColumn()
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

    <title>Panier</title>
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="./css/style-film-cards.css">
    <link rel="stylesheet" type="text/css" href="./css/style-cart.css">



</head>

<body>

<!-- chargement du menu du haut -->
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

<!-- Affiche les films ajoutés au panier sous forme de card -->
    <h1>Mon panier</h1>
    <?php // affichier le message dans le panier 
if (isset($_SESSION['cart_message'])) {
    echo '<p class="cart-message">'  . htmlspecialchars($_SESSION['cart_message'])  . '</p>';

    unset($_SESSION['cart_message']); // unset = effacer le message aprés l'affichage 
}
?>
    <?php if (!empty($films)) { ?>
        <div class="films-container">
            <?php foreach ($films as $film) { ?>
                <div class="film-card">
                    <img src="<?= htmlspecialchars($film['image']) ?>"
                        alt="<?= htmlspecialchars($film['title']) ?>">
                    <h3><?= htmlspecialchars($film['title']) ?></h3>
                    <p><?php echo htmlspecialchars(mb_strimwidth($film['description'], 0, 120, '...')); ?>
                        <a href="./movie.php?id=<?= (int)$film['id'] ?>" id="voir-plus"> Voir plus </a>
                    </p>
                    <div id="caractéristiques">
                        <p>Année : <?= date('Y', strtotime($film['release_date'])) ?></p>
                        <p>Prix : <?= htmlspecialchars($film['price']) ?> €</p>

                        <!-- bouton pour supprimer le film du panier -->
                        <form method="POST">
                            <input type="hidden" name="movie_id" value="<?= (int)$film['id'] ?>">
                            <button type="submit" name="remove_movie" class="button"> Supprimer
                            </button>
                        </form>
                    </div>
                </div>
            <?php } ?>
        </div>
        </div>

        <!-- script pour calculer le prix total des articles du panier -->
        <h3 class="total">Total : <?php echo number_format((float)$total, 2); ?> €</h3>
        <a href="order.php" class="button">Passer commande</a>
    <?php } else { ?>

    <!-- Si aucun film n'a été ajouté, afficher que le panier est vide -->
        <h3 class="empty-cart">Votre panier est vide.</h3>
    <?php } ?>

    </div>
    </div>

    <!-- Chargement du menu du bas -->

    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>