<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&family=Source+Sans+3:ital,wght@0,200..900;1,200..900&display=swap" rel="stylesheet">

    <title>Action</title>
    <link rel="stylesheet" type="text/css" href="./css/style-index.css">
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="../css/style-cards.css">


</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

    <?php
    $pdo = new PDO(
        "mysql:host=localhost;dbname=movie_store;charset=utf8mb4",
        "root",
        ""
    );
    $sql = "SELECT * FROM movies WHERE genre_id = 1";
    $films = $pdo->query($sql)->fetchAll();
    ?>
    <h2>Films d'action</h2>
    <h3> Pour une soirée à couper le souffle </h3>

    <div class="wrapper">
        <?php foreach ($films as $film): ?>
            <div class="card">
                <div class="affiche-film"><img src="<?= $film['image'] ?>"></div>
                <div class="information-film">
                    <p class="titre-film"><?= $film['title'] ?></p>
                    <div class="prix-film"><?= $film['price'] ?>€</div>
                </div>
                <button class="btn" role="button">Ajouter au Panier</button>
            </div>
        <?php endforeach; ?>
    </div>

    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>