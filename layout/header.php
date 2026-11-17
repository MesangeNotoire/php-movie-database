<?php
if (session_status() === PHP_SESSION_NONE) { // session_status = vérifie si la session a démarré ou pas // PHP_SESSION_NONE = la session n'est pas encore démarrée
    session_start();// on va démarré la session 
}?>

<nav>
    <div id="logo-container"><img id="logo" src="../images-ressources/logo.png" alt="Logo" id="logo"></div>
    <div id="searchbar">
        <input type="search" placeholder="Rechercher un super film..." />
        <img src="./images-ressources/magnifying-glass.svg" alt="clique pour lancer la recherche" id="search" />
    </div>
    <ul>
        <li><a href="index.php">Accueil</a></li>
        <li><a href="categorie-drama.php">Drama</a></li>
        <li><a href="categorie-action.php">Action</a></li>
        <li><a href="categorie-kids.php">Kids</a></li>
    </ul>
      <?php if (isset($_SESSION['user_id'])) { ?>
    <div>  <a href="<?php echo isset($_SESSION['user_id']) ? '../user-profile.php' : '../user-login.php'; ?>">
        <img src="../images-ressources/user-circle.svg" alt="Accéder à mon profil" class="icon"> </a></div>
    <div><a href="cart.php"><img src="../images-ressources/basket.svg" alt="Accéder au panier" class="icon"></a></div>
    <?php } else { ?>
        <div> <a href="../user-login.php">Se connecter</a>
        </div>
    <?php } ?>
    <div><img src="../images-ressources/moon.svg" alt="Passer en mode sombre" class="icon"></div>
</nav>