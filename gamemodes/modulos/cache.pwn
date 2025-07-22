#include <YSI_Coding\y_hooks>
#include <a_mysql>

// Definições necessárias
#if !defined MySQL_HOST
    #define MySQL_HOST "localhost"
#endif
#if !defined MySQL_USER
    #define MySQL_USER "root"
#endif
#if !defined MySQL_PASS
    #define MySQL_PASS ""
#endif
#if !defined MySQL_DB
    #define MySQL_DB "database"
#endif

// Variáveis globais
new MySQL:g_Connection;

// Sistema de Cache
enum E_CACHE_DATA {
    cache_id,
    cache_type[32],
    cache_data[1024],
    cache_timestamp
}
new g_PlayerCache[MAX_PLAYERS][E_CACHE_DATA];

// Funções de Cache
stock SavePlayerToCache(playerid) {
    new query[512], player_id;
    player_id = GetPVarInt(playerid, "ID"); // Usando PVar para ID do jogador
    
    mysql_format(g_Connection, query, sizeof(query), "INSERT INTO cache_player_data (player_id, data, expires_at) VALUES (%d, '%s', NOW() + INTERVAL 1 HOUR) ON DUPLICATE KEY UPDATE data = VALUES(data), expires_at = VALUES(expires_at)", 
        player_id,
        GetPlayerCacheData(playerid)
    );
    mysql_tquery(g_Connection, query);
    return 1;
}

stock LoadPlayerFromCache(playerid) {
    new query[256], player_id;
    player_id = GetPVarInt(playerid, "ID");
    
    mysql_format(g_Connection, query, sizeof(query), "SELECT data FROM cache_player_data WHERE player_id = %d AND expires_at > NOW() LIMIT 1", player_id);
    mysql_tquery(g_Connection, query, "OnPlayerCacheLoad", "d", playerid);
    return 1;
}

forward OnPlayerCacheLoad(playerid);
public OnPlayerCacheLoad(playerid) {
    new rows;
    cache_get_row_count(rows);
    
    if(rows) {
        new data[1024];
        cache_get_value_name(0, "data", data, sizeof(data));
        SetPlayerCacheData(playerid, data);
        return 1;
    }
    return 0;
}

// Hooks para automatizar o cache
hook OnPlayerConnect(playerid) {
    LoadPlayerFromCache(playerid);
    return 1;
}

hook OnPlayerDisconnect(playerid, reason) {
    SavePlayerToCache(playerid);
    return 1;
}

// Funções auxiliares
stock GetPlayerCacheData(playerid) {
    new data[1024];
    new Float:health, Float:armour;
    
    GetPlayerHealth(playerid, health);
    GetPlayerArmour(playerid, armour);
    
    format(data, sizeof(data), "{\"money\":%d,\"score\":%d,\"health\":%.1f,\"armour\":%.1f}",
        GetPlayerMoney(playerid),
        GetPlayerScore(playerid),
        health,
        armour
    );
    return data;
}

stock SetPlayerCacheData(playerid, const data[]) {
    new money, score;
    new Float:health, Float:armour;
    
    // Parse simples dos dados (pode ser melhorado com uma lib JSON)
    sscanf(data, "p<{>p<\"money\":>dp<,\"score\":>dp<,\"health\":>fp<,\"armour\":>fp<}>",
        money, score, health, armour
    );
    
    GivePlayerMoney(playerid, money);
    SetPlayerScore(playerid, score);
    SetPlayerHealth(playerid, health);
    SetPlayerArmour(playerid, armour);
    return 1;
}

// Sistema de Métricas
stock LogPerformanceMetric(const metric_name[], Float:value) {
    new query[256];
    mysql_format(g_Connection, query, sizeof(query), "INSERT INTO performance_metrics (metric_name, metric_value) VALUES ('%e', %.2f)", metric_name, value);
    mysql_tquery(g_Connection, query);
    return 1;
} 