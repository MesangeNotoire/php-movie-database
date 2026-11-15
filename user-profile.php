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
    <link rel="stylesheet" type="text/css" href="../css/style-cards.css">


</head>

<body>
    <div id="top-menu">
        <?php include './layout/header.php'; ?>
    </div>
    <div class="user-profile">
        <?php if ($user) { ?>

            <h1>Bienvenue <?php echo htmlspecialchars($user['username']); ?> !</h1>
            <p>Email : <?php echo htmlspecialchars($user['email']); ?></p>
            <a href="logout.php" class="button">Déconnexion</a>
        <?php } else { ?>
            <p>Utilisateur introuvable.</p> <?php } ?>
    </div>

    <h2>Historique des commandes</h2>
    <?php if (!empty($orders)) { ?>
        <?php foreach ($orders as $order) { ?>
            <div class="order">
                <h3>Commande N° <?php echo $order['id']; ?></h3>
                <p>Date : <?php echo date('d/m/Y à H:i', strtotime($order['order_date'])); ?></p>
                <p>Total : <?php echo number_format($order['total_amount'], 2); ?> €</p>

                <h4>Films commandés :</h4>
                <?php $sql = "SELECT movies.title, movies.image, order_items.price FROM order_items
        INNER JOIN movies ON movies.id = order_items.movie_id
        WHERE order_items.order_id = ?";

                $stmt = $pdo->prepare($sql);
                $stmt->execute([$order['id']]);
                $films = $stmt->fetchAll(PDO::FETCH_ASSOC);
                ?>
                <?php foreach ($films as $film) { ?>
                    <div class="order-film">
                        <img src="<?php echo htmlspecialchars($film['image']); ?>"
                            alt="<?php echo htmlspecialchars($film['title']); ?>"
                            width="120">
                        <h4><?php echo htmlspecialchars($film['title']); ?></h4>
                        <p>Prix : <?php echo number_format($film['price'], 2); ?> € </p>
                    </div>
                <?php } ?>
            </div>
            <hr>
        <?php } ?>
    <?php } else { ?>
        <p>Vous n'avez pas encore passé de commande.</p>
    <?php } ?>
    <div id="bottom-menu">
        <?php include './layout/footer.php'; ?>
    </div>

</body>

</html>