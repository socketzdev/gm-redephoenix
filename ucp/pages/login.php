<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

header('Content-Type: text/html; charset=Windows-1252');
require_once '../includes/db.php';
require_once '../config.php';
session_start();

if (isset($_SESSION['user_id'])) {
    header('Location: ' . APP_URL . '/pages/dashboard.php');
    exit;
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="Windows-1252">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Entrar - UCP Rede Phoenix</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="../assets/css/alerts.css" rel="stylesheet">
    <style>
        :root {
            --main-bg: #181314;
            --panel-bg: #231616;
            --accent: #df5454;
            --accent-dark: #b32d2d;
            --input-bg: #2d1c1c;
            --input-border: #3a2323;
            --input-focus: #df5454;
            --btn-bg: #df5454;
            --btn-hover: #b32d2d;
            --white: #fff;
            --gray: #bdbdbd;
        }
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background: var(--main-bg);
            font-family: 'Inter', Arial, sans-serif;
        }
        .login-root {
            display: flex;
            min-height: 100vh;
            width: 100vw;
        }
        .login-left {
            background: var(--panel-bg);
            width: 100%;
            max-width: 480px;
            min-width: 340px;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            justify-content: center;
            padding: 48px 0 32px 56px;
            z-index: 2;
        }
        .login-logo {
            width: 110px;
            margin-bottom: 32px;
            display: block;
        }
        .login-title {
            color: var(--white);
            font-size: 2.1rem;
            font-weight: 700;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .login-title .fa-arrow-rotate-right {
            color: var(--accent);
            font-size: 1.3em;
            animation: spin 1.2s linear infinite;
        }
        @keyframes spin {
            100% { transform: rotate(360deg); }
        }
        .login-form {
            width: 100%;
            max-width: 340px;
            display: flex;
            flex-direction: column;
            gap: 18px;
            margin-top: 24px;
        }
        .form-label {
            color: var(--white);
            font-size: 1.01em;
            font-weight: 500;
            margin-bottom: 6px;
            margin-left: 2px;
        }
        .input-group {
            position: relative;
            display: flex;
            align-items: center;
        }
        .input-group input {
            width: 100%;
            background: var(--input-bg);
            border: 2px solid var(--input-border);
            color: var(--white);
            font-size: 1.13em;
            border-radius: 10px;
            padding: 18px 48px 18px 44px;
            font-family: 'Inter', Arial, sans-serif;
            font-weight: 500;
            transition: border-color 0.2s, background 0.2s;
            outline: none;
        }
        .input-group input:focus {
            border-color: var(--input-focus);
            background: #2a1313;
        }
        .input-group .input-icon {
            position: absolute;
            left: 16px;
            color: var(--gray);
            font-size: 1.18em;
        }
        .input-group .input-action {
            position: absolute;
            right: 12px;
            color: var(--gray);
            background: none;
            border: none;
            font-size: 1.18em;
            cursor: pointer;
            outline: none;
            z-index: 2;
            padding: 0 6px;
        }
        .input-group .input-action:hover {
            color: var(--accent);
        }
        .btn-login {
            width: 100%;
            background: var(--btn-bg);
            color: var(--white);
            border: none;
            border-radius: 10px;
            font-size: 1.18em;
            font-family: 'Inter', Arial, sans-serif;
            font-weight: 600;
            box-shadow: 0 2px 12px #df545466;
            transition: background 0.2s, box-shadow 0.2s;
            margin-top: 10px;
            margin-bottom: 8px;
            padding: 15px 0;
            letter-spacing: 0.01em;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .btn-login:hover {
            background: var(--btn-hover);
        }
        .login-link {
            color: var(--white);
            opacity: 0.8;
            font-size: 1.01em;
            text-align: left;
            margin-top: 8px;
            text-decoration: underline;
            cursor: pointer;
            transition: color 0.2s;
            margin-left: 2px;
        }
        .login-link:hover {
            color: var(--accent);
        }
        .login-footer {
            margin-top: 32px;
            color: #bdbdbd;
            font-size: 0.93em;
            text-align: left;
            line-height: 1.35;
            max-width: 340px;
            margin-left: 0;
            margin-right: auto;
            word-break: break-word;
        }
        .login-footer a {
            color: var(--accent);
            text-decoration: underline;
            font-weight: 500;
        }
        .login-footer a:hover {
            color: var(--btn-hover);
        }
        .alert-error {
            background: #df5454;
            color: #fff;
            border-radius: 8px;
            padding: 12px 18px;
            margin-bottom: 18px;
            font-size: 1.05em;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 2px 12px #df545488;
        }
        .login-right {
            flex: 1;
            background: linear-gradient(120deg, #df5454 0%, #b32d2d 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        .login-bg-img {
            position: absolute;
            right: 0;
            bottom: 0;
            top: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: 1;
            opacity: 0.7;
            filter: grayscale(0.2) brightness(0.7) sepia(0.2) hue-rotate(-20deg) saturate(1.2);
        }
        .login-character {
            position: relative;
            z-index: 2;
            max-height: 80vh;
            max-width: 480px;
            width: 100%;
            object-fit: contain;
            filter: drop-shadow(0 8px 32px #000a);
        }
        @media (max-width: 1100px) {
            .login-right .login-character {
                max-width: 340px;
            }
        }
        @media (max-width: 900px) {
            .login-root {
                flex-direction: column;
            }
            .login-right {
                min-height: 320px;
                max-height: 340px;
                justify-content: flex-end;
            }
            .login-right .login-character {
                max-width: 220px;
                margin-right: 24px;
            }
        }
        @media (max-width: 700px) {
            .login-root {
                flex-direction: column;
            }
            .login-left {
                max-width: 100vw;
                min-width: unset;
                padding: 32px 8px 18px 8px;
                align-items: flex-start;
            }
            .login-right {
                display: none;
            }
        }
    </style>
</head>
<body>
    <div class="login-root">
        <div class="login-left">
            <img src="<?= LOGO_URL ?>" alt="Logo" class="login-logo">
            <div class="login-title"><span>Entrar</span> <i class="fa-solid fa-arrow-rotate-right"></i></div>

            <form method="POST" action="../includes/auth.php" class="login-form" autocomplete="off" onsubmit="return handleLogin(event)">
                <div class="form-group">
                    <label class="form-label">Username</label>
                    <div class="input-group">
                        <i class="fas fa-user input-icon"></i>
                        <input type="text" name="username" placeholder="Digite seu username" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Senha</label>
                    <div class="input-group">
                        <i class="fas fa-lock input-icon"></i>
                        <input type="password" name="password" placeholder="Digite sua senha" required>
                        <button type="button" class="input-action" onclick="togglePassword(this)">
                            <i class="fas fa-eye"></i>
                        </button>
                    </div>
                </div>

                <button type="submit" class="btn-login">Entrar</button>
            </form>

            <div class="login-link">Esqueci minha senha</div>
            <div class="login-footer">
                Ao entrar você concorda com nossos <a href="#">Termos de Uso</a> e <a href="#">Política de Privacidade</a>.
            </div>
        </div>
        <div class="login-right">
            <img src="https://cdn.open.mp/assets/img/gtav-bg-purple.jpg" alt="Fundo" class="login-bg-img">
            <img src="https://cdn.open.mp/assets/img/gtav-character.png" alt="Personagem" class="login-character">
        </div>
    </div>

    <script src="../assets/js/alerts.js"></script>
    <script>
    function togglePassword(button) {
        const input = button.parentElement.querySelector('input');
        const icon = button.querySelector('i');
        
        if (input.type === 'password') {
            input.type = 'text';
            icon.className = 'fas fa-eye-slash';
        } else {
            input.type = 'password';
            icon.className = 'fas fa-eye';
        }
    }

    function handleLogin(event) {
        event.preventDefault();
        
        const form = event.target;
        const username = form.username.value.trim();
        const password = form.password.value.trim();
        
        if (!username || !password) {
            phoenixAlert.warning('Atenção', 'Preencha todos os campos!');
            return false;
        }

        // Desabilitar botão e mostrar loading
        const button = form.querySelector('.btn-login');
        const originalText = button.innerHTML;
        button.disabled = true;
        button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Entrando...';

        // Enviar formulário via fetch
        fetch(form.action, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            body: new URLSearchParams(new FormData(form))
        })
        .then(response => response.json())
        .then(data => {
            if (data.error) {
                phoenixAlert.error('Erro', data.error);
                button.disabled = false;
                button.innerHTML = originalText;
            } else {
                phoenixAlert.success('Sucesso', 'Login realizado com sucesso!');
                setTimeout(() => {
                    window.location.href = 'dashboard.php';
                }, 1000);
            }
        })
        .catch(error => {
            console.error('Erro:', error);
            phoenixAlert.error('Erro', 'Erro ao conectar com o servidor. Tente novamente.');
            button.disabled = false;
            button.innerHTML = originalText;
        });

        return false;
    }
    </script>
</body>
</html> 