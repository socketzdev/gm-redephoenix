<?php
session_start();
if (!isset($_SESSION['usuario_id'])) {
    header('Location: index.php');
    exit;
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="Windows-1252">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Selecione o Servidor | Loja Rede Phoenix</title>
    <style>
        body {
            background: #1a1a26;
            color: #fff;
            font-family: 'Rubik', Arial, sans-serif;
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container-selecao {
            background: #23223a;
            border-radius: 18px;
            box-shadow: 0 8px 32px #0006;
            padding: 40px 32px 32px 32px;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-width: 320px;
        }
        h1 {
            font-size: 2rem;
            margin-bottom: 32px;
            color: #9e6bff;
            letter-spacing: 1px;
        }
        .btn-selecao {
            width: 220px;
            padding: 18px 0;
            margin: 12px 0;
            font-size: 1.2rem;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            background: #2d2d4d;
            color: #fff;
            cursor: pointer;
            transition: background 0.2s, transform 0.2s;
            box-shadow: 0 2px 8px #0003;
        }
        .btn-selecao:hover {
            background: #9e6bff;
            color: #fff;
            transform: translateY(-2px) scale(1.03);
        }
        @media (max-width: 600px) {
            .container-selecao {
                min-width: 90vw;
                padding: 24px 8px;
            }
            h1 {
                font-size: 1.3rem;
            }
            .btn-selecao {
                width: 100%;
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
    <div class="container-selecao">
        <h1>Selecione o Servidor</h1>
        <a href="termos.php"><button class="btn-selecao">Início</button></a>
        <a href="menu_loja.php"><button class="btn-selecao">SA:MP</button></a>
    </div>
</body>
</html> 