<?php
require_once __DIR__ . '/../config.php';

try {
    $pdo = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=latin1", DB_USER, DB_PASS);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->exec("SET NAMES 'latin1'");
    $pdo->exec("SET CHARACTER SET latin1");
    $pdo->exec("SET character_set_connection=latin1");
    $pdo->exec("SET character_set_client=latin1");
    $pdo->exec("SET character_set_results=latin1");
} catch(PDOException $e) {
    die("Erro na conexão: " . $e->getMessage());
}

function getPlayerData($user_id) {
    global $pdo;
    
    $stmt = $pdo->prepare("SELECT * FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    return $stmt->fetch(PDO::FETCH_ASSOC);
}

function getPlayerFinances($user_id) {
    global $pdo;
    
    $stmt = $pdo->prepare("SELECT Dinheiro, Moedas FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    return ($result['Dinheiro'] ?? 0) + ($result['Moedas'] ?? 0);
}

function getPlayerProperties($user_id) {
    global $pdo;
    
    try {
        $tables = ['houses', 'businesses', 'vehicles'];
        $total = 0;
        
        foreach ($tables as $table) {
            try {
                $stmt = $pdo->prepare("SELECT COUNT(*) as count FROM $table WHERE owner = ?");
                $stmt->execute([$user_id]);
                $result = $stmt->fetch(PDO::FETCH_ASSOC);
                $total += $result['count'] ?? 0;
            } catch (PDOException $e) {
                continue;
            }
        }
        
        return $total;
    } catch (Exception $e) {
        return 0;
    }
}

function getPlayerStats($user_id) {
    global $pdo;
    
    $stmt = $pdo->prepare("SELECT Level, HorasJogadas, Kills, Deaths FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    return [
        'level' => $result['Level'] ?? 0,
        'hours' => $result['HorasJogadas'] ?? 0,
        'kills' => $result['Kills'] ?? 0,
        'deaths' => $result['Deaths'] ?? 0
    ];
}

function getPlayerItems($user_id) {
    global $pdo;
    
    $stmt = $pdo->prepare("SELECT Inventario FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    return $result['Inventario'] ?? 0;
}

function getPlayerSkin($user_id) {
    global $pdo;
    
    $stmt = $pdo->prepare("SELECT Skin FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    
    return $result['Skin'] ?? 1;
}

function getSkinUrl($skin_id) {
    return SKIN_URL . '/' . $skin_id . '.png';
}

function getPlayerCompleteData($user_id) {
    global $pdo;
    
    $stmt = $pdo->prepare("SELECT * FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $player = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if (!$player) {
        return null;
    }
    
    $vehicles_count = 0;
    try {
        $stmt = $pdo->prepare("SELECT COUNT(*) as count FROM vehicles WHERE owner = ?");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $vehicles_count = $result['count'] ?? 0;
    } catch (PDOException $e) {
    }
    
    $factions_count = 0;
    try {
        $stmt = $pdo->prepare("SELECT COUNT(*) as count FROM factions WHERE member_id = ?");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $factions_count = $result['count'] ?? 0;
    } catch (PDOException $e) {
    }
    
    $houses_count = 0;
    try {
        $stmt = $pdo->prepare("SELECT COUNT(*) as count FROM casas WHERE casa_dono = (SELECT Nick FROM players WHERE ID = ?) AND casa_comprado = 1");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $houses_count = $result['count'] ?? 0;
    } catch (PDOException $e) {
    }
    
    $businesses_count = 0;
    try {
        $stmt = $pdo->prepare("SELECT COUNT(*) as count FROM businesses WHERE owner = ?");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $businesses_count = $result['count'] ?? 0;
    } catch (PDOException $e) {
    }
    
    return [
        'player' => $player,
        'vehicles_count' => $vehicles_count,
        'factions_count' => $factions_count,
        'houses_count' => $houses_count,
        'businesses_count' => $businesses_count,
        'total_properties' => $houses_count + $businesses_count
    ];
}

function getServerStats() {
    global $pdo;
    
    $stats = [];
    
    try {
        $stmt = $pdo->prepare("SELECT COUNT(*) as total FROM players");
        $stmt->execute();
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $stats['total_players'] = $result['total'] ?? 0;
        
        $stmt = $pdo->prepare("SELECT COUNT(*) as online FROM players WHERE UltimoLogin > DATE_SUB(NOW(), INTERVAL 5 MINUTE)");
        $stmt->execute();
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $stats['online_players'] = $result['online'] ?? 0;
        
        $stmt = $pdo->prepare("SELECT COUNT(*) as total FROM vehicles");
        $stmt->execute();
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $stats['total_vehicles'] = $result['total'] ?? 0;
        
        $stmt = $pdo->prepare("SELECT COUNT(*) as total FROM casas WHERE casa_comprado = 1");
        $stmt->execute();
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        $stats['total_houses'] = $result['total'] ?? 0;
        
    } catch (PDOException $e) {
    }
    
    return $stats;
}

function getPlayerSpouse($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT CasadoCom FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    if (!empty($result['CasadoCom'])) {
        $stmt2 = $pdo->prepare("SELECT Nick FROM players WHERE ID = ?");
        $stmt2->execute([$result['CasadoCom']]);
        $spouse = $stmt2->fetch(PDO::FETCH_ASSOC);
        return $spouse['Nick'] ?? 'Ninguém';
    }
    return 'Ninguém';
}

function getPlayerVIP($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT VIP FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    return !empty($result['VIP']) && $result['VIP'] > 0;
}

function getPlayerSocio($user_id) {
    global $pdo;
    $stmt = $pdo->prepare("SELECT Socio FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    return !empty($result['Socio']) && $result['Socio'] > 0;
}

function getPlayerHouse($user_id) {
    global $pdo;
    try {
        $stmt = $pdo->prepare("SELECT casa_id, casa_descricao FROM casas WHERE casa_dono = (SELECT Nick FROM players WHERE ID = ?) AND casa_comprado = 1 LIMIT 1");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        if ($result) return 'ID ' . $result['casa_id'] . ' - ' . $result['casa_descricao'];
        return 'Nenhuma';
    } catch (PDOException $e) {
        return 'Nenhuma';
    }
}

function getPlayerBusiness($user_id) {
    global $pdo;
    try {
        $stmt = $pdo->prepare("SELECT id, nome FROM businesses WHERE owner = ? LIMIT 1");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        if ($result) return 'ID ' . $result['id'] . ' - ' . $result['nome'];
        return 'Nenhuma';
    } catch (PDOException $e) {
        return 'Nenhuma';
    }
}

function getPlayerFarm($user_id) {
    global $pdo;
    try {
        $stmt = $pdo->prepare("SELECT id, nome FROM farms WHERE owner = ? LIMIT 1");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        if ($result) return 'ID ' . $result['id'] . ' - ' . $result['nome'];
        return 'Nenhuma';
    } catch (PDOException $e) {
        return 'Nenhuma';
    }
}

function getPlayerOrganization($user_id) {
    global $pdo;
    try {
        $stmt = $pdo->prepare("SELECT f.nome FROM factions f JOIN players p ON p.FactionID = f.id WHERE p.ID = ?");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        return $result['nome'] ?? 'Nenhuma';
    } catch (PDOException $e) {
        return 'Nenhuma';
    }
}

function getPlayerItem($user_id, $item) {
    global $pdo;
    try {
        $stmt = $pdo->prepare("SELECT $item FROM players WHERE ID = ?");
        $stmt->execute([$user_id]);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        return !empty($result[$item]);
    } catch (PDOException $e) {
        // Coluna não existe, retornar false
        return false;
    }
}

?> 