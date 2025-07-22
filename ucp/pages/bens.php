<?php
require_once '../includes/db.php';
require_once '../includes/auth.php';
require_once '../includes/sidebar.php';

$user_id = $_SESSION['user_id'];

// Buscar propriedades do jogador
function getPlayerHouses($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT * FROM houses WHERE owner = ? ORDER BY value DESC");
    $stmt->execute([$user_id]);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

function getPlayerBusinesses($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT * FROM businesses WHERE owner = ? ORDER BY value DESC");
    $stmt->execute([$user_id]);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

function getPlayerVehicles($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT * FROM vehicles WHERE owner = ? ORDER BY value DESC");
    $stmt->execute([$user_id]);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

$houses = getPlayerHouses($user_id);
$businesses = getPlayerBusinesses($user_id);
$vehicles = getPlayerVehicles($user_id);
?>
<main class="dashboard-main">
  <div class="page-header">
    <h1><i class="fas fa-home"></i> Meus Bens</h1>
    <p>Gerencie suas propriedades, empresas e veículos</p>
  </div>
  
  <div class="assets-container">
    <!-- Casas -->
    <div class="asset-section">
      <div class="section-header">
        <h3><i class="fas fa-home"></i> Casas (<?= count($houses) ?>)</h3>
        <span class="section-value">R$ <?= number_format(array_sum(array_column($houses, 'value')), 2, ',', '.') ?></span>
      </div>
      <div class="assets-grid">
        <?php if (empty($houses)): ?>
          <div class="empty-state">
            <i class="fas fa-home"></i>
            <p>Você ainda não possui casas</p>
          </div>
        <?php else: ?>
          <?php foreach ($houses as $house): ?>
            <div class="asset-card">
              <div class="asset-icon">
                <i class="fas fa-home"></i>
              </div>
              <div class="asset-info">
                <h4><?= htmlspecialchars($house['name'] ?? 'Casa') ?></h4>
                <p><?= htmlspecialchars($house['address'] ?? 'Endereço não informado') ?></p>
                <span class="asset-value">R$ <?= number_format($house['value'] ?? 0, 2, ',', '.') ?></span>
              </div>
            </div>
          <?php endforeach; ?>
        <?php endif; ?>
      </div>
    </div>
    
    <!-- Empresas -->
    <div class="asset-section">
      <div class="section-header">
        <h3><i class="fas fa-building"></i> Empresas (<?= count($businesses) ?>)</h3>
        <span class="section-value">R$ <?= number_format(array_sum(array_column($businesses, 'value')), 2, ',', '.') ?></span>
      </div>
      <div class="assets-grid">
        <?php if (empty($businesses)): ?>
          <div class="empty-state">
            <i class="fas fa-building"></i>
            <p>Você ainda não possui empresas</p>
          </div>
        <?php else: ?>
          <?php foreach ($businesses as $business): ?>
            <div class="asset-card">
              <div class="asset-icon">
                <i class="fas fa-building"></i>
              </div>
              <div class="asset-info">
                <h4><?= htmlspecialchars($business['name'] ?? 'Empresa') ?></h4>
                <p><?= htmlspecialchars($business['address'] ?? 'Endereço não informado') ?></p>
                <span class="asset-value">R$ <?= number_format($business['value'] ?? 0, 2, ',', '.') ?></span>
              </div>
            </div>
          <?php endforeach; ?>
        <?php endif; ?>
      </div>
    </div>
    
    <!-- Veículos -->
    <div class="asset-section">
      <div class="section-header">
        <h3><i class="fas fa-car"></i> Veículos (<?= count($vehicles) ?>)</h3>
        <span class="section-value">R$ <?= number_format(array_sum(array_column($vehicles, 'value')), 2, ',', '.') ?></span>
      </div>
      <div class="assets-grid">
        <?php if (empty($vehicles)): ?>
          <div class="empty-state">
            <i class="fas fa-car"></i>
            <p>Você ainda não possui veículos</p>
          </div>
        <?php else: ?>
          <?php foreach ($vehicles as $vehicle): ?>
            <div class="asset-card">
              <div class="asset-icon">
                <i class="fas fa-car"></i>
              </div>
              <div class="asset-info">
                <h4><?= htmlspecialchars($vehicle['model'] ?? 'Veículo') ?></h4>
                <p>Placa: <?= htmlspecialchars($vehicle['plate'] ?? 'N/A') ?></p>
                <span class="asset-value">R$ <?= number_format($vehicle['value'] ?? 0, 2, ',', '.') ?></span>
              </div>
            </div>
          <?php endforeach; ?>
        <?php endif; ?>
      </div>
    </div>
  </div>
</main> 