<?php
$host = "127.0.0.1";
$db   = "sigaa_legado";
$user = "sigaa_app";
$pass = "App_Sigaa_2026!";

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) {
    die("Erro de conexão com o banco de dados.");
}
?>  