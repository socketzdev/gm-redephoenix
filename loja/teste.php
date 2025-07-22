<?php
// Arquivo de teste para verificar se o sistema está funcionando
echo "Teste de conexão PHP - OK<br>";

// Testar configurações básicas
ini_set('default_charset', 'Windows-1252');
date_default_timezone_set('America/Sao_Paulo');

echo "Configurações básicas - OK<br>";

// Testar conexão com banco
try {
    $host = 'localhost';
    $dbname = 'database';
    $username = 'ucp';
    $password = 'rp18181533@#';
    
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=latin1", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Conexão com banco de dados - OK<br>";
    
    // Testar query simples
    $stmt = $pdo->query("SELECT COUNT(*) as total FROM players");
    $result = $stmt->fetch();
    echo "Query de teste - OK (Total de jogadores: " . $result['total'] . ")<br>";
    
} catch (Exception $e) {
    echo "Erro na conexão com banco: " . $e->getMessage() . "<br>";
}

// Testar funções básicas
echo "PHP Version: " . phpversion() . "<br>";
echo "Data/Hora: " . date('Y-m-d H:i:s') . "<br>";
echo "Charset: " . ini_get('default_charset') . "<br>";

echo "<br><strong>Sistema funcionando corretamente!</strong>";
?> 