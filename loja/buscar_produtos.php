<?php
ini_set('default_charset', 'Windows-1252');
header('Content-Type: application/json; charset=Windows-1252');

require_once 'config.php';

try {
    $stmt = $pdo->prepare("SELECT * FROM loja_produtos WHERE ativo = 1 ORDER BY preco ASC");
    $stmt->execute();
    $produtos = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    echo json_encode($produtos);
} catch (Exception $e) {
    echo json_encode(['erro' => $e->getMessage()]);
}
?> 