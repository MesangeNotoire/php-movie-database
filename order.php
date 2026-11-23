<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header('Location: user-login.php');
    exit;
}
require_once './layout/connexion_data_base.php';



$user_id = $_SESSION['user_id'];
try {
    $pdo->beginTransaction();


    ////// recuperer les films qui sont  deja achetes

    $sql = "SELECT m.id, m.title  FROM movies m
        INNER JOIN cart_items c ON c.movie_id = m.id  WHERE c.user_id = ?
        AND EXISTS (SELECT 1
     FROM order_items oi
INNER JOIN orders o ON o.id = oi.order_id
      WHERE oi.movie_id = m.id
     AND o.user_id = ?  AND o.status = 'completed' )";

    $stmt = $pdo->prepare($sql);
    $stmt->execute([$user_id, $user_id]);

    $films_deja_achetes = $stmt->fetchAll(PDO::FETCH_ASSOC);



    /// suppr les films  qui sont deja achetés du panier
    $sql = "DELETE FROM cart_items WHERE user_id = ? AND movie_id = ?";

    $stmt_delete = $pdo->prepare($sql);
    foreach ($films_deja_achetes as $film) {
        $stmt_delete->execute([$user_id, $film['id']]);
    }



    //recuperation des films
    $sql = "SELECT m.id, m.price  FROM movies m
        INNER JOIN cart_items c ON c.movie_id = m.id WHERE c.user_id = ?";

    $stmt = $pdo->prepare($sql);
    $stmt->execute([$user_id]);

    $films = $stmt->fetchAll(PDO::FETCH_ASSOC);



    //vérifier si le panier est vide
    if (empty($films)) {$pdo->commit();
        header('Location: cart.php?message=already_purchased');
        exit;
    }


    //calculer le total
    $total = 0;

    foreach ($films as $film) {
        $total += $film['price'];
    }



    //créer la commande
    $sql = "INSERT INTO orders (user_id, total_amount, status)
        VALUES (?, ?, 'completed')";

    $stmt = $pdo->prepare($sql);
    $stmt->execute([$user_id, $total]);
    $order_id = $pdo->lastInsertId();


    //ajouter les films à la commande
    $sql = "INSERT INTO order_items (order_id, movie_id, price)
        VALUES (?, ?, ?)";

    $stmt = $pdo->prepare($sql);
    foreach ($films as $film) {
        $stmt->execute([$order_id, $film['id'], $film['price']]);
    }

    
    //vider le panier
    $sql = "DELETE FROM cart_items WHERE user_id = ?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$user_id]);
    $pdo->commit();

    if (!empty($films_deja_achetes)) {
        $noms = array_column($films_deja_achetes, 'title');
        $message = urlencode(implode(', ', $noms));

        header("Location: user-profile.php?commande=success&deja_achete=" . $message);
    } else {
        header('Location: user-profile.php?commande=success');
    }
    exit;
} catch (Exception $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }
    die("Erreur lors de la commande : " . $e->getMessage());
}
