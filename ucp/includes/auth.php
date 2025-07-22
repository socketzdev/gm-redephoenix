<?php
require_once 'db.php';
require_once '../config.php';

function handleLogin($username, $password) {
    global $pdo;
    
    try {
        // Validar campos
        if (empty($username) || empty($password)) {
            return ['error' => 'Preencha todos os campos!'];
        }

        $stmt = $pdo->prepare("SELECT * FROM players WHERE Nick = ?");
        $stmt->execute([$username]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if (!$user) {
            return ['error' => 'Jogador não encontrado!'];
        }

        $_SESSION['user_id'] = $user['ID'];
        $_SESSION['username'] = $user['Nick'];
        
        return ['success' => true];
    } catch (PDOException $e) {
        error_log("Erro no login: " . $e->getMessage());
        return ['error' => 'Erro no sistema. Tente novamente.'];
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';
    
    $result = handleLogin($username, $password);
    
    if (isset($result['error'])) {
        http_response_code(400);
        echo json_encode($result);
    } else {
        http_response_code(200);
        echo json_encode($result);
    }
    exit;
}

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (!isset($_SESSION['user_id'])) {
  header('Location: ' . APP_URL . '/pages/login.php');
  exit;
} 