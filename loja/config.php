<?php
ini_set('default_charset', 'Windows-1252');
date_default_timezone_set('America/Sao_Paulo');

define('DB_HOST', 'localhost');
define('DB_NAME', 'database');
define('DB_USER', 'ucp');
define('DB_PASS', 'rp18181533@#');

define('APP_NAME', 'Rede Phoenix');
define('APP_VERSION', '1.0');
define('APP_URL', '/phoenixomp/Loja');

define('SESSION_TIMEOUT', 3600);
define('PASSWORD_MIN_LENGTH', 6);

define('PRIMARY_COLOR', '#9e6bff');
define('DARK_COLOR', '#1a1313');
define('CARD_COLOR', '#2a1a1a');

$host = 'localhost';
$dbname = 'database';
$username = 'ucp';
$password = 'rp18181533@#';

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

function createTables($pdo) {
    $sql = "CREATE TABLE IF NOT EXISTS loja_produtos (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nome VARCHAR(255) NOT NULL,
        descricao TEXT,
        preco DECIMAL(10,2) NOT NULL,
        moedas INT NOT NULL,
        imagem VARCHAR(255),
        ativo BOOLEAN DEFAULT TRUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )";
    $pdo->exec($sql);
    
    $sql = "CREATE TABLE IF NOT EXISTS loja_usuarios (
        id INT AUTO_INCREMENT PRIMARY KEY,
        player_id INT NOT NULL,
        username VARCHAR(255) NOT NULL,
        moedas INT DEFAULT 0,
        level INT DEFAULT 1,
        vip INT DEFAULT 0,
        skin INT DEFAULT 1,
        admin INT DEFAULT 0,
        helper INT DEFAULT 0,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        UNIQUE KEY unique_player (player_id),
        UNIQUE KEY unique_username (username)
    )";
    $pdo->exec($sql);
    
    $sql = "CREATE TABLE IF NOT EXISTS loja_pedidos (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nome_jogador VARCHAR(255) NOT NULL,
        email VARCHAR(255),
        produto_id INT,
        quantidade INT DEFAULT 1,
        valor_total DECIMAL(10,2) NOT NULL,
        status ENUM('pendente', 'pago', 'entregue', 'cancelado') DEFAULT 'pendente',
        metodo_pagamento VARCHAR(50),
        comprovante VARCHAR(255),
        observacoes TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        FOREIGN KEY (produto_id) REFERENCES loja_produtos(id)
    )";
    $pdo->exec($sql);
    
    $sql = "CREATE TABLE IF NOT EXISTS loja_logs (
        id INT AUTO_INCREMENT PRIMARY KEY,
        acao VARCHAR(100) NOT NULL,
        descricao TEXT,
        ip VARCHAR(45),
        user_agent TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )";
    $pdo->exec($sql);
}

createTables($pdo);
?> 