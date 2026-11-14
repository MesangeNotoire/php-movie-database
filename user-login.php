<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&family=Source+Sans+3:ital,wght@0,200..900;1,200..900&display=swap" rel="stylesheet">

    <title>Connexion</title>
    <link rel="stylesheet" type="text/css" href="./css/style-user-login.css">
    <link rel="stylesheet" type="text/css" href="./css/style-index.css">
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="../css/style-cards.css">

</head>

<body>

    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

    <!-- Formulaire de connexion d'un utilisateur déjà enregistré dans la base de données -->
<!--  - Vérifier que l'adresse mail est au bon format, sinon mettre un message d'erreur
      - Vérifier que le mot de passe est le bon, sinon mettre un message d'erreur
      - Vérifier que le mail est bien présent dans la base de données sinon mettre un message d'erreur
      - Mettre un message spécifique quand un champ est vide
      - Générer un token CRSF à la connexion -->

    <div class="user-login">
        <div class="user-form">
            <div> <img id="profile-picture" src="./images-ressources/user-circle.svg"></div>
            <div class="user-info">
                <form action="/action_page.php" method="get">
                    <div id="identifiant-user">
                    <label for="fname">Identifiant</label>
                    <input type="text" id="userid" name="userid"><br><br>
                    </div>
                    <div id="password-user">
                    <label for="userid">Mot de passe</label>
                    <input type="text" id="password" name="password"><br><br>
                    </div>
                    <input id="se-connecter" type="submit" value="Se connecter">
                </form>
                <p><a href="./user-new-account.php" id="create-account">Pas encore de compte?</p>
            </div>
        </div>
    </div>
    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>


</body>