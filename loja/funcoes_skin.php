<?php
/**
 * Funções para gerenciar skins do SA-MP
 */

/**
 * Gera URL da skin do SA-MP
 * @param int $skin_id ID da skin (0-999)
 * @return string URL da skin
 */
function getSkinUrl($skin_id) {
    $skin_id = intval($skin_id);
    
    if ($skin_id < 0 || $skin_id > 999) {
        $skin_id = 1;
    }
    
    return "https://assets.open.mp/assets/images/skins/" . $skin_id . ".png";
}

/**
 * Gera URL da skin do SA-MP usando nome do jogador
 * @param string $username Nome do jogador
 * @return string URL da skin
 */
function getSkinUrlByUsername($username) {
    $username = trim($username);
    
    if (empty($username)) {
        return getSkinUrl(1);
    }
    
    return getSkinUrl(1);
}

/**
 * Gera URL da skin do SA-MP usando UUID do jogador
 * @param string $uuid UUID do jogador
 * @return string URL da skin
 */
function getSkinUrlByUUID($uuid) {
    $uuid = trim($uuid);
    
    if (empty($uuid)) {
        return getSkinUrl(1);
    }
    
    return getSkinUrl(1);
}

/**
 * Verifica se uma skin existe
 * @param int $skin_id ID da skin
 * @return bool True se existe, false caso contrário
 */
function skinExists($skin_id) {
    $skin_id = intval($skin_id);
    
    // Lista de skins válidas do SA-MP (0-999)
    if ($skin_id >= 0 && $skin_id <= 999) {
        return true;
    }
    
    return false;
}

/**
 * Obtém informações da skin do jogador do banco de dados
 * @param PDO $pdo Conexão com banco
 * @param string $username Nome do jogador
 * @return array Dados da skin ou null se não encontrado
 */
function getPlayerSkinData($pdo, $username) {
    try {
        $stmt = $pdo->prepare("SELECT ID, Nick, Skin, Serial FROM players WHERE Nick = ?");
        $stmt->execute([$username]);
        $player = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if ($player) {
            return [
                'id' => $player['ID'],
                'nick' => $player['Nick'],
                'skin' => $player['Skin'],
                'serial' => $player['Serial'],
                'skin_url' => getSkinUrl($player['Skin']),
                'skin_url_username' => getSkinUrlByUsername($player['Nick'])
            ];
        }
        
        return null;
    } catch (Exception $e) {
        error_log("Erro ao buscar dados da skin: " . $e->getMessage());
        return null;
    }
}

/**
 * Gera HTML da imagem da skin com fallback
 * @param int $skin_id ID da skin
 * @param string $alt Texto alternativo
 * @param array $attributes Atributos HTML adicionais
 * @return string HTML da imagem
 */
function renderSkinImage($skin_id, $alt = "Skin do Jogador", $attributes = []) {
    $skin_url = getSkinUrl($skin_id);
    $fallback_url = getSkinUrl(1); // Skin padrão CJ
    
    // Garantir proporção e melhor visual
    $default_style = 'object-fit: cover; background: #222; display: block; margin: 0 auto; border-radius: 50%; box-shadow: 0 2px 8px rgba(0,0,0,0.3);';
    if (isset($attributes['style'])) {
        $attributes['style'] = $default_style . $attributes['style'];
    } else {
        $attributes['style'] = $default_style;
    }
    
    $attr_string = '';
    foreach ($attributes as $key => $value) {
        $attr_string .= ' ' . $key . '="' . htmlspecialchars($value) . '"';
    }
    
    return '<img src="' . $skin_url . '" alt="' . htmlspecialchars($alt) . '" onerror="this.src=\'' . $fallback_url . '\'"' . $attr_string . '>';
}

/**
 * Gera HTML da imagem da skin por username
 * @param string $username Nome do jogador
 * @param string $alt Texto alternativo
 * @param array $attributes Atributos HTML adicionais
 * @return string HTML da imagem
 */
function renderSkinImageByUsername($username, $alt = "Skin do Jogador", $attributes = []) {
    $skin_url = getSkinUrlByUsername($username);
    $fallback_url = getSkinUrl(1); // Skin padrão CJ
    
    $attr_string = '';
    foreach ($attributes as $key => $value) {
        $attr_string .= ' ' . $key . '="' . htmlspecialchars($value) . '"';
    }
    
    return '<img src="' . $skin_url . '" alt="' . htmlspecialchars($alt) . '" onerror="this.src=\'' . $fallback_url . '\'"' . $attr_string . '>';
}
?> 