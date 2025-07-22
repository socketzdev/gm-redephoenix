
/*
    donation_patch.pwn
    ---------------------------------------------
    Pequeno módulo autônomo que substitui por completo
    a lógica dos comandos ]ativarmoedas, ]confirmar e
    ]negar. Ele garante:
      • Inserção assíncrona correta no MySQL      (tabela doacoes_discord) 
      • Criação do arquivo .ini em scriptfiles/Discord/Doacoes/
      • Movimentação para discord_doacoes_log quando confirmado
      • Remoção segura do .ini + canal ao confirmar/negar
      • Aviso automático no canal #lucros (ID 1377041636382740562)
    Requer:
      - discord-connector 3.x (maddinat0r)
      - MySQL plugin (BlueG 39+)
      - sscanf2
      - Diretório DONATION_FOLDER já existente

    Basta:
      1. Colocar este arquivo na mesma pasta do seu GM
      2. `#include "donation_patch.pwn"` logo após suas demais includes
      3. Certificar‑se de expor as variáveis g_SQL e bot (handles já
         existentes no PhoenixBot) com `extern`.
      4. Recompilar.
    --------------------------------------------- */

#include <a_samp>
#include <sscanf2>
#include <discord-connector>
#include <a_mysql>
#include "../gamemodes/modulos/phoenixbot.pwn"            	// BOT


#define DONATION_FOLDER "scriptfiles/Discord/Doacoes/"
#define CHANNEL_LUCROS 1377041636382740562

// estes handles já existem no seu GM. Basta declará‑los como extern:
extern MySQL:g_SQL;
extern DCC_Bot:bot;

// ╔╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╗
// ║                       HELPERS                        ║
// ╚╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝
stock Donation_WriteINI(donation_id, const nick[], Float:valor,
                        const forma[], const link[])
{
    new path[128], File:fh;
    format(path, sizeof path, DONATION_FOLDER "%d.ini", donation_id);
    fh = fopen(path, io_write);
    if(!fh) return 0;

    new line[256];
    format(line, sizeof line,
           "ID da doação: %d\nNick: %s\nValor: %.2f\nForma de Pagamento: %s\nComprovante: %s\n",
           donation_id, nick, valor, forma, link);
    fwrite(fh, line);
    fclose(fh);
    return 1;
}

stock Donation_DeleteINI(donation_id)
{
    new path[128];
    format(path, sizeof path, DONATION_FOLDER "%d.ini", donation_id);
    return fexist(path) ? fremove(path) : 0;
}

// ╔╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╗
// ║               ]ativarmoedas (Nick Valor ...)         ║
// ╚╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝
CMD:ativarmoedas(playerid, params[])
{
    #pragma unused playerid
    static nick[24], forma[32], link[256];
    new Float:valor;

    if(sscanf(params, "s[24]f s[32] s[256]", nick, valor, forma, link))
        return SendClientMessage(playerid, -1,
            "Uso: ]ativarmoedas Nick Valor Forma_de_Pagamento LinkComprovante");

    DCC_Channel:current = DCC_GetChannelFromMessageEvent();
    if(!current)
        return SendClientMessage(playerid, -1,
            "❌ Use o comando dentro do canal criado para a doação.");

    new query[256];
    mysql_format(g_SQL, query, sizeof query,
        "INSERT INTO doacoes_discord (iddc,nick,valor,forma,link_comprovante) \
         VALUES ('%llu','%e',%.2f,'%e','%e')",
        DCC_GetChannelSnowflake(current), nick, valor, forma, link);

    // guardamos os parâmetros para o callback
    mysql_tquery(g_SQL, query, "OnDonationInserted",
        "dffss", _:current, valor, nick, forma, link);
    return 1;
}

public OnDonationInserted(DCC_Channel:channel, Float:valor,
                          nick[], forma[], link[])
{
    new donation_id = cache_insert_id();
    if(!donation_id) return 1;

    Donation_WriteINI(donation_id, nick, valor, forma, link);

    new msg[256];
    format(msg, sizeof msg,
        "**Doação %d registrada!**\nNick: %s\nValor: R$%.2f\nForma: %s\n"
        "Aguarde confirmação com ]confirmar ou recusa com ]negar.",
        donation_id, nick, valor, forma);
    DCC_SendChannelMessage(bot, channel, msg);
    return 1;
}

// ╔╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╗
// ║           ]confirmar (bônus opcional inteiro)         ║
// ╚╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝
CMD:confirmar(playerid, params[])
{
    #pragma unused playerid
    new bonus = 0;
    sscanf(params, "I(0)", bonus); // bônus opcional

    DCC_Channel:channel = DCC_GetChannelFromMessageEvent();
    if(!channel)
        return SendClientMessage(playerid, -1,
            "❌ Comando deve ser usado dentro do canal da doação.");

    new query[128];
    mysql_format(g_SQL, query, sizeof query,
        "SELECT id,nick,valor,forma,link_comprovante \
         FROM doacoes_discord WHERE iddc='%llu' LIMIT 1",
        DCC_GetChannelSnowflake(channel));

    mysql_tquery(g_SQL, query, "OnDonationConfirmData", "di", _:channel, bonus);
    return 1;
}

public OnDonationConfirmData(DCC_Channel:channel, bonus)
{
    if(!cache_num_rows())
        return DCC_SendChannelMessage(bot, channel, "❌ Doação não encontrada.");

    new donation_id, nick[24], forma[32], link[256];
    new Float:valor;

    cache_get_value_int(0, "id", donation_id);
    cache_get_value(0, "nick", nick);
    cache_get_value_float(0, "valor", valor);
    cache_get_value(0, "forma", forma);
    cache_get_value(0, "link_comprovante", link);

    new moedas = floatround(valor * 100); // ajuste conforme taxa real

    // grava no log definitivo
    new q[256];
    mysql_format(g_SQL, q, sizeof q,
        "INSERT INTO discord_doacoes_log \
         (nick,valor,moedas,bonus,forma_pagamento,link_comprovante,id_discord) \
         VALUES ('%e',%.2f,%d,%d,'%e','%e','%llu')",
        nick, valor, moedas, bonus, forma, link,
        DCC_GetChannelSnowflake(channel));
    mysql_query(g_SQL, q);

    // remove da fila
    mysql_format(g_SQL, q, sizeof q,
        "DELETE FROM doacoes_discord WHERE id=%d", donation_id);
    mysql_query(g_SQL, q);

    Donation_DeleteINI(donation_id);

    // avisa no #lucros
    new msg[256];
    format(msg, sizeof msg,
        ":moneybag: %s ativou R$%.2f (%d moedas) via %s. Bônus: %d",
        nick, valor, moedas, forma, bonus);
    DCC_SendChannelMessage(bot, CHANNEL_LUCROS, msg);

    // encerra canal
    DCC_DeleteChannel(bot, channel);
    return 1;
}

// ╔╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╗
// ║                     ]negar                           ║
// ╚╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝╝
CMD:negar(playerid, params[])
{
    #pragma unused playerid
    DCC_Channel:channel = DCC_GetChannelFromMessageEvent();
    if(!channel) return 0;

    new query[128];
    mysql_format(g_SQL, query, sizeof query,
        "DELETE FROM doacoes_discord WHERE iddc='%llu'",
        DCC_GetChannelSnowflake(channel));
    mysql_query(g_SQL, query);

    DCC_SendChannelMessage(bot, channel,
        ":x: Doação negada. Verifique as informações e tente novamente.");
    DCC_DeleteChannel(bot, channel);
    return 1;
}
