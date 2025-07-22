#include <YSI_Coding\y_hooks>
#include <YSI_Extra\y_timers>

// Sistema de Monitoramento de Performance
new 
    Float:g_ServerTickRate,
    Float:g_ServerLoadAverage;

forward OnPerformanceMonitor();
public OnPerformanceMonitor() {
    // Monitora uso de memória e performance
    new Float:memoryUsage = GetServerMemoryUsage();
    new Float:cpuUsage = GetServerCPUUsage();
    new playerCount = Iter_Count(Player);
    
    // Atualiza métricas
    LogPerformanceMetric("memory_usage", memoryUsage);
    LogPerformanceMetric("cpu_usage", cpuUsage);
    LogPerformanceMetric("player_count", float(playerCount));
    LogPerformanceMetric("tick_rate", g_ServerTickRate);
    LogPerformanceMetric("load_average", g_ServerLoadAverage);
    
    return 1;
}

hook OnGameModeInit() {
    // Inicia monitoramento a cada 5 minutos
    SetTimer("OnPerformanceMonitor", 300000, true);
    return 1;
}

// Funções auxiliares de performance
stock Float:GetServerMemoryUsage() {
    // Implementação básica - retorna um valor simulado
    return 50.0; // 50% de uso de memória como exemplo
}

stock Float:GetServerCPUUsage() {
    // Implementação básica - retorna um valor simulado
    return 30.0; // 30% de uso de CPU como exemplo
}

// Comandos administrativos para monitoramento
CMD:performance(playerid, params[]) {
    if(!IsPlayerAdmin(playerid)) return 0;
    
    new Float:memUsage = GetServerMemoryUsage();
    new Float:cpuUsage = GetServerCPUUsage();
    new playerCount = Iter_Count(Player);
    
    SendClientMessage(playerid, -1, "=== Performance do Servidor ===");
    SendClientMessage(playerid, -1, sprintf("Memória: %.2f MB", memUsage));
    SendClientMessage(playerid, -1, sprintf("CPU: %.2f%%", cpuUsage));
    SendClientMessage(playerid, -1, sprintf("Jogadores: %d", playerCount));
    SendClientMessage(playerid, -1, sprintf("Tick Rate: %.2f", g_ServerTickRate));
    SendClientMessage(playerid, -1, sprintf("Load Average: %.2f", g_ServerLoadAverage));
    
    return 1;
}

// Sistema de alerta automático
stock CheckPerformanceAlerts() {
    new Float:memUsage = GetServerMemoryUsage();
    new Float:cpuUsage = GetServerCPUUsage();
    
    if(memUsage > 80.0 || cpuUsage > 80.0) {
        // Alerta administradores
        foreach(new i : Player) {
            if(IsPlayerAdmin(i)) {
                SendClientMessage(i, 0xFF0000FF, "ALERTA: Alto uso de recursos do servidor!");
                SendClientMessage(i, 0xFF0000FF, sprintf("Memória: %.2f%% | CPU: %.2f%%", memUsage, cpuUsage));
            }
        }
    }
    return 1;
} 