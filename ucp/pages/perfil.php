<?php
require_once '../includes/db.php';
require_once '../includes/auth.php';
require_once '../includes/sidebar.php';

$user_id = $_SESSION['user_id'];
$player_data = getPlayerData($user_id);
$stats = getPlayerStats($user_id);
$skin_id = getPlayerSkin($user_id);

// Processar formulário de edição
if ($_POST['action'] == 'update_profile') {
    // Aqui você implementaria a lógica de atualização
    $message = "Perfil atualizado com sucesso!";
}
?>
<main class="dashboard-main">
  <div class="page-header">
    <h1><i class="fas fa-user"></i> Meu Perfil</h1>
    <p>Gerencie suas informações pessoais e visualize suas estatísticas</p>
  </div>
  
  <div class="profile-container">
    <div class="profile-card">
      <div class="profile-header">
        <img src="<?= getSkinUrl($skin_id) ?>" alt="Skin" class="profile-avatar">
        <div class="profile-info">
          <h2><?= htmlspecialchars($player_data['username'] ?? 'Jogador') ?></h2>
          <span class="player-id">ID: <?= $user_id ?></span>
          <span class="player-level">Nível <?= $stats['level'] ?></span>
        </div>
      </div>
      
      <div class="profile-stats">
        <div class="stat-item">
          <i class="fas fa-clock"></i>
          <div>
            <span class="stat-value"><?= number_format($stats['hours']) ?></span>
            <span class="stat-label">Horas Jogadas</span>
          </div>
        </div>
        <div class="stat-item">
          <i class="fas fa-crosshairs"></i>
          <div>
            <span class="stat-value"><?= $stats['kills'] ?></span>
            <span class="stat-label">Kills</span>
          </div>
        </div>
        <div class="stat-item">
          <i class="fas fa-skull"></i>
          <div>
            <span class="stat-value"><?= $stats['deaths'] ?></span>
            <span class="stat-label">Deaths</span>
          </div>
        </div>
        <div class="stat-item">
          <i class="fas fa-percentage"></i>
          <div>
            <span class="stat-value"><?= $stats['deaths'] > 0 ? round(($stats['kills'] / $stats['deaths']) * 100, 1) : 0 ?>%</span>
            <span class="stat-label">K/D Ratio</span>
          </div>
        </div>
      </div>
    </div>
    
    <div class="profile-form">
      <h3><i class="fas fa-edit"></i> Editar Perfil</h3>
      <form method="POST" class="form-modern">
        <div class="form-group">
          <label>Nome de Usuário</label>
          <input type="text" name="username" value="<?= htmlspecialchars($player_data['username'] ?? '') ?>" class="form-control">
        </div>
        <div class="form-group">
          <label>Email</label>
          <input type="email" name="email" value="<?= htmlspecialchars($player_data['email'] ?? '') ?>" class="form-control">
        </div>
        <div class="form-group">
          <label>Nova Senha (deixe em branco para manter)</label>
          <input type="password" name="new_password" class="form-control">
        </div>
        <div class="form-group">
          <label>Confirmar Nova Senha</label>
          <input type="password" name="confirm_password" class="form-control">
        </div>
        <button type="submit" name="action" value="update_profile" class="btn btn-primary">
          <i class="fas fa-save"></i> Salvar Alterações
        </button>
      </form>
    </div>
  </div>
</main> 