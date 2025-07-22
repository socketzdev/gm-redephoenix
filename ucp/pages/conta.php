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
  <title>Conta - Rede Phoenix RPG</title>
  <link rel="stylesheet" href="../assets/css/bootstrap.min.css">
  <link rel="stylesheet" href="../assets/css/theme.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
  <?php include 'sidebar.php'; ?>
  <div class="main-content p-4">
    <h2 class="mb-4" style="color:var(--phoenix-primary);"><i class="fas fa-user-cog"></i> Minha Conta</h2>
    <div class="row">
      <div class="col-md-6">
        <div class="card p-4 mb-4">
          <h5 class="mb-3" style="color:var(--phoenix-primary);">Alterar Senha</h5>
          <form method="post" autocomplete="off">
            <div class="mb-3">
              <label>Senha Atual</label>
              <input type="password" name="senha_atual" class="form-control" required>
            </div>
            <div class="mb-3">
              <label>Nova Senha</label>
              <input type="password" name="nova_senha" class="form-control" required>
            </div>
            <button class="btn btn-phoenix">Salvar Nova Senha</button>
          </form>
        </div>
        <div class="card p-4 mb-4">
          <h5 class="mb-3" style="color:var(--phoenix-primary);">Alterar E-mail</h5>
          <form method="post" autocomplete="off">
            <div class="mb-3">
              <label>Novo E-mail</label>
              <input type="email" name="novo_email" class="form-control" required value="<?= htmlspecialchars($user['Email'] ?? '') ?>">
            </div>
            <button class="btn btn-phoenix">Salvar Novo E-mail</button>
          </form>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card p-4 mb-4">
          <h5 class="mb-3" style="color:var(--phoenix-primary);">Segurança 2FA</h5>
          <p>Ative a autenticação em duas etapas para proteger sua conta.</p>
          <button class="btn btn-outline-phoenix"><i class="fas fa-shield-alt"></i> Ativar 2FA</button>
        </div>
      </div>
    </div>
  </div>
</body>
</html> 