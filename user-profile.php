<?php
session_start();
require_once "./layout/connexion_data_base.php";
if (!isset($_SESSION['user_id'])) {
    header("Location: user-login.php");
    exit();
}


$sql = "SELECT * FROM users WHERE id = ?";
$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);



$user = $stmt->fetch(PDO::FETCH_ASSOC);
// récupérer les commandes de l'utilisateur
$sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date ASC";
$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);
$orders = $stmt->fetchAll(PDO::FETCH_ASSOC);



$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $old_password = $_POST['old_password'];
    $new_password = $_POST['new_password'];
    $confirm_password = $_POST['confirm_password'];
    // récupérer le mot de passe actuel



    $sql = "SELECT password FROM users WHERE id = ?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$_SESSION['user_id']]);
    $NUser = $stmt->fetch(PDO::FETCH_ASSOC); // $NUser = on doit ajouter une autre variable que User



    if (!$NUser || !password_verify($old_password, $NUser['password'])) { // Vérifier l'ancien mot de passe
        $message = "Votre ancien mot de passe est incorrect.";
    } elseif ($new_password !== $confirm_password) {
        $message = "Les nouveaux mots de passe ne correspondent pas.";
    } else {
        $hashed_password = password_hash($new_password, PASSWORD_DEFAULT);

        $sql = "UPDATE users SET password = ? WHERE id = ?";
        $stmt = $pdo->prepare($sql);
        $stmt->execute([
            $hashed_password,
            $_SESSION['user_id']
        ]);
        $message = "Votre mot de passe a été modifié avec succès.";
    }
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

    <title>Mon Profil</title>
    <link rel="stylesheet" type="text/css" href="../css/style-top-menu.css">
    <link rel="stylesheet" type="text/css" href="./css/style-user-profile.css">



</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>
    <div class="user-profile">
        <?php if ($user) { ?>

            <!-- Affiche le nom de l'utilisateur lorsqu'il se connecte sur la page-->

            <h1>Bienvenue <?php echo htmlspecialchars($user['username']); ?> !</h1>


            <!-- Sinon affiche un message d'erreur-->
        <?php } else { ?>
            <p>Utilisateur introuvable.</p> <?php } ?>


    </div>

    <!-- script qui empêche l'utilisateur d'acheter un même film 2 fois -->

    <?php if (isset($_GET['deja_achete'])) {
        echo '<p class="error-message">  Vous avez déjà acheté : ' . htmlspecialchars($_GET['deja_achete']) . '. Ce film ne sera pas commandé une deuxième fois.
        Les autres films ont été commandés avec succès ! </p>';
    } ?>

    <hr>


    <div class="profile-layout">

        <section class="order-history">
            <h2>Historique des commandes</h2>
            <?php if (!empty($orders)) { ?>
                <?php $numero_commande = 0; ?>
                <?php foreach ($orders as $order): ?>
                    <?php $numero_commande++; ?>
                    <div class="order-number">
                        <h3>Commande N° <?php echo $numero_commande; ?></h3>
                    </div>
                    <div class="order-details">
                        <p>Date : <?php echo date('d/m/Y à H:i', strtotime($order['order_date'])); ?></p>
                        <h2>Total : <?php echo number_format($order['total_amount'], 2); ?> €</h2>
                    </div>
                    <?php $sql = "SELECT movies.title, movies.image, order_items.price FROM order_items
        INNER JOIN movies ON movies.id = order_items.movie_id
        WHERE order_items.order_id = ?";

                    $stmt = $pdo->prepare($sql);
                    $stmt->execute([$order['id']]);
                    $films = $stmt->fetchAll(PDO::FETCH_ASSOC);
                    ?>
                    <div class="order-history">
                        <?php foreach ($films as $film) { ?>
                            <div class="order-film">
                                <img src="<?php echo htmlspecialchars($film['image']); ?>"
                                    alt="<?php echo htmlspecialchars($film['title']); ?>"
                                    width="120">
                                <div class="film-details">
                                    <h4><?php echo htmlspecialchars($film['title']); ?></h4>
                                    <p>Prix : <?php echo number_format($film['price'], 2); ?> € </p>
                                </div>
                            </div>
                        <?php } ?>
                    </div>


                    <hr>
                <?php endforeach; ?>
            <?php } else { ?>
                <p class="no-orders">Vous n'avez pas encore passé de commande.</p>
            <?php } ?>
        </section>


        <!-- Formulaire de changement de mot de passe -->

        <section class="password-section">
            <h2>Changer mon mot de passe</h2>

            <p><?php echo htmlspecialchars($message); ?></p>
            <form class="formulaire" action="user-profile.php" method="POST">
                <div class="champ-formulaire">
                    <label for="old-password">Ancien mot de passe :</label>
                    <input type="password" name="old_password" required>
                </div>
                <div class="champ-formulaire">
                    <label for="new-password">Nouveau mot de passe :</label>
                    <input type="password" name="new_password" required>
                </div>
                <div class="champ-formulaire">
                    <label for="confirm-password">Confirmer le nouveau mot de passe :</label>
                    <input type="password" name="confirm_password" required>
                </div>
                <div class="action-formulaire">
                    <button type="submit" id="change-password">Modifier le mot de passe</button>
                </div>
            </form>
            <a href="user-profile.php"></a>
        </section>
        <div class="logout-container">
            <a href="./logout.php" class="logout-button">Déconnexion</a>
        </div>
    </div>
    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>