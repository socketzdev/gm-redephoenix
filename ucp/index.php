<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="Windows-1252">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UCP - Rede Phoenix</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="<?= APP_URL ?>/assets/css/theme.css" rel="stylesheet">
</head>
<body>
    <?php
    header('Content-Type: text/html; charset=Windows-1252');
    require_once 'config.php';
    require_once 'includes/db.php';
    session_start();
    
    if (isset($_SESSION['user_id'])) {
        // Usuário logado - redirecionar para dashboard
        header('Location: ' . APP_URL . '/pages/dashboard.php');
        exit;
    } else {
        // Usuário não logado - mostrar login
        header('Location: ' . APP_URL . '/pages/login.php');
        exit;
    }
    ?>
    
    <!-- Scripts -->
    <script src="<?= APP_URL ?>/assets/js/sidebar.js"></script>
    <script src="<?= APP_URL ?>/assets/js/main.js"></script>
</body>
</html> 