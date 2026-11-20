<?php
session_start();
require_once './layout/connexion_data_base.php';

$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username']);
    $email = trim($_POST['email']);
    $password = trim($_POST['password']);
    $password2 = trim($_POST['password2']);
    if ($username != "" && $email != "" && $password != "" && $password2 != "") {
        if ($password == $password2) {
            $password_hash = password_hash($password, PASSWORD_DEFAULT);
            $sql = "INSERT INTO users (username, email, password)
                    VALUES (?, ?, ?)";
            $stmt = $pdo->prepare($sql);
            $stmt->execute([$username, $email, $password_hash]);
 $_SESSION['user_id'] = $pdo->lastInsertId();
            header('Location: user-profile.php');// rediriger vers le profil
            exit;
        } else {
            $message = "Les mots de passe ne sont pas identiques."; }
    } else {
        $message = "Veuillez remplir tous les champs obligatoires."; }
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

    <title>Créer un compte</title>
    <link rel="stylesheet" type="text/css" href="./css/style-user-login.css">
    <link rel="stylesheet" type="text/css" href="./css/style-index.css">
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="../css/style-cards.css">

</head>

<body>

    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

    <!-- Formulaire d'inscription d'un utilisateur qui s'enregistre pour la première fois -->
<!--  - Vérifier que l'adresse mail est au bon format, sinon mettre un message d'erreur
      - Vérifier que le mot de passe respecte des règles de sécurité, sinon mettre un message d'erreur
      - Vérifier que le mail est bien absent dans la base de données sinon mettre un message d'erreur
      - Mettre un message spécifique quand un champ est vide
      - Générer un token CRSF à la connexion -->

    <div class="user-login">
        <div class="user-form2">
            <div> <img id="profile-picture" src="./images-ressources/user-circle.svg"></div>
            <div class="user-info">
                <form action="" method="POST">
                    <div id="identifiant-user">
                        <label for="id">Votre identifiant</label>
                        <input type="text" id="username" name="username"><br><br>
                    </div>
                    <div id="mail-user">
                    <label for="fname">Adresse e-mail</label>
                    <input type="email" id="email" name="email"><br><br>
                    </div>
                    <div id="password">
                    <label for="password">Mot de passe</label>
                    <input type="password" id="password" name="password"><br><br>
                    </div>
                    <div id="confirmation-password">
                    <label for="checkpassword">Vérifier le mot de passe</label>
                    <input type="password" id="password2" name="password2"><br><br>
                    </div>
                    <input type="submit" value="Créer un compte" id="account-creation">
                </form>
                 <?php if ($message != "") { ?>
                    <p><?php echo htmlspecialchars($message); ?></p>
                <?php } ?>
            </div>
        </div>
    </div>
   
    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>


</body>