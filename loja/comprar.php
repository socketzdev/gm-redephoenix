<?php
require_once('vendor/autoload.php');
require_once 'config.php';

// Headers de segurança
header('Content-Type: text/html; charset=Windows-1252');
header('X-Content-Type-Options: nosniff');
header('X-Frame-Options: DENY');
header('X-XSS-Protection: 1; mode=block');
header('Referrer-Policy: strict-origin-when-cross-origin');

// Verificar se é uma requisição POST válida
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Verificar CSRF token (implementar se necessário)
    if (!isset($_POST['csrf_token']) || $_POST['csrf_token'] !== $_SESSION['csrf_token'] ?? '') {
        http_response_code(403);
        die('Acesso negado');
    }
}

// Função de sanitização
function h($str) { 
    return htmlspecialchars($str, ENT_QUOTES, 'Windows-1252'); 
}

// Validar e buscar produto
$produto_id = isset($_GET['produto_id']) ? intval($_GET['produto_id']) : (isset($_POST['produto_id']) ? intval($_POST['produto_id']) : 0);
$produto = null;

if ($produto_id > 0) {
    try {
        $stmt = $pdo->prepare('SELECT * FROM loja_produtos WHERE id = ? AND ativo = 1');
        $stmt->execute([$produto_id]);
        $produto = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if (!$produto) {
            logActivity('produto_nao_encontrado', 'Tentativa de acessar produto inexistente: ' . $produto_id);
            header('Location: index.php?erro=produto_nao_encontrado');
            exit;
        }
    } catch (Exception $e) {
        error_log("Erro ao buscar produto: " . $e->getMessage());
        logActivity('erro_buscar_produto', 'Erro: ' . $e->getMessage());
        header('Location: index.php?erro=erro_interno');
        exit;
    }
} else {
    header('Location: index.php?erro=produto_invalido');
    exit;
}

// Processar formulário de compra
if ($_SERVER['REQUEST_METHOD'] === 'POST' && $produto) {
    // Sanitizar e validar dados
    $nome = sanitizeInput($_POST['nome'] ?? '');
    $cpf = sanitizeInput($_POST['cpf'] ?? '');
    $email = sanitizeInput($_POST['email'] ?? '');
    
    $erros = [];
    
    // Validações
    if (empty($nome) || strlen($nome) < 3) {
        $erros[] = 'Nome deve ter pelo menos 3 caracteres.';
    }
    
    if (empty($cpf) || !validateCPF($cpf)) {
        $erros[] = 'CPF inválido.';
    }
    
    if (empty($email) || !validateEmail($email)) {
        $erros[] = 'E-mail inválido.';
    }
    
    // Verificar se já existe pedido pendente para este CPF/email
    try {
        $stmt = $pdo->prepare("
            SELECT COUNT(*) as total 
            FROM loja_pedidos 
            WHERE (cpf = ? OR email = ?) 
            AND status IN ('pendente', 'pago') 
            AND created_at > DATE_SUB(NOW(), INTERVAL 1 HOUR)
        ");
        $stmt->execute([$cpf, $email]);
        $pedidosRecentes = $stmt->fetch();
        
        if ($pedidosRecentes['total'] > 0) {
            $erros[] = 'Já existe um pedido pendente para este CPF/e-mail. Aguarde 1 hora ou entre em contato.';
        }
    } catch (Exception $e) {
        error_log("Erro ao verificar pedidos recentes: " . $e->getMessage());
    }
    
    if (empty($erros)) {
        // Gerar pagamento PIX
        try {
            $client = new \GuzzleHttp\Client([
                'timeout' => 30,
                'connect_timeout' => 10
            ]);
            
            // Obter token de acesso
            $base64 = base64_encode(GRXPAY_CLIENT_ID . ':' . GRXPAY_CLIENT_SECRET);
            $response = $client->request('POST', GRXPAY_API_URL . '/oauth/token', [
                'headers' => [
                    'accept' => 'application/json',
                    'authorization' => 'Basic ' . $base64,
                ],
            ]);
            
            $body = json_decode($response->getBody(), true);
            $token = $body['access_token'] ?? null;
            
            if (!$token) {
                throw new Exception('Token de acesso não obtido');
            }
            
            // Gerar QR Code PIX
            $payload = [
                'amount' => floatval($produto['preco']),
                'external_id' => 'PHX_' . time() . '_' . $produto_id,
                'postbackUrl' => 'http://localhost/phoenixomp/loja/webhook_grxpay.php',
                'payerQuestion' => 'Pagamento Loja Phoenix - ' . $produto['nome'],
                'payer' => [
                    'name' => $nome,
                    'document' => preg_replace('/[^0-9]/', '', $cpf),
                    'email' => $email
                ]
            ];
            
            $response2 = $client->request('POST', GRXPAY_API_URL . '/pix/qrcode', [
                'headers' => [
                    'accept' => 'application/json',
                    'authorization' => 'Bearer ' . $token,
                    'content-type' => 'application/json'
                ],
                'json' => $payload
            ]);
            
            $body2 = json_decode($response2->getBody(), true);
            
            if (isset($body2['qrcode'])) {
                $qrcode = $body2['qrcode'];
                $qrCodeImage = $body2['qrCodeImage'] ?? null;
                $transactionId = $body2['id'] ?? null;
                
                // Salvar pedido no banco
                try {
                    $stmt = $pdo->prepare("
                        INSERT INTO loja_pedidos 
                        (nome_jogador, email, produto_id, quantidade, valor_total, status, metodo_pagamento, ip_address, user_agent) 
                        VALUES (?, ?, ?, ?, ?, 'pendente', 'pix', ?, ?)
                    ");
                    
                    $stmt->execute([
                        $nome,
                        $email,
                        $produto_id,
                        1,
                        $produto['preco'],
                        $_SERVER['REMOTE_ADDR'] ?? '',
                        $_SERVER['HTTP_USER_AGENT'] ?? ''
                    ]);
                    
                    $pedido_id = $pdo->lastInsertId();
                    
                    // Log de sucesso
                    logActivity('pedido_criado', "Pedido criado: ID $pedido_id - $nome - R$ " . $produto['preco'], null);
                    
                } catch (Exception $e) {
                    error_log("Erro ao salvar pedido: " . $e->getMessage());
                    $erro_msg = 'Erro ao processar pedido. Tente novamente.';
                }
                
            } else {
                $erro_msg = 'Erro ao gerar pagamento PIX. Tente novamente.';
                logActivity('erro_gerar_pix', 'Erro na API GRXPay: ' . json_encode($body2));
            }
            
        } catch (Exception $e) {
            error_log("Erro ao processar pagamento: " . $e->getMessage());
            logActivity('erro_processar_pagamento', 'Erro: ' . $e->getMessage());
            $erro_msg = 'Erro ao processar pagamento. Tente novamente mais tarde.';
        }
        
    } else {
        $erro_msg = implode('<br>', $erros);
        logActivity('erro_validacao', 'Erros de validação: ' . implode(', ', $erros));
    }
}

// Log de acesso à página de compra
logActivity('acesso_comprar', "Acesso à página de compra - Produto: {$produto['nome']}", null);
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="Windows-1252">
    <title>Checkout - Loja Phoenix</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Barlow:wght@700&family=Rubik:wght@400;700&family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(120deg, #181825 0%, #232336 100%);
            color: #eee;
            font-family: 'Inter', 'Rubik', Arial, sans-serif;
            margin: 0;
            min-height: 100vh;
        }
        html, body {
            min-height: 100vh;
            height: auto;
            overflow-x: hidden;
            overflow-y: auto;
        }
        .checkout-ultra {
            min-height: 100vh;
            height: auto;
            overflow: visible;
            display: flex;
            flex-direction: row;
            flex-wrap: nowrap;
        }
        .checkout-left, .checkout-right {
            overflow: visible;
            height: auto;
            min-height: 0;
            display: flex;
            flex-direction: column;
        }
        .checkout-left {
            flex-basis: 36vw;
            max-width: 420px;
            min-width: 260px;
            justify-content: flex-start;
            background: linear-gradient(135deg, #232336 80%, #2d1e4f 100%);
            /* cor para separar visualmente, sem sombra 3D */
        }
        .checkout-right {
            flex: 1;
            min-width: 0;
            justify-content: flex-start;
            align-items: center;
            height: 100vh;
            overflow-y: auto;
        }
        .checkout-content-ultra {
            width: 100%;
            max-width: 480px;
            margin: 0 auto;
            padding: 32px 18px 18px 18px;
            display: flex;
            flex-direction: column;
            align-items: stretch;
            max-height: none;
            overflow: visible;
        }
        .resumo-ultra, .pix-instructions {
            flex-shrink: 0;
        }
        .checkout-branding {
            padding: 28px 18px 0 18px;
            /* padding reduzido */
            display: flex;
            flex-direction: column;
            align-items: flex-start;
        }
        .checkout-branding .logo {
            width: 48px;
            height: 48px;
            margin-bottom: 10px;
            filter: drop-shadow(0 2px 8px #9e6bff88);
        }
        .checkout-branding h1 {
            font-size: 1.4rem;
            margin-bottom: 4px;
            color: #fff;
            font-family: 'Barlow', Arial, sans-serif;
            letter-spacing: 1.5px;
            font-weight: 700;
        }
        .checkout-branding .subtitle {
            font-size: 1rem;
            margin-bottom: 10px;
            color: #bdbdbd;
        }
        .checkout-branding .secure {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #4ade80;
            font-size: 1.08rem;
            font-weight: 600;
            margin-bottom: 18px;
        }
        .checkout-branding .secure svg {
            width: 22px;
            height: 22px;
        }
        .checkout-benefits {
            margin-top: 10px;
            background: #1e1e2e;
            border-radius: 16px;
            padding: 12px 10px 10px 10px;
            color: #fff;
            box-shadow: 0 2px 8px #9e6bff22;
            font-size: 0.98rem;
        }
        .checkout-benefits ul {
            padding-left: 18px;
            margin: 0;
        }
        .checkout-benefits li {
            margin-bottom: 5px;
            color: #bdbdbd;
            font-size: 0.95rem;
        }
        .checkout-benefits li strong {
            color: #9e6bff;
        }
        .checkout-support {
            margin-top: 14px;
            background: #232336;
            border-radius: 14px;
            padding: 10px 10px;
            color: #fff;
            font-size: 0.95rem;
            box-shadow: 0 1px 6px #9e6bff11;
        }
        .checkout-support .support-title {
            color: #9e6bff;
            font-weight: bold;
            margin-bottom: 8px;
        }
        .checkout-support .support-links a {
            color: #4ade80;
            text-decoration: none;
            margin-right: 18px;
            font-weight: 600;
        }
        .checkout-footer {
            padding: 12px 18px 12px 18px;
            color: #bdbdbd;
            font-size: 0.92rem;
            text-align: left;
        }
        .checkout-footer a {
            color: #9e6bff;
            text-decoration: none;
            margin-right: 18px;
        }
        .checkout-steps-ultra {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 18px;
            margin-bottom: 12px;
        }
        .step-ultra {
            display: flex;
            align-items: center;
            gap: 7px;
            font-size: 1.08rem;
            color: #bdbdbd;
            font-weight: 600;
        }
        .step-ultra.active {
            color: #9e6bff;
        }
        .step-dot-ultra {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #9e6bff;
            display: inline-block;
        }
        .step-ultra:not(.active) .step-dot-ultra {
            background: #44445a;
        }
        .resumo-ultra {
            background: none;
            border-radius: 0;
            padding: 0 0 18px 0;
            margin-bottom: 28px;
            color: #fff;
            box-shadow: none;
            font-size: 1.13rem;
            display: flex;
            align-items: flex-start;
            gap: 16px;
            border: none;
            position: relative;
        }
        .resumo-ultra .produto-icon {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            background: linear-gradient(135deg, #9e6bff 0%, #232336 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            margin-right: 14px;
            box-shadow: none;
        }
        .resumo-ultra .produto-icon img {
            width: 90%;
            height: auto;
        }
        .resumo-ultra-info {
            display: flex;
            flex-direction: column;
            gap: 0;
            width: 100%;
        }
        .resumo-ultra-info .produto-nome {
            font-family: 'Barlow', 'Rubik', Arial, sans-serif;
            font-size: 1.45rem;
            font-weight: 800;
            color: #9e6bff;
            margin-bottom: 2px;
            letter-spacing: 0.2px;
            line-height: 1.1;
            text-shadow: none;
        }
        .resumo-ultra-info .produto-valor {
            color: #fff;
            font-weight: 700;
            font-size: 1.13rem;
            margin-bottom: 2px;
            text-align: left;
            letter-spacing: 0.2px;
            text-shadow: none;
            filter: none;
        }
        .resumo-ultra-info .produto-desc {
            color: #bdbdbd;
            font-size: 0.97rem;
            margin-bottom: 0;
            margin-top: 2px;
            font-family: 'Rubik', Arial, sans-serif;
        }
        .resumo-ultra-info .produto-selo {
            display: inline-block;
            background: linear-gradient(90deg, #9e6bff 100%);
            color: #232336;
            font-size: 0.85rem;
            font-weight: 600;
            border-radius: 999px;
            padding: 2px 10px;
            margin: 4px 0 0 0;
            letter-spacing: 0.1px;
            text-align: center;
            box-shadow: none;
            animation: none;
            max-width: 180px;
            min-width: 0;
        }
        .erro-ultra {
            color: #bc73c5;
            background: #2a1a1a;
            border-radius: 8px;
            padding: 14px;
            margin-bottom: 18px;
            text-align: center;
            font-size: 1.08rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .erro-ultra svg {
            color: #bc73c5;
            width: 22px;
            height: 22px;
        }
        .form-group-ultra {
            margin-bottom: 14px;
        }
        .form-group-ultra label {
            font-size: 1rem;
            font-weight: 600;
            color: #9e6bff;
            margin-bottom: 2px;
            letter-spacing: 0.08px;
            display: block;
            text-shadow: none;
        }
        .form-group-ultra input {
            width: 100%;
            height: auto;
            padding: 12px 14px;
            font-size: 1.05rem;
            background: #181825;
            border: 1.5px solid #3a2b5c;
            border-radius: 8px;
            color: #fff;
            margin-top: 2px;
            box-sizing: border-box;
            transition: border 0.2s, box-shadow 0.2s, background 0.2s;
            outline: none;
        }
        .form-group-ultra input:focus {
            border: 1.5px solid #9e6bff;
            box-shadow: 0 0 0 2px #9e6bff33;
            background: #232336;
        }
        .form-group-ultra input::placeholder {
            color: #bdbdbd;
            opacity: 1;
            font-weight: 400;
            letter-spacing: 0.2px;
        }
        .form-group-ultra input:hover {
            border: 1.5px solid #9e6bff;
            background: #232336;
        }
        .form-group-ultra .input-icon-ultra {
            display: none;
        }
        .checkout-btn-ultra {
            display: block;
            margin: 24px auto 0 auto;
            padding: 14px 0;
            width: 80%;
            font-size: 1.13rem;
            border-radius: 10px;
            font-weight: 800;
            letter-spacing: 0.5px;
            background: linear-gradient(90deg, #9e6bff 0%, #7c3aed 100%);
            color: #fff;
            border: none;
            box-shadow: 0 2px 8px #9e6bff22;
            transition: background 0.2s, box-shadow 0.2s, transform 0.15s;
            text-transform: uppercase;
            cursor: pointer;
        }
        .checkout-btn-ultra:hover {
            background: linear-gradient(90deg, #7c3aed 0%, #9e6bff 100%);
            transform: translateY(-1px) scale(1.02);
            box-shadow: 0 4px 16px #9e6bff44;
        }
        .qrcode-area-ultra {
            display: flex;
            flex-direction: column;
            align-items: center;
            margin-top: 10px;
        }
        .qrcode-img-ultra {
            margin-bottom: 18px;
            background: #fff;
            padding: 10px;
            border-radius: 10px;
            box-shadow: 0 2px 12px #9e6bff33;
        }
        .qrcode-code-ultra {
            background: #232336;
            color: #fff;
            font-size: 0.98rem;
            border-radius: 10px;
            padding: 8px 8px;
            word-break: break-all;
            margin-bottom: 14px;
            text-align: center;
            box-shadow: 0 1px 4px #9e6bff22;
        }
        .copy-btn-ultra {
            margin-bottom: 10px;
            font-size: 0.98rem;
            background: #9e6bff;
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 8px 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }
        .copy-btn-ultra.copied {
            background: #4ade80;
            color: #232336;
        }
        .info-ultra {
            color: #bdbdbd;
            font-size: 0.95rem;
            text-align: center;
            margin-top: 10px;
        }
        .success-check-ultra {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 18px;
        }
        .success-check-ultra svg {
            width: 36px;
            height: 36px;
            color: #4ade80;
            animation: pop 0.5s cubic-bezier(.68,-0.55,.27,1.55) 1;
        }
        /* Remover o CSS da .pix-instructions */
        /* Remover o HTML do box de instruções */
        @media (max-width: 1100px) {
            .checkout-ultra { flex-direction: column; }
            .checkout-left, .checkout-right {
                max-width: 100vw;
                min-width: 0;
                height: auto;
                min-height: 0;
            }
            .checkout-left { border-radius: 0 0 22px 22px; }
        }
        @media (max-width: 700px) {
            .checkout-ultra { flex-direction: column; }
            .checkout-content-ultra, .checkout-branding, .checkout-footer { padding: 8px 2vw 8px 2vw; }
            .checkout-content-ultra { 
                max-width: 99vw;
                margin-top: 24px;
                background: #181825;
                position: relative;
                z-index: 1;
                border-radius: 12px;
            }
            .checkout-branding { padding-top: 12px; }
            .checkout-left { display: block; width: 100%; max-width: 100vw; border-radius: 0; }
            .checkout-right { width: 100%; max-width: 100vw; }
        }
        /* Remove qualquer barra de rolagem forçada */
        ::-webkit-scrollbar, ::-webkit-scrollbar-thumb, ::-webkit-scrollbar-track {
            display: initial !important;
            width: initial !important;
            background: initial !important;
        }
    </style>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
</head>
<body>
<div class="checkout-ultra">
    <div class="checkout-left">
        <div>
            <div class="checkout-branding">
                <img src="https://media.discordapp.net/attachments/1390143756392595509/1395899358628675706/logo.png?ex=687c2015&is=687ace95&hm=284aefad5d58d0411927b7c71af8826867b30145aa7c33267de702a6853b9db6&=&format=webp&quality=lossless" alt="PIX" class="logo">
                <h1>Loja Phoenix</h1>
                <div class="subtitle">Checkout de pagamento rápido, seguro e transparente.</div>
                <div class="secure"><svg fill="none" viewBox="0 0 24 24"><path d="M12 3C7.03 3 3 7.03 3 12c0 4.97 4.03 9 9 9s9-4.03 9-9c0-4.97-4.03-9-9-9zm0 16c-3.86 0-7-3.14-7-7 0-3.86 3.14-7 7-7 3.86 0 7 3.14 7 7 0 3.86-3.14 7-7 7zm-1-4h2v2h-2zm0-8h2v6h-2z" fill="currentColor"/></svg> Pagamento 100% seguro</div>
                <div class="checkout-benefits">
                    <ul>
                        <li><strong>Confirmação automática:</strong> Receba seu produto em instantes após o pagamento.</li>
                        <li><strong>PIX instantâneo:</strong> QRCode válido para todos os bancos e carteiras digitais.</li>
                        <li><strong>Privacidade:</strong> Seus dados são protegidos e nunca compartilhados.</li>
                        <li><strong>Atendimento humano:</strong> Suporte rápido via WhatsApp e e-mail.</li>
                        <li><strong>Compra protegida:</strong> Ambiente seguro com criptografia de ponta a ponta.</li>
                    </ul>
                </div>
                <div class="checkout-support">
                    <div class="support-title">Precisa de ajuda?</div>
                    <div class="support-links">
                        <a href="https://wa.me/5581999999999" target="_blank">WhatsApp</a>
                        <a href="mailto:suporte@redephoenix.com.br">E-mail</a>
                        <a href="#">FAQ</a>
                    </div>
                    <div style="margin-top:8px; color:#bdbdbd; font-size:0.97rem;">Dúvidas sobre o pagamento? Fale com nosso time!</div>
                </div>
            </div>
        </div>
        <div class="checkout-footer">
            &copy; <?=date('Y')?> Loja Phoenix. Todos os direitos reservados.<br>
            <a href="#">Termos de uso</a>
            <a href="#">Política de privacidade</a>
            <a href="#">Contato</a>
        </div>
    </div>
    <div class="checkout-right">
        <div class="checkout-content-ultra">
            <div class="checkout-steps-ultra">
                <div class="step-ultra<?=(($_SERVER['REQUEST_METHOD'] !== 'POST' || !empty($erro_msg)) ? ' active' : '')?>"><span class="step-dot-ultra"></span>Identificação</div>
                <div class="step-ultra<?=($_SERVER['REQUEST_METHOD'] === 'POST' && empty($erro_msg) ? ' active' : '')?>"><span class="step-dot-ultra"></span>Pagamento</div>
            </div>
<?php if (!$produto): ?>
    <div class="erro-ultra"><svg fill="none" viewBox="0 0 24 24"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm-1-13h2v6h-2zm0 8h2v2h-2z" fill="currentColor"/></svg> Produto não encontrado.</div>
<?php elseif ($_SERVER['REQUEST_METHOD'] === 'POST' && empty($erro_msg)): ?>
    <div class="success-check-ultra"><svg fill="none" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10" fill="#232336"/><path d="M7 13l3 3 7-7" stroke="#4ade80" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/></svg></div>
    <div class="resumo-ultra">
        <div class="produto-icon"><img src="image/<?=h($produto['imagem'] ?? 'KMS.psd')?>" alt="Produto"></div>
        <div class="resumo-ultra-info">
            <div class="produto-nome"><?=h($produto['nome'])?></div>
            <div class="produto-valor">R$<?=number_format($produto['preco'],2,',','.')?></div>
            <div class="produto-desc">Pagamento realizado por PIX. Confirmação automática em até 1 minuto após o pagamento.</div>
            <div style="color:#4ade80; font-size:0.98rem; margin-top:6px;">Status: <b>AGUARDANDO PAGAMENTO</b></div>
        </div>
    </div>
    <div class="qrcode-area-ultra">
        <div class="qrcode-img-ultra" id="pix-qrcode-img"></div>
        <div class="qrcode-code-ultra" id="pix-qrcode-code"><?=h($qrcode)?></div>
        <button class="copy-btn-ultra" id="copy-btn">Copiar código PIX</button>
        <div class="info-ultra">Abra seu app bancário, escolha <b>PIX Copia e Cola</b> ou escaneie o QRCode para pagar.<br>Após o pagamento, a confirmação é automática.<br><span style="color:#ffb300; font-size:0.97rem;">O QRCode expira em 30 minutos.</span></div>
    </div>
    <script>
    new QRCode(document.getElementById('pix-qrcode-img'), {
        text: "<?=h($qrcode)?>",
        width: 220,
        height: 220
    });
    document.getElementById('copy-btn').onclick = function() {
        navigator.clipboard.writeText("<?=h($qrcode)?>");
        this.textContent = 'Copiado!';
        this.classList.add('copied');
        setTimeout(() => { this.textContent = 'Copiar código PIX'; this.classList.remove('copied'); }, 2000);
    };
    </script>
<?php else: ?>
    <div class="resumo-ultra">
        <div class="produto-icon"><img src="image/<?=h($produto['imagem'] ?? 'KMS.psd')?>" alt="Produto"></div>
        <div class="resumo-ultra-info">
            <div class="produto-nome"><?=h($produto['nome'])?></div>
            <div class="produto-valor">R$<?=number_format($produto['preco'],2,',','.')?></div>
            <div class="produto-desc">Pagamento via PIX. Confirmação automática após o pagamento.</div>
            <div class="produto-selo">Entrega automática</div>
        </div>
    </div>
    <?php if (!empty($erro_msg)): ?><div class="erro-ultra"><svg fill="none" viewBox="0 0 24 24"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm-1-13h2v6h-2zm0 8h2v2h-2z" fill="currentColor"/></svg> <?=$erro_msg?></div><?php endif; ?>
    <form method="post" autocomplete="off">
        <input type="hidden" name="produto_id" value="<?=h($produto_id)?>"> 
        <div class="form-group-ultra">
            <label for="nome">Nome completo</label>
            <span class="input-icon-ultra"><svg fill="none" viewBox="0 0 24 24"><path d="M12 12c2.7 0 8 1.34 8 4v2H4v-2c0-2.66 5.3-4 8-4zm0-2a4 4 0 100-8 4 4 0 000 8z" fill="currentColor"/></svg></span>
            <input type="text" name="nome" id="nome" required autocomplete="off">
        </div>
        <div class="form-group-ultra">
            <label for="cpf">CPF</label>
            <span class="input-icon-ultra cpf"><svg fill="none" viewBox="0 0 24 24"><path d="M12 12c2.7 0 8 1.34 8 4v2H4v-2c0-2.66 5.3-4 8-4zm0-2a4 4 0 100-8 4 4 0 000 8z" fill="currentColor"/></svg></span>
            <input type="text" name="cpf" id="cpf" maxlength="14" required autocomplete="off">
        </div>
        <div class="form-group-ultra">
            <label for="email">E-mail</label>
            <span class="input-icon-ultra email"><svg fill="none" viewBox="0 0 24 24"><path d="M20 4H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z" fill="currentColor"/></svg></span>
            <input type="email" name="email" id="email" required autocomplete="off">
        </div>
        <button type="submit" class="checkout-btn-ultra">Gerar Pagamento</button>
    </form>
    <!-- REMOVIDO: box de instruções -->
<?php endif; ?>
        </div>
    </div>
</div>
</body>
</html> 