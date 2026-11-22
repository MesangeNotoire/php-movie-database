<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

//Prépare tous les films appartenant à la catégorie Kids
require_once './layout/connexion_data_base.php';
$requete = $pdo->prepare("SELECT * FROM movies WHERE is_kids = 1");
$requete->execute();
$films = $requete->fetchAll(PDO::FETCH_ASSOC);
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

    <title>Films pour enfant</title>
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="./css/style-kids.css">


</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

<!-- Répartis ensuite les informations demandées aux balises HTML sélectionnées  -->

    <div class="films-container">
    <?php foreach ($films as $film) { ?>
        <div class="film-card">
            <img src="<?= htmlspecialchars($film['image']) ?>"
                 alt="<?= htmlspecialchars($film['title']) ?>">
            <h3><?= htmlspecialchars($film['title']) ?></h3>
         <p><?php echo htmlspecialchars(mb_strimwidth($film['description'], 0, 110, '...')); ?>
                    <a href="./movie.php?id=<?= (int)$film['id'] ?>" id="voir-plus-kids"> Voir plus </a></p>
            
            <div id="caractéristiques-kids"><p>Année : <?= date('Y', strtotime($film['release_date'])) ?></p>
            <p>Prix : <?= htmlspecialchars($film['price']) ?> €</p> </div>
            <a href="./movie.php?id=<?= (int)$film['id'] ?>" class="button"> Voir le film</a>
            <?php if (isset($_SESSION['user_id'])) { ?>
<form action="cart.php" method="POST">
                        <input type="hidden" name="movie_id"
                            value="<?php echo htmlspecialchars($film['id']); ?>">
                        <button type="submit" class="button"> Ajouter au panier </button>
                    </form>



<?php } else { ?>
    <p>Vous devez vous connecter pour ajouter un film au panier.</p>
    <a href="user-login.php" class="button"> Se connecter </a>
<?php } ?>
        </div>
    <?php } ?>
    
</div>

</div>
     <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>