<?php
$dsn = 'mysql:host=127.0.0.1;port=3308;dbname=veille_hub;charset=utf8mb4';

try{

   $pdo = new PDO($dsn, 'root', 'Vei8e*ord.', [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,

   ]);
}catch (PDOException $err ){
    die('connexion impossible' .$err->getMessage());
}