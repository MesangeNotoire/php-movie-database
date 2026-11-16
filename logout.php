<?php
session_start();
$_SESSION = [];// vider la session :  si il y a un user enregister la session va etre vide   

session_destroy(); // détruire la session

header("Location: index.php");// retourner à l'accueil
exit();
