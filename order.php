<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header('Location: user-login.php');
    exit;
}

require_once 'connexion_data_base.php';

// Récupérer les films du panier
$sql = "SELECT movies.id, movies.price
        FROM movies
        INNER JOIN cart_items ON movies.id = cart_items.movie_id
        WHERE cart_items.user_id = ?";

$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);

$films = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Vérifier si le panier est vide
if (empty($films)) {
    header('Location: cart.php');
    exit;
}

// Calculer le montant total
$total = 0;

foreach ($films as $film) {
    $total += $film['price'];
}

// Créer la commande
$sql = "INSERT INTO orders (user_id, total_amount, status)
        VALUES (?, ?, 'completed')";

$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id'], $total]);

// Récupérer l'identifiant de la commande
$order_id = $pdo->lastInsertId();

// Ajouter les films à la commande
$sql = "INSERT INTO order_items (order_id, movie_id, price)
        VALUES (?, ?, ?)";

$stmt = $pdo->prepare($sql);

foreach ($films as $film) {
    $stmt->execute([
        $order_id,
        $film['id'],
        $film['price']
    ]);
}

// Vider le panier
$sql = "DELETE FROM cart_items WHERE user_id = ?";
$stmt = $pdo->prepare($sql);
$stmt->execute([$_SESSION['user_id']]);

header('Location: user-profile.php?commande=success');
exit;