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

    <div id="movie-section">
        <div id="poster-wrapper">
            <img id="img1" src="./images-ressources/images.jpeg" />
        </div>
        <div class="description">
            <div id="movie-title"> Klara & The Sun </div>
            <div id="movie-genre">
                <h2>Genre:</h2>
                <p>Drama</p>
            </div>
            <div id="movie-director">
                <h2>Réalisateur:</h2>
                <p>Taika Waititi</p>
            </div>
            <div id="movie-actors">
                <h2>Actors:</h2>
                <p>Jenna Ortega</p>
            </div>
            <div id="movie-synopsis">
                <h2>Synopsis:</h2>
                <p>Le résumé ici</p>
            </div>
            <div class="prix-film"></div>
            <button class="btn" role="button">Ajouter au Panier</button>
        </div>
    </div>



        <div id="bottom-menu">
            <?php include './layout/footer.php'; ?>
        </div>

</body>

</html>