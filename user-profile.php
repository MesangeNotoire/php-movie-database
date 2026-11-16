<?php
session_start();
require_once "connexion_data_base.php";
if (!isset($_SESSION['user_id'])) {
    header("Location: user-login.php");
    exit();
}

$sql = "SELECT * FROM users WHERE id = ?";
$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);

$user = $stmt->fetch(PDO::FETCH_ASSOC);
// récupérer les commandes de l'utilisateur
$sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);
$orders = $stmt->fetchAll(PDO::FETCH_ASSOC);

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

    <title>Mon Profil</title>
    <link rel="stylesheet" type="text/css" href="./css/style-index.css">
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="../css/style-user-profile.css">



</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>

    <div class="user-profile">
        <div id="identifiant-user">
            <!-- Requête PHP identifiant -->
        </div>
        <div id="mail-user">
            <!-- Requête PHP e-mail -->
        </div>
        <form>
            <div class="user-profile-form">
                <div id="password-user">
                    <h4 class="user-titles"> Changer de mot de passe</h4>
                </div>
                <div id="former-password">
                    <label for="formerpassword">Mot de passe actuel :</label>
                    <input type="text" id="formerpassword" name="formerpassword"><br><br>
                </div>
                <div id="new-password">
                    <label for="newpassword">Nouveau mot de passe :</label>
                    <input type="text" id="newpassword" name="newpassword"><br><br>
                </div>
                <div id="new-password-check">
                    <label for="newpasswordcheck">Vérifier le nouveau mot de passe :</label>
                    <input type="text" id="newpasswordcheck" name="newpasswordcheck"><br><br>
                </div>
                </div>
                <input type="submit" value="Valider le changement de mot de passe" id="password-change">
        </form>
    </div>


     <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>