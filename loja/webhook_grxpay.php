<?php
require_once 'config.php';

// Headers de segurança
header('Content-Type: application/json; charset=Windows-1252');
header('X-Content-Type-Options: nosniff');
header('X-Frame-Options: DENY');

// Verificar método HTTP
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['success' => false, 'message' => 'Método não permitido']);
    exit;
}

// Verificar se é uma requisição válida da GRXPay (implementar validação de IP se necessário)
$allowed_ips = ['127.0.0.1', '::1']; // Adicione os IPs da GRXPay
$client_ip = $_SERVER['REMOTE_ADDR'] ?? '';

if (!in_array($client_ip, $allowed_ips) && !empty($allowed_ips)) {
    logActivity('webhook_ip_negado', "IP não autorizado: $client_ip");
    http_response_code(403);
    echo json_encode(['success' => false, 'message' => 'IP não autorizado']);
    exit;
}

// Receber e processar dados
$input = file_get_contents('php://input');
$post_data = $_POST;

// Log inicial
logActivity('webhook_recebido', "Webhook recebido de $client_ip - Tamanho: " . strlen($input));

// Processar dados
$data = null;

// Tentar JSON primeiro
if (!empty($input)) {
    $data = json_decode($input, true);
    if (json_last_error() !== JSON_ERROR_NONE) {
        logActivity('webhook_json_invalido', 'Erro JSON: ' . json_last_error_msg());
        $data = null;
    }
}

// Fallback para POST data
if (!$data && !empty($post_data)) {
    $data = $post_data;
    logActivity('webhook_using_post', 'Usando dados POST');
}

// Validar dados recebidos
if (!$data || !isset($data['requestBody'])) {
    logActivity('webhook_dados_invalidos', 'Dados inválidos recebidos');
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Dados inválidos']);
    exit;
}

$requestBody = $data['requestBody'];
$status = $requestBody['status'] ?? '';
$external_id = $requestBody['external_id'] ?? '';
$amount = floatval($requestBody['amount'] ?? 0);
$cpf = $requestBody['creditParty']['taxId'] ?? null;
$email = $requestBody['creditParty']['email'] ?? null;

// Log dos dados processados
logActivity('webhook_dados_processados', "Status: $status, External ID: $external_id, Valor: R$ $amount");

// Verificar se é um pagamento aprovado
if ($status !== 'PAID') {
    logActivity('webhook_status_nao_pago', "Status não pago: $status");
    http_response_code(200); // Retorna 200 para não reenviar
    echo json_encode(['success' => true, 'message' => 'Status não pago, ignorado']);
    exit;
}

// Validações
if (empty($external_id)) {
    logActivity('webhook_external_id_vazio', 'External ID está vazio');
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'External ID obrigatório']);
    exit;
}

if ($amount <= 0) {
    logActivity('webhook_valor_invalido', "Valor inválido: R$ $amount");
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Valor inválido']);
    exit;
}

// Extrair informações do external_id (formato: PHX_timestamp_produto_id)
$external_parts = explode('_', $external_id);
if (count($external_parts) !== 3 || $external_parts[0] !== 'PHX') {
    logActivity('webhook_external_id_formato_invalido', "Formato inválido: $external_id");
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Formato de ID inválido']);
    exit;
}

$timestamp = intval($external_parts[1]);
$produto_id = intval($external_parts[2]);

// Verificar se o timestamp não é muito antigo (24 horas)
if (time() - $timestamp > 86400) {
    logActivity('webhook_timestamp_expirado', "Timestamp expirado: $timestamp");
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Transação expirada']);
    exit;
}

try {
    // Buscar pedido correspondente
    $stmt = $pdo->prepare("
        SELECT p.*, pr.nome as produto_nome, pr.moedas 
        FROM loja_pedidos p 
        JOIN loja_produtos pr ON p.produto_id = pr.id 
        WHERE p.produto_id = ? AND p.status = 'pendente' 
        ORDER BY p.created_at DESC 
        LIMIT 1
    ");
    $stmt->execute([$produto_id]);
    $pedido = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$pedido) {
        logActivity('webhook_pedido_nao_encontrado', "Pedido não encontrado para produto: $produto_id");
        http_response_code(404);
        echo json_encode(['success' => false, 'message' => 'Pedido não encontrado']);
        exit;
    }

    // Verificar se o valor corresponde
    if (abs($pedido['valor_total'] - $amount) > 0.01) {
        logActivity('webhook_valor_nao_corresponde', "Valor não corresponde: esperado R$ {$pedido['valor_total']}, recebido R$ $amount");
        http_response_code(400);
        echo json_encode(['success' => false, 'message' => 'Valor não corresponde ao pedido']);
        exit;
    }

    // Buscar jogador
    $stmt = $pdo->prepare("SELECT ID, Nick, ReceberMoedas FROM players WHERE Nick = ? LIMIT 1");
    $stmt->execute([$pedido['nome_jogador']]);
    $player = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$player) {
        logActivity('webhook_jogador_nao_encontrado', "Jogador não encontrado: {$pedido['nome_jogador']}");
        http_response_code(404);
        echo json_encode(['success' => false, 'message' => 'Jogador não encontrado']);
        exit;
    }

    // Iniciar transação
    $pdo->beginTransaction();

    try {
        // Atualizar status do pedido
        $stmt = $pdo->prepare("UPDATE loja_pedidos SET status = 'pago', updated_at = NOW() WHERE id = ?");
        $stmt->execute([$pedido['id']]);

        // Creditar moedas
        $moedas_para_creditar = $pedido['moedas'];
        $stmt = $pdo->prepare("UPDATE players SET ReceberMoedas = ReceberMoedas + ? WHERE ID = ?");
        $stmt->execute([$moedas_para_creditar, $player['ID']]);

        // Verificar se o UPDATE foi bem-sucedido
        $stmt = $pdo->prepare("SELECT ReceberMoedas FROM players WHERE ID = ?");
        $stmt->execute([$player['ID']]);
        $novo_saldo = $stmt->fetch(PDO::FETCH_ASSOC);

        // Commit da transação
        $pdo->commit();

        // Log de sucesso
        logActivity('webhook_pagamento_sucesso', "Pagamento processado: {$player['Nick']} - R$ $amount - $moedas_para_creditar moedas");

        // Retornar sucesso
        http_response_code(200);
        echo json_encode([
            'success' => true,
            'message' => 'Pagamento processado com sucesso',
            'player' => $player['Nick'],
            'amount' => $amount,
            'coins' => $moedas_para_creditar,
            'new_balance' => $novo_saldo['ReceberMoedas'],
            'order_id' => $pedido['id']
        ]);

    } catch (Exception $e) {
        // Rollback em caso de erro
        $pdo->rollBack();
        throw $e;
    }

} catch (Exception $e) {
    error_log("Erro no webhook: " . $e->getMessage());
    logActivity('webhook_erro_banco', 'Erro no banco: ' . $e->getMessage());
    
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Erro interno do servidor']);
    exit;
}
?> 