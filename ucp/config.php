<?php
ini_set('default_charset', 'Windows-1252');
date_default_timezone_set('America/Sao_Paulo');

define('DB_HOST', 'localhost');
define('DB_NAME', 'database');
define('DB_USER', 'ucp');
define('DB_PASS', 'rp18182021@#');

define('APP_NAME', 'Phoenix OMP');
define('APP_VERSION', '1.0');
define('APP_URL', '/phoenixomp/ucp');

define('SKIN_URL', 'https://assets.open.mp/assets/images/skins');
define('LOGO_URL', 'https://media.discordapp.net/attachments/1389673748457848853/1389790205153906762/ic_launcher_foreground.webp?ex=6867e0bd&is=68668f3d&hm=8fae5f3b986f3b66d7df33e4d1dc0af8d41de7e8fb526296d1ce79294a38f1c9&=&format=webp&width=1202&height=676');

define('SESSION_TIMEOUT', 3600);
define('PASSWORD_MIN_LENGTH', 6);

define('PRIMARY_COLOR', '#df5454');
define('DARK_COLOR', '#1a1313');
define('CARD_COLOR', '#2a1a1a');

$host = 'localhost';
$dbname = 'database';
$username = 'ucp';
$password = 'rp18182021@#';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=latin1", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->exec("SET NAMES 'latin1'");
    $pdo->exec("SET CHARACTER SET latin1");
    $pdo->exec("SET character_set_connection=latin1");
    $pdo->exec("SET character_set_client=latin1");
    $pdo->exec("SET character_set_results=latin1");
} catch (PDOException $e) {
    die("Erro na conexão com o banco de dados: " . $e->getMessage());
}
?> 