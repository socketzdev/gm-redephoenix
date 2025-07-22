<?php
require_once '../includes/db.php';
require_once '../includes/auth.php';
require_once '../includes/sidebar.php';

$user_id = $_SESSION['user_id'];

// Buscar tickets do jogador
function getPlayerTickets($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT * FROM tickets WHERE player_id = ? ORDER BY created_at DESC");
    $stmt->execute([$user_id]);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

$tickets = getPlayerTickets($user_id);

// Processar criação de novo ticket
if ($_POST['action'] == 'create_ticket') {
    $subject = $_POST['subject'] ?? '';
    $message = $_POST['message'] ?? '';
    $category = $_POST['category'] ?? 'geral';
    
    if (!empty($subject) && !empty($message)) {
        // Aqui você implementaria a inserção no banco
        $message_success = "Ticket criado com sucesso!";
    }
}
?>
<main class="dashboard-main">
  <div class="page-header">
    <h1><i class="fas fa-ticket-alt"></i> Tickets de Suporte</h1>
    <p>Entre em contato com nossa equipe de suporte</p>
  </div>
  
  <div class="tickets-container">
    <!-- Criar novo ticket -->
    <div class="ticket-form-section">
      <h3><i class="fas fa-plus"></i> Criar Novo Ticket</h3>
      <form method="POST" class="form-modern">
        <div class="form-row">
          <div class="form-group">
            <label>Categoria</label>
            <select name="category" class="form-control" required>
              <option value="geral">Geral</option>
              <option value="bug">Reportar Bug</option>
              <option value="vip">VIP</option>
              <option value="ban">Banimento</option>
              <option value="outro">Outro</option>
            </select>
          </div>
          <div class="form-group">
            <label>Assunto</label>
            <input type="text" name="subject" class="form-control" placeholder="Digite o assunto do ticket" required>
          </div>
        </div>
        <div class="form-group">
          <label>Mensagem</label>
          <textarea name="message" class="form-control" rows="5" placeholder="Descreva detalhadamente sua dúvida ou problema..." required></textarea>
        </div>
        <button type="submit" name="action" value="create_ticket" class="btn btn-primary">
          <i class="fas fa-paper-plane"></i> Enviar Ticket
        </button>
      </form>
    </div>
    
    <!-- Lista de tickets -->
    <div class="tickets-list-section">
      <h3><i class="fas fa-list"></i> Meus Tickets (<?= count($tickets) ?>)</h3>
      
      <?php if (empty($tickets)): ?>
        <div class="empty-state">
          <i class="fas fa-ticket-alt"></i>
          <p>Você ainda não possui tickets</p>
        </div>
      <?php else: ?>
        <div class="tickets-grid">
          <?php foreach ($tickets as $ticket): ?>
            <div class="ticket-card">
              <div class="ticket-header">
                <div class="ticket-info">
                  <h4><?= htmlspecialchars($ticket['subject'] ?? 'Sem assunto') ?></h4>
                  <span class="ticket-category"><?= ucfirst($ticket['category'] ?? 'geral') ?></span>
                </div>
                <div class="ticket-status">
                  <?php
                  $status = $ticket['status'] ?? 'open';
                  $status_class = $status == 'open' ? 'status-open' : ($status == 'closed' ? 'status-closed' : 'status-pending');
                  $status_text = $status == 'open' ? 'Aberto' : ($status == 'closed' ? 'Fechado' : 'Em Análise');
                  ?>
                  <span class="status-badge <?= $status_class ?>"><?= $status_text ?></span>
                </div>
              </div>
              <div class="ticket-content">
                <p><?= htmlspecialchars(substr($ticket['message'] ?? '', 0, 100)) ?>...</p>
              </div>
              <div class="ticket-footer">
                <span class="ticket-date">
                  <i class="fas fa-calendar"></i>
                  <?= date('d/m/Y H:i', strtotime($ticket['created_at'] ?? 'now')) ?>
                </span>
                <button class="btn btn-secondary btn-sm" onclick="viewTicket(<?= $ticket['id'] ?>)">
                  <i class="fas fa-eye"></i> Ver Detalhes
                </button>
              </div>
            </div>
          <?php endforeach; ?>
        </div>
      <?php endif; ?>
    </div>
  </div>
  
  <!-- Modal de detalhes do ticket -->
  <div id="ticketModal" class="modal">
    <div class="modal-content">
      <div class="modal-header">
        <h3>Detalhes do Ticket</h3>
        <span class="close">&times;</span>
      </div>
      <div class="modal-body" id="ticketDetails">
        <!-- Conteúdo do ticket será carregado aqui -->
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" onclick="closeTicketModal()">Fechar</button>
      </div>
    </div>
  </div>
</main>

<script>
function viewTicket(ticketId) {
  // Aqui você implementaria a busca dos detalhes do ticket
  document.getElementById('ticketModal').style.display = 'block';
  document.getElementById('ticketDetails').innerHTML = `
    <div class="ticket-detail">
      <h4>Ticket #${ticketId}</h4>
      <p><strong>Assunto:</strong> Problema com login</p>
      <p><strong>Mensagem:</strong> Não consigo fazer login no servidor...</p>
      <p><strong>Status:</strong> Em análise</p>
      <p><strong>Criado em:</strong> 15/01/2024 14:30</p>
    </div>
  `;
}

function closeTicketModal() {
  document.getElementById('ticketModal').style.display = 'none';
}

// Fechar modal ao clicar fora
window.onclick = function(event) {
  const modal = document.getElementById('ticketModal');
  if (event.target == modal) {
    closeTicketModal();
  }
}
</script> 