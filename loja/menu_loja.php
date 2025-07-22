<?php
session_start();
if (!isset($_SESSION['usuario_id'])) {
    header('Location: index.php');
    exit;
}
header('Content-Type: text/html; charset=Windows-1252');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="Windows-1252">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu da Loja | Rede Phoenix</title>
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
        .menu-container {
            background: #23223a;
            border-radius: 18px;
            box-shadow: 0 8px 32px #0006;
            padding: 40px 32px 32px 32px;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-width: 340px;
        }
        h1 {
            font-size: 2rem;
            margin-bottom: 32px;
            color: #9e6bff;
            letter-spacing: 1px;
        }
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-top: 10px;
        }
        .card-menu {
            background: #2d2d4d;
            border-radius: 14px;
            box-shadow: 0 2px 8px #0003;
            padding: 32px 18px 22px 18px;
            text-align: center;
            color: #fff;
            font-size: 1.25rem;
            font-weight: bold;
            letter-spacing: 1px;
            cursor: pointer;
            transition: background 0.2s, transform 0.2s, box-shadow 0.2s;
            text-decoration: none;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }
        .card-menu:hover {
            background: #9e6bff;
            color: #fff;
            transform: translateY(-4px) scale(1.04);
            box-shadow: 0 6px 24px #9e6bff88;
        }
        .card-menu span {
            font-size: 0.95rem;
            font-weight: normal;
            color: #bdbdbd;
            margin-top: 8px;
        }
        @media (max-width: 900px) {
            .cards-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        @media (max-width: 600px) {
            .menu-container {
                min-width: 98vw;
                padding: 18px 4px;
            }
            h1 {
                font-size: 1.2rem;
            }
            .cards-grid {
                grid-template-columns: 1fr;
                gap: 16px;
            }
            .card-menu {
                font-size: 1.05rem;
                padding: 22px 8px 14px 8px;
            }
        }
    </style>
</head>
<body>
    <div class="menu-container">
        <h1>Menu da Loja</h1>
        <div class="cards-grid">
            <a href="#" class="card-menu"><img src="image/vips.png" alt="VIPs" style="height:48px;display:block;margin:0 auto;"/></a>
            <a href="#" class="card-menu"><img src="image/sócio.png" alt="Sócio" style="height:48px;display:block;margin:0 auto;"/></a>
            <a href="#" class="card-menu"><img src="image/lojavip.png" alt="Loja VIP" style="height:48px;display:block;margin:0 auto;"/></a>
            <a href="#" class="card-menu"><img src="image/itensdomes.png" alt="Itens do Mês" style="height:48px;display:block;margin:0 auto;"/></a>
            <a href="#" class="card-menu"><img src="image/kms.png" alt="KM" style="height:48px;display:block;margin:0 auto;"/></a>
        </div>
    </div>
</body>
</html> 