<?php
if (session_status() === PHP_SESSION_NONE) { // session_status = vérifie si la session a démarré ou pas // PHP_SESSION_NONE = la session n'est pas encore démarrée
    session_start(); // on va démarrer la session 
} ?>


<!-- Menu du haut qui est chargé sur toutes le spages avec PHP -->
<nav>
    <div id="logo-container"><a href="../index.php"><img id="logo" src="../images-ressources/logo.png" alt="retour à l'accueil"> </a> </div>
    <ul>
        <li><a href="index.php">Accueil</a></li>
        <li><a href="categorie-drama.php">Drama</a></li>
        <li><a href="categorie-action.php">Action</a></li>
        <li><a href="categorie-kids.php">Kids</a></li>
        <li><?php if (isset($_SESSION['user_id'])) { ?>
                <a href="<?php echo isset($_SESSION['user_id']) ? '../user-profile.php' : '../user-login.php'; ?>">
                    <img src="../images-ressources/user-circle.svg" alt="Accéder à mon profil" class="icon">
        </li> </a>
        <li>
            <a href="cart.php"><img src="../images-ressources/basket.svg" alt="Accéder au panier" class="icon"></a>
        </li>
    <?php } else { ?>
        <li>
            <div> <a href="../user-login.php">Se connecter</a>
        </li>
        </div>
    <?php } ?>

    </ul>
</nav>