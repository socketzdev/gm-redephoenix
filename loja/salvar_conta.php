<?php
require_once 'config.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['success' => false, 'message' => 'Método não permitido']);
    exit;
}

if (!isset($_POST['username']) || empty($_POST['username'])) {
    echo json_encode([
        'success' => false,
        'message' => 'Por favor, digite seu username para continuar.'
    ]);
    exit;
}

$username = trim($_POST['username']);

try {
    $stmt = $pdo->prepare("SELECT ID, Nick, Moedas, Level, VIP, Skin, Admin, Helper FROM players WHERE Nick = ?");
    $stmt->execute([$username]);
    $jogador = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$jogador) {
        echo json_encode([
            'success' => false,
            'message' => 'Jogador não encontrado na tabela players.'
        ]);
        exit;
    }
    
    $player_id = $jogador['ID'];
    $moedas = $jogador['Moedas'];
    $level = $jogador['Level'];
    $vip = $jogador['VIP'];
    $skin = $jogador['Skin'];
    $admin = $jogador['Admin'];
    $helper = $jogador['Helper'];
    
    $stmt = $pdo->prepare("INSERT INTO loja_usuarios (player_id, username, moedas, level, vip, skin, admin, helper) VALUES (?, ?, ?, ?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE moedas = VALUES(moedas), level = VALUES(level), vip = VALUES(vip), skin = VALUES(skin), admin = VALUES(admin), helper = VALUES(helper)");
    
    $stmt->execute([
        $player_id,
        $username,
        $moedas,
        $level,
        $vip,
        $skin,
        $admin,
        $helper
    ]);
    
    $stmt = $pdo->prepare("SELECT id FROM loja_usuarios WHERE username = ?");
    $stmt->execute([$username]);
    $usuario = $stmt->fetch();
    $usuario_id = $usuario['id'];

    session_start();
    $_SESSION['usuario_id'] = $usuario_id;
    $_SESSION['username'] = $username;
    $_SESSION['skin'] = $skin;
    $_SESSION['level'] = $level;
    $_SESSION['moedas'] = $moedas;
    $_SESSION['vip'] = $vip;
    $_SESSION['admin'] = $admin;
    $_SESSION['helper'] = $helper;

    echo json_encode([
        'success' => true,
        'message' => 'Login realizado com sucesso! Bem-vindo(a)!',
        'usuario_id' => $usuario_id,
        'redirect' => 'coins.php'
    ]);

} catch (PDOException $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log("Erro ao salvar conta: " . $e->getMessage());
    error_log("Arquivo: " . $e->getFile() . " Linha: " . $e->getLine());

    $errorMessage = 'Ocorreu um erro ao salvar sua conta. Por favor, tente novamente mais tarde.';
    
    if (strpos($e->getMessage(), 'unique_player') !== false) {
        $errorMessage = 'Este jogador já está registrado com outro username.';
    } else if (strpos($e->getMessage(), 'unique_username') !== false) {
        $errorMessage = 'Este username já está registrado com outro jogador.';
    }

    echo json_encode([
        'success' => false,
        'message' => $errorMessage,
        'debug' => $e->getMessage()
    ]);
}
?> 