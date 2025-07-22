-- =====================================================
-- BANCO DE DADOS DE LOGS - PHOENIXOMP
-- =====================================================

-- Criar banco de dados de logs
CREATE DATABASE IF NOT EXISTS `logs` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `logs`;

-- Tabelas de logs do sistema
CREATE TABLE IF NOT EXISTS `Combates` (
    `id` int NOT NULL AUTO_INCREMENT,
    `data` int(13) NOT NULL DEFAULT '0',
    `log` varchar(256) NOT NULL DEFAULT '---',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `AdminLogs` (
    `id` int NOT NULL AUTO_INCREMENT,
    `data` int(13) NOT NULL DEFAULT '0',
    `log` varchar(256) NOT NULL DEFAULT '---',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `ComandoLogs` (
    `id` int NOT NULL AUTO_INCREMENT,
    `data` int(13) NOT NULL DEFAULT '0',
    `log` varchar(256) NOT NULL DEFAULT '---',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `OrganizacoesLogs` (
    `id` int NOT NULL AUTO_INCREMENT,
    `data` int(13) NOT NULL DEFAULT '0',
    `log` varchar(256) NOT NULL DEFAULT '---',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `TradeLogs` (
    `id` int NOT NULL AUTO_INCREMENT,
    `data` int(13) NOT NULL DEFAULT '0',
    `log` varchar(256) NOT NULL DEFAULT '---',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela genérica para logs dinâmicos
CREATE TABLE IF NOT EXISTS `LogsGenericos` (
    `id` int NOT NULL AUTO_INCREMENT,
    `data` int(13) NOT NULL DEFAULT '0',
    `log` varchar(256) NOT NULL DEFAULT '---',
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Inserir alguns logs de exemplo
INSERT INTO `Combates` (`data`, `log`) VALUES 
(UNIX_TIMESTAMP(), 'Sistema de logs inicializado com sucesso'),
(UNIX_TIMESTAMP(), 'Banco de dados de logs criado');

INSERT INTO `AdminLogs` (`data`, `log`) VALUES 
(UNIX_TIMESTAMP(), 'Sistema de logs de administração ativo');

INSERT INTO `ComandoLogs` (`data`, `log`) VALUES 
(UNIX_TIMESTAMP(), 'Sistema de logs de comandos ativo'); 