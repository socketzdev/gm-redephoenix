<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

if (ob_get_level()) ob_end_clean();

header('Content-Type: application/json; charset=Windows-1252');

$host = 'localhost';
$dbname = 'database';
$dbusername = 'ucp';
$password = 'rp18181533@#';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success"=>false,"message"=>"Método não permitido"]);
    exit;
}

if (!isset($_POST['username']) || empty($_POST['username'])) {
    echo json_encode(["success"=>false,"message"=>"Por favor, digite seu username."]);
    exit;
}

$username = trim($_POST['username']);

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=latin1", $dbusername, $password, [
        PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES 'latin1'"
    ]);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $stmt = $pdo->prepare("SELECT ID, Nick, Moedas, Level, VIP, Skin, Admin, Helper FROM players WHERE Nick = ?");
    $stmt->execute([$username]);
    $jogador = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$jogador) {
        echo json_encode(["success"=>false,"message"=>"Jogador não encontrado."]);
        exit;
    }
    
    $resposta = [
        "success" => true,
        "message" => "Jogador encontrado!",
        "jogador" => [
            "id" => (int)$jogador['ID'],
            "username" => $jogador['Nick'],
            "skin" => (int)$jogador['Skin'],
            "level" => (int)$jogador['Level'],
            "moedas" => (int)$jogador['Moedas'],
            "vip" => (int)$jogador['VIP'],
            "admin" => (int)$jogador['Admin'],
            "helper" => (int)$jogador['Helper']
        ]
    ];
    echo json_encode($resposta, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

} catch (Exception $e) {
    echo json_encode(["success"=>false,"message"=>"Erro no banco de dados.","erro"=>$e->getMessage()]);
}
?> 