#if defined _optimization_included
    #endinput
#endif
#define _optimization_included

// Includes necessários
#include <YSI_Coding\y_hooks>
#include <a_mysql>
#include <YSI_Data\y_iterate>
#include <YSI_Extra\y_timers>

// Includes dos módulos
#include "modulos/cache"
#include "modulos/performance"

// Inicialização do sistema de otimização
hook OnGameModeInit() {
    print("\n[Optimization] Iniciando sistema de otimização...");
    
    // Executa otimizações iniciais do banco
    mysql_tquery(g_Connection, "OPTIMIZE TABLE players, itens, chatlog, transactions, casas, empresas");
    
    // Inicia sistema de monitoramento
    SetTimer("OnPerformanceMonitor", 300000, true);
    
    print("[Optimization] Sistema de otimização iniciado com sucesso!\n");
    return 1;
}

// Cleanup ao desligar
hook OnGameModeExit() {
    print("\n[Optimization] Finalizando sistema de otimização...");
    
    // Salva cache final
    foreach(new i : Player) {
        SavePlayerToCache(i);
    }
    
    print("[Optimization] Sistema de otimização finalizado com sucesso!\n");
    return 1;
} 