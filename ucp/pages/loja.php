<?php
require_once '../includes/db.php';
require_once '../includes/auth.php';
require_once '../includes/sidebar.php';

$user_id = $_SESSION['user_id'];
$player_data = getPlayerData($user_id);

// Categorias de produtos
$categories = [
    'vip' => [
        'name' => 'VIP',
        'icon' => 'fas fa-crown',
        'color' => '#ffd700'
    ],
    'vehicles' => [
        'name' => 'Veículos',
        'icon' => 'fas fa-car',
        'color' => '#4CAF50'
    ],
    'weapons' => [
        'name' => 'Armas',
        'icon' => 'fas fa-gun',
        'color' => '#f44336'
    ],
    'items' => [
        'name' => 'Itens',
        'icon' => 'fas fa-box',
        'color' => '#2196F3'
    ]
];

// Produtos da loja (exemplo)
$products = [
    'vip' => [
        [
            'id' => 'vip_basic',
            'name' => 'VIP Básico',
            'description' => 'Acesso a recursos exclusivos por 30 dias',
            'price' => 29.90,
            'duration' => '30 dias',
            'features' => ['Chat VIP', 'Spawn VIP', 'Comandos exclusivos']
        ],
        [
            'id' => 'vip_premium',
            'name' => 'VIP Premium',
            'description' => 'Todos os benefícios VIP + recursos extras',
            'price' => 49.90,
            'duration' => '30 dias',
            'features' => ['Chat VIP', 'Spawn VIP', 'Comandos exclusivos', 'Veículos especiais', 'Suporte prioritário']
        ]
    ],
    'vehicles' => [
        [
            'id' => 'infernus',
            'name' => 'Infernus',
            'description' => 'Superesportivo de luxo',
            'price' => 1500000,
            'image' => 'infernus.jpg'
        ],
        [
            'id' => 'sultan',
            'name' => 'Sultan',
            'description' => 'Sedan esportivo',
            'price' => 500000,
            'image' => 'sultan.jpg'
        ]
    ]
];

$selected_category = $_GET['category'] ?? 'vip';
?>
<main class="dashboard-main">
  <div class="page-header">
    <h1><i class="fas fa-shopping-cart"></i> Loja</h1>
    <p>Compre itens, VIP e veículos para seu personagem</p>
  </div>
  
  <div class="shop-container">
    <!-- Categorias -->
    <div class="shop-categories">
      <?php foreach ($categories as $key => $category): ?>
        <a href="?category=<?= $key ?>" class="category-tab <?= $selected_category == $key ? 'active' : '' ?>">
          <i class="<?= $category['icon'] ?>" style="color: <?= $category['color'] ?>"></i>
          <span><?= $category['name'] ?></span>
        </a>
      <?php endforeach; ?>
    </div>
    
    <!-- Produtos -->
    <div class="products-grid">
      <?php if (isset($products[$selected_category])): ?>
        <?php foreach ($products[$selected_category] as $product): ?>
          <div class="product-card">
            <div class="product-header">
              <h3><?= htmlspecialchars($product['name']) ?></h3>
              <span class="product-price">R$ <?= number_format($product['price'], 2, ',', '.') ?></span>
            </div>
            <div class="product-description">
              <p><?= htmlspecialchars($product['description']) ?></p>
              <?php if (isset($product['duration'])): ?>
                <span class="product-duration"><?= $product['duration'] ?></span>
              <?php endif; ?>
            </div>
            <?php if (isset($product['features'])): ?>
              <div class="product-features">
                <h4>Benefícios:</h4>
                <ul>
                  <?php foreach ($product['features'] as $feature): ?>
                    <li><i class="fas fa-check"></i> <?= htmlspecialchars($feature) ?></li>
                  <?php endforeach; ?>
                </ul>
              </div>
            <?php endif; ?>
            <div class="product-actions">
              <button class="btn btn-primary btn-buy" data-product="<?= $product['id'] ?>">
                <i class="fas fa-shopping-cart"></i> Comprar
              </button>
            </div>
          </div>
        <?php endforeach; ?>
      <?php else: ?>
        <div class="empty-state">
          <i class="fas fa-shopping-cart"></i>
          <p>Nenhum produto disponível nesta categoria</p>
        </div>
      <?php endif; ?>
    </div>
  </div>
  
  <!-- Modal de confirmação -->
  <div id="purchaseModal" class="modal">
    <div class="modal-content">
      <div class="modal-header">
        <h3>Confirmar Compra</h3>
        <span class="close">&times;</span>
      </div>
      <div class="modal-body">
        <p>Tem certeza que deseja comprar este item?</p>
        <div id="purchaseDetails"></div>
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" onclick="closeModal()">Cancelar</button>
        <button class="btn btn-primary" onclick="confirmPurchase()">Confirmar</button>
      </div>
    </div>
  </div>
</main>

<script>
// Funcionalidade da loja
document.querySelectorAll('.btn-buy').forEach(button => {
  button.addEventListener('click', function() {
    const productId = this.dataset.product;
    showPurchaseModal(productId);
  });
});

function showPurchaseModal(productId) {
  document.getElementById('purchaseModal').style.display = 'block';
  document.getElementById('purchaseDetails').innerHTML = `
    <p><strong>Produto:</strong> ${productId}</p>
    <p><strong>Preço:</strong> R$ 29,90</p>
  `;
}

function closeModal() {
  document.getElementById('purchaseModal').style.display = 'none';
}

function confirmPurchase() {
  // Aqui você implementaria a lógica de compra
  showSuccess('Compra realizada com sucesso!');
  closeModal();
}

// Fechar modal ao clicar fora
window.onclick = function(event) {
  const modal = document.getElementById('purchaseModal');
  if (event.target == modal) {
    closeModal();
  }
}
</script> 