<!-- script qui permet de relier le site à la base de données, ce script
 est ensuite chargé sur toutes les pages du site pour éviter les redondances de code -->

<?php
$host = "localhost";
$dbname = "movies_store";
$username = "root";
$password = "123456";
try {
    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $username,
        $password
    );
    
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

} catch (PDOException $erreur) {
    die("Erreur de connexion : " . $erreur->getMessage());
}
