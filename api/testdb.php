<?php
$host = 'localhost';
$db   = 'database';
$user = 'ucp';
$pass = 'rp18181533@#';

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) {
    die('Erro de conexão: ' . $conn->connect_error);
}
echo 'Conexão OK!';
$conn->close();