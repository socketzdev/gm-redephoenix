<?php
header('Content-Type: text/html; charset=windows-1252');
require_once '../includes/db.php';
session_start();
if (!isset($_SESSION['user'])) {
    header('Location: login.php');
    exit;
}
$nick = $_SESSION['user'];
$sql = "SELECT * FROM players WHERE Nick='$nick' LIMIT 1";
$res = $conn->query($sql);
$user = $res->fetch_assoc();
?><!DOCTYPE html>
<html lang="pt-br">
<head>
  <meta charset="windows-1252">
  <title>Personagem - Rede Phoenix RPG</title>
  <link rel="stylesheet" href="../assets/css/bootstrap.min.css">
  <link rel="stylesheet" href="../assets/css/theme.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
  <?php include 'sidebar.php'; ?>
  <div class="main-content p-4">
    <h2 class="mb-4" style="color:var(--phoenix-primary);"><i class="fas fa-id-card"></i> Personagem</h2>
    <div class="row">
      <div class="col-md-4">
        <div class="card p-3 mb-3">
          <h5 class="card-title" style="color:var(--phoenix-primary);"><i class="fas fa-heartbeat"></i> Saúde</h5>
          <p class="card-text"><?= htmlspecialchars($user['Saude'] ?? '-') ?></p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card p-3 mb-3">
          <h5 class="card-title" style="color:var(--phoenix-primary);"><i class="fas fa-clock"></i> Tempo de Jogo</h5>
          <p class="card-text"><?= htmlspecialchars($user['TempoJogo'] ?? '-') ?></p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card p-3 mb-3">
          <h5 class="card-title" style="color:var(--phoenix-primary);"><i class="fas fa-money-bill-wave"></i> Dinheiro</h5>
          <p class="card-text"><?= htmlspecialchars($user['Dinheiro'] ?? '-') ?></p>
        </div>
      </div>
    </div>
    <div class="row">
      <div class="col-md-4">
        <div class="card p-3 mb-3">
          <h5 class="card-title" style="color:var(--phoenix-primary);"><i class="fas fa-certificate"></i> Licenças</h5>
          <p class="card-text"><?= htmlspecialchars($user['Licencas'] ?? '-') ?></p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card p-3 mb-3">
          <h5 class="card-title" style="color:var(--phoenix-primary);"><i class="fas fa-smoking"></i> Vícios</h5>
          <p class="card-text"><?= htmlspecialchars($user['Vicios'] ?? '-') ?></p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card p-3 mb-3">
          <h5 class="card-title" style="color:var(--phoenix-primary);"><i class="fas fa-info-circle"></i> Status</h5>
          <p class="card-text"><?= htmlspecialchars($user['Status'] ?? '-') ?></p>
        </div>
      </div>
    </div>
  </div>
</body>
</html> 