<?php
session_start();
require_once './layout/connexion_data_base.php';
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
                <form action="" method="post">
                    <div id="email">
                    <label for="fname">Email</label>
                    <input type="email" id="email" name="email"><br><br>
                    </div>
                    <div id="password">
                    <label for="email">Mot de passe</label>
                    <input type="password" id="password" name="password"><br><br>
                    </div>
                    <input id="se-connecter" type="submit" value="Se connecter">
                </form>
                <p><a href="./user-new-account.php" id="create-account">Pas encore de compte ? Créer,un compte </p>
            </div>
        </div>
    </div>

        <?php

if (isset($_POST['email']) && isset($_POST['password'])) {
    $email = trim($_POST['email']);
    $password = trim($_POST['password']);

    if ($email != ""  && $password != "") {
        
        $sql = "select * from users where email = ? ";
        $stmt = $pdo->prepare($sql);
        $stmt->execute([$email]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($user) {
            if (password_verify($password, $user['password'])) {
                 session_regenerate_id(true);// // changer l'ancien id de session par un nouveau id de session 
               $_SESSION['user_id'] = $user['id'];
               $_SESSION['user_name'] = $user['username'];
               session_write_close();///enregistre et ferme la session 
    
                header("Location: user-profile.php");
                exit();
            } else { echo "Mot de passe incorrect."; }
        } else {
            echo "Email introuvable."; }
    } else {
        echo "Veuillez remplir tous les champs."; }}
?>
    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>


</body>