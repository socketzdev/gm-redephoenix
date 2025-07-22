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
    <title>Termos de Compra | Loja Rede Phoenix</title>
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
        .termos-container {
            background: #23223a;
            border-radius: 18px;
            box-shadow: 0 8px 32px #0006;
            padding: 40px 32px 32px 32px;
            max-width: 600px;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        h1 {
            font-size: 2rem;
            margin-bottom: 24px;
            color: #9e6bff;
            letter-spacing: 1px;
        }
        ul.termos-lista {
            list-style: none;
            padding: 0;
            margin: 0;
            width: 100%;
        }
        ul.termos-lista li {
            margin-bottom: 16px;
            font-size: 1.05rem;
            background: #282846;
            border-radius: 8px;
            padding: 14px 18px;
            color: #fff;
            box-shadow: 0 1px 4px #0002;
        }
        ul.termos-lista li strong {
            color: #9e6bff;
        }
        @media (max-width: 600px) {
            .termos-container {
                max-width: 98vw;
                padding: 18px 4px;
            }
            h1 {
                font-size: 1.2rem;
            }
            ul.termos-lista li {
                font-size: 0.98rem;
                padding: 10px 8px;
            }
        }
    </style>
</head>
<body>
    <div class="termos-container">
        <h1>Termos de Compra/Doação</h1>
        <ul class="termos-lista">
            <li><strong>1.</strong> Cash/Moedas VIP são uma bonificação por uma doação feita ao servidor, não um produto.</li>
            <li><strong>2.</strong> Tudo que pode ser adquirido com o Cash/Moedas VIP dentro do servidor, poderá receber aumento de preços, diminuição de benefícios ou até mesmo remoção.</li>
            <li><strong>3.</strong> Qualquer reembolso sem aviso prévio para a remoção dos benefícios de doação acarretará em banimento permanente em todas as contas registradas do jogador e banimento em outros jogadores participantes do ato. Vale ressaltar que todos os jogadores têm direito de reembolso, mas deve ser feito de forma correta.</li>
            <li><strong>4.</strong> Qualquer jogador que tentar editar comprovante de pagamentos ou fraudar será banido e terá que se explicar para a justiça.<br>
                <span style="font-size:0.95em; color:#ffb347;">(Art. 298 - Falsificar, no todo ou em parte, documento particular ou alterar documento particular verdadeiro: Pena - reclusão, de um (1) a cinco (5) anos, e multa.)</span><br>
                <span style="font-size:0.95em; color:#ffb347;">(Art. 171 - Obter, para si ou para outrem, vantagem ilícita, em prejuízo alheio, induzindo ou mantendo alguém em erro, mediante artifício, ardil, ou qualquer outro meio fraudulento: Pena - reclusão, de um a cinco anos, e multa, de quinhentos mil réis a dez contos de réis.)</span>
            </li>
            <li><strong>5.</strong> Todos jogadores são tratados da mesma forma, independente da doação/contribuição feita ao servidor.</li>
            <li><strong>6.</strong> Toda doação feita ao servidor será utilizada para renovação dos serviços, sendo eles: hospedagem, domínios e afins.</li>
            <li><strong>7.</strong> A bonificação de moedas vip (KM) é equivalente a quanto o jogador doou para o servidor, a bonificação padrão são 1.000 Moedas VIP (1KM) por cada R$1,00 doado.</li>
            <li><strong>8.</strong> Leia atentamente a descrição de nossos itens e valores, não nos responsabilizamos por compras erradas e indesejadas.</li>
        </ul>
    </div>
</body>
</html> 