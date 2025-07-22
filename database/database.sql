-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/07/2025 às 09:23
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `database`
--

DELIMITER $$
--
-- Procedimentos
--
DROP PROCEDURE IF EXISTS `cleanup_old_data`;

CREATE DEFINER=`root`@`localhost` PROCEDURE `cleanup_old_data` ()
BEGIN
    DELETE FROM chatlog WHERE data < DATE_SUB(NOW(), INTERVAL 3 MONTH);
    DELETE FROM performance_metrics WHERE timestamp < DATE_SUB(NOW(), INTERVAL 1 MONTH);
    DELETE FROM notificacoes WHERE data < DATE_SUB(NOW(), INTERVAL 1 MONTH);
END$$

DROP PROCEDURE IF EXISTS `sp_estatisticas_doacoes`;

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_estatisticas_doacoes` ()
BEGIN
    SELECT 
        COUNT(*) as total_doacoes,
        SUM(valor) as valor_total,
        SUM(moedas) as moedas_total,
        SUM(bonus) as bonus_total,
        AVG(valor) as valor_medio,
        MIN(data) as primeira_doacao,
        MAX(data) as ultima_doacao
    FROM `discord_doacoes_log`;
END$$

DROP PROCEDURE IF EXISTS `sp_limpar_doacoes_antigas`;

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_limpar_doacoes_antigas`()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE donation_id INT;
    DECLARE cur CURSOR FOR 
        SELECT id FROM `doacoes_discord` 
        WHERE data < UNIX_TIMESTAMP(DATE_SUB(NOW(), INTERVAL 30 DAY));
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN cur;
    
    read_loop: LOOP
        FETCH cur INTO donation_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        -- Deletar arquivo .ini se existir
        -- (isso seria feito no c�digo Pawn, mas documentamos aqui)
        DELETE FROM `doacoes_discord` WHERE id = donation_id;
    END LOOP;
    
    CLOSE cur;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `abriucaixa`
--

CREATE TABLE `abriucaixa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `acessorios`
--

CREATE TABLE `acessorios` (
  `id` int(11) NOT NULL,
  `owner_id` int(11) DEFAULT 0,
  `hidden` int(11) NOT NULL DEFAULT 0,
  `modelid` int(11) DEFAULT 19479,
  `bone` int(11) DEFAULT 0,
  `fOffset` varchar(256) DEFAULT '0.0000, 0.0000, 0.0000	',
  `fRot` varchar(256) DEFAULT '0.0000, 0.0000, 0.0000	',
  `fScale` varchar(256) DEFAULT '0.0000, 0.0000, 0.0000	',
  `fColor` varchar(25) NOT NULL DEFAULT '0, 0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `administracao`
--

CREATE TABLE `administracao` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `administracaodiretor`
--

CREATE TABLE `administracaodiretor` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `administracaodono`
--

CREATE TABLE `administracaodono` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `administracaofundador`
--

CREATE TABLE `administracaofundador` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `administracaomaster`
--

CREATE TABLE `administracaomaster` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `agendados`
--

CREATE TABLE `agendados` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `admin` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `tempo` int(11) NOT NULL,
  `avisos` int(11) NOT NULL,
  `motivo` varchar(64) NOT NULL DEFAULT 'Desconhecido'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `antiabuso`
--

CREATE TABLE `antiabuso` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anuncio`
--

CREATE TABLE `anuncio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anuncioitens`
--

CREATE TABLE `anuncioitens` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anunciomoedas`
--

CREATE TABLE `anunciomoedas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anuncionoticia`
--

CREATE TABLE `anuncionoticia` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anuncioserver`
--

CREATE TABLE `anuncioserver` (
  `AnuncioID` int(11) NOT NULL,
  `AnuncioMensagem` varchar(128) NOT NULL,
  `AnuncioTempo` int(11) DEFAULT 0,
  `AnuncioAtivado` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anuncios_itens`
--

CREATE TABLE `anuncios_itens` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `item_id` int(11) NOT NULL DEFAULT 19479,
  `unit` int(11) NOT NULL DEFAULT 0,
  `money_price` int(11) NOT NULL DEFAULT 0,
  `moeda_price` int(11) NOT NULL DEFAULT 0,
  `date` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `anuncios_moedas`
--

CREATE TABLE `anuncios_moedas` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `moedas` int(11) NOT NULL DEFAULT 0,
  `dinheiro` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `apreendidos`
--

CREATE TABLE `apreendidos` (
  `placa` varchar(10) NOT NULL DEFAULT 'XXX-0000',
  `responsavel` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `data` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ativacoes`
--

CREATE TABLE `ativacoes` (
  `id` int(11) NOT NULL,
  `query_id` int(11) NOT NULL,
  `command` varchar(32) NOT NULL,
  `username` varchar(24) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ativacoesloja`
--

CREATE TABLE `ativacoesloja` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `atividades`
--

CREATE TABLE `atividades` (
  `atividade_id` int(11) NOT NULL,
  `atividade_playerid` int(11) NOT NULL DEFAULT -1,
  `atividade_nick` varchar(24) NOT NULL,
  `atividade_login` int(11) NOT NULL DEFAULT 0,
  `atividade_time` int(11) NOT NULL DEFAULT 0,
  `atividade_gettime` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `atividades`
--

INSERT INTO `atividades` (`atividade_id`, `atividade_playerid`, `atividade_nick`, `atividade_login`, `atividade_time`, `atividade_gettime`) VALUES
(4487, 2017, 'wh0rty', 184, 20, 1751577668),
(4488, 2017, 'wh0rty', 186, 111, 1751699187);

-- --------------------------------------------------------

--
-- Estrutura para tabela `autuacoescrimes`
--

CREATE TABLE `autuacoescrimes` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `autuacoesmultas`
--

CREATE TABLE `autuacoesmultas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `avisoadmin`
--

CREATE TABLE `avisoadmin` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `ban`
--

CREATE TABLE `ban` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `banidos`
--

CREATE TABLE `banidos` (
  `ban_id` int(11) NOT NULL,
  `ban_nome` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `ban_motivo` varchar(52) NOT NULL DEFAULT 'Nao definido',
  `ban_ip` varchar(30) NOT NULL DEFAULT '0.0.0.0',
  `ban_desban` int(11) NOT NULL DEFAULT -1,
  `ban_admin` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `ban_serial` varchar(512) DEFAULT NULL,
  `ban_data` int(11) NOT NULL DEFAULT 0,
  `ban_desban_pode` int(11) NOT NULL DEFAULT 0,
  `ban_desban_data` int(11) NOT NULL DEFAULT 0,
  `ban_desbanivel` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `bantemp`
--

CREATE TABLE `bantemp` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `baus`
--

CREATE TABLE `baus` (
  `bau_id` int(11) NOT NULL,
  `bau_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bau_slot` varchar(349) NOT NULL DEFAULT '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479',
  `bau_unidades` varchar(528) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `bau_pos` varchar(77) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000, 0.000000000, 0.000000000, 0.000000000',
  `bau_interior` int(11) NOT NULL DEFAULT 0,
  `bau_virtualworld` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `beneficiovencido`
--

CREATE TABLE `beneficiovencido` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `beta`
--

CREATE TABLE `beta` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `beta`
--

INSERT INTO `beta` (`id`, `nick`) VALUES
(1, 'Mahax');

-- --------------------------------------------------------

--
-- Estrutura para tabela `blockan`
--

CREATE TABLE `blockan` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `blockarmas`
--

CREATE TABLE `blockarmas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `bug`
--

CREATE TABLE `bug` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cadeia`
--

CREATE TABLE `cadeia` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `caixas`
--

CREATE TABLE `caixas` (
  `caixa_id` int(11) NOT NULL,
  `caixa_pos` varchar(50) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000, 0.00000000',
  `caixa_interior` int(11) NOT NULL DEFAULT 0,
  `caixa_virtualworld` int(11) NOT NULL DEFAULT 0,
  `caixa_materiais` int(11) NOT NULL DEFAULT 0,
  `caixa_data` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carandiru`
--

CREATE TABLE `carandiru` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carandiruagendado`
--

CREATE TABLE `carandiruagendado` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `carandirudesagendados`
--

CREATE TABLE `carandirudesagendados` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `casas`
--

CREATE TABLE `casas` (
  `casa_id` int(11) NOT NULL,
  `casa_entrada` varchar(65) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000',
  `casa_saida` varchar(65) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000',
  `casa_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `casa_designer` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `casa_tipo` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `casa_descricao` varchar(40) NOT NULL DEFAULT 'Ninguem',
  `casa_interior` int(11) NOT NULL DEFAULT 3,
  `casa_valor` int(11) NOT NULL DEFAULT 0,
  `casa_comprado` int(11) NOT NULL DEFAULT 0,
  `casa_level` int(11) NOT NULL DEFAULT 0,
  `casa_trancado` int(11) NOT NULL DEFAULT 1,
  `casa_alugado` int(11) NOT NULL DEFAULT 0,
  `casa_valor_aluguel` int(11) NOT NULL DEFAULT 0,
  `casa_dias` int(11) NOT NULL DEFAULT 0,
  `casa_data` int(11) NOT NULL DEFAULT 0,
  `casa_valor_imposto` int(11) NOT NULL DEFAULT 0,
  `casa_cofre` int(11) NOT NULL DEFAULT 0,
  `casa_garagem` int(11) NOT NULL DEFAULT 0,
  `casa_garagem_interior` int(11) NOT NULL DEFAULT 0,
  `casa_garagem_entrada` varchar(62) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000	',
  `casa_maconha` int(11) NOT NULL DEFAULT 0,
  `casa_cocaina` int(11) NOT NULL DEFAULT 0,
  `casa_crack` int(11) NOT NULL DEFAULT 0,
  `casa_lsd` int(11) NOT NULL DEFAULT 0,
  `casa_inventario_slot` varchar(62) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0',
  `casa_inventario_unidades` varchar(107) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0',
  `casa_sale` int(11) NOT NULL DEFAULT 0,
  `casa_saleprice` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `casas`
--

INSERT INTO `casas` (`casa_id`, `casa_entrada`, `casa_saida`, `casa_dono`, `casa_designer`, `casa_tipo`, `casa_descricao`, `casa_interior`, `casa_valor`, `casa_comprado`, `casa_level`, `casa_trancado`, `casa_alugado`, `casa_valor_aluguel`, `casa_dias`, `casa_data`, `casa_valor_imposto`, `casa_cofre`, `casa_garagem`, `casa_garagem_interior`, `casa_garagem_entrada`, `casa_maconha`, `casa_cocaina`, `casa_crack`, `casa_lsd`, `casa_inventario_slot`, `casa_inventario_unidades`, `casa_sale`, `casa_saleprice`) VALUES
(0, '422.465027, -2344.951416, 2.466695', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Condominio', 'Nenhuma', 9, 50000000, 0, 90, 1, 0, 0, 0, 0, 0, 0, 1, 2, '416.388428, -2343.916260, 2.433884', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(1, '421.876495, -2289.451660, 3.023783', '2324.531250, -1149.012939, 1050.710083', 'Ninguem', 'Ninguem', 'Condominio', '{FFFF00} Mansao dos GANGSTER', 12, 15000000, 0, 50, 1, 0, 3000, 0, 21, 1245000, 0, 1, 1, '429.962311, -2312.236328, 2.144184', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(2, '364.045441, -2352.052490, 2.489234', '1262.020874, -785.229187, 1091.906616', 'Ninguem', 'Ninguem', 'Condominio', 'Nenhuma', 5, 600000, 0, 60, 1, 0, 0, 31, 6, 0, 0, 1, 1, '353.494659, -2353.568359, 2.562527', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(3, '315.743622, -2293.609131, 1.615630', '225.630997, 1022.479980, 1084.014648', 'Ninguem', 'Ninguem', 'Condominio', 'Nenhuma', 7, 50000000, 0, 115, 1, 0, 0, 0, 0, 0, 0, 1, 1, '315.721954, -2309.503662, 1.726520', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(4, '315.682800, -2279.886475, 1.519613', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Condominio', 'Nenhuma', 5, 50000000, 0, 115, 1, 0, 0, 0, 0, 0, 0, 1, 1, '315.674835, -2315.178467, 1.765974', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(5, '167.444870, -1758.945068, 6.796875', '1262.020874, -785.229187, 1091.906616', 'Ninguem', 'Ninguem', 'Casa Free', 'belphegor', 5, 2500000, 0, 35, 1, 1, 10000, 16, 6, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 1654, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 7, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(6, '192.816208, -1769.558594, 4.314073', '328.493988, 1480.589966, 1084.437500', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 15, 2500000, 0, 30, 1, 0, 0, 0, 28, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(7, '206.905075, -1769.433228, 4.356935', '226.697601, 1114.272949, 1080.994995', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(8, '281.021088, -1767.068848, 4.546875', '226.697601, 1114.272949, 1080.994995', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(9, '295.330933, -1764.349487, 4.674831', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(10, '305.453918, -1770.217285, 4.538542', '975.315125, -8.644600, 1001.148376', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(11, '2045.567505, -1116.215576, 26.361748', '1262.020874, -785.229187, 1091.906616', 'belphegor_Staff', 'Ninguem', 'Residencia Historica', 'Nenhuma', 5, 6000000, 1, 30, 0, 0, 0, 28, 4, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(12, '827.742676, -858.007751, 70.330811', '260.407501, 1238.664551, 1084.257813', 'Jordelei7_Exodus', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 10000000, 1, 20, 1, 0, 0, 3, 4, 200000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(13, '700.310181, -1060.247681, 49.421692', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 10000000, 0, 20, 1, 0, 0, 1, 26, 1060000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(14, '398.179443, -1271.365356, 50.019791', '1262.020874, -785.229187, 1091.906616', 'Ninguem', 'Ninguem', 'Casa Free', '{00FFFF}CaSa Dos ReLiQuiAs TraJadoS', 5, 20000000, 0, 25, 1, 1, 7777, 0, 6, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(15, '355.141815, -1281.154297, 53.703640', '975.315125, -8.644600, 1001.148376', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 20000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(16, '298.111938, -1337.818359, 53.441483', '221.929398, 1140.198608, 1082.609375', 'Ninguém', 'Ninguem', 'Casa Free', 'nos e o trem', 4, 30000000, 0, 30, 1, 0, 0, 0, 0, 1050000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(17, '255.162643, -1366.251221, 53.109375', '24.063801, 1340.165405, 1084.375000', 'Ruan_WanteD', 'Ninguem', 'Casa Free', 'ACIMA DE MIM APENAS DEUS !!!', 10, 30000000, 1, 30, 1, 1, 10000, 2, 4, 1350000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(18, '228.096573, -1405.518799, 51.609375', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 30000000, 0, 30, 1, 0, 0, 0, 13, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(19, '161.495316, -1455.896362, 32.844982', '225.630997, 1022.479980, 1084.014648', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 7, 15000000, 0, 20, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(20, '142.922791, -1469.835571, 25.203598', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 15000000, 0, 15, 1, 1, 10000, 3, 6, 9580, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 4996, '19273, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '8, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(21, '189.636887, -1308.228271, 70.249298', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'casa da lenda', 9, 30000000, 0, 50, 1, 1, 200, 0, 0, 2670000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(22, '219.403793, -1250.075806, 78.335022', '24.063801, 1340.165405, 1084.375000', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 10, 30000000, 0, 50, 1, 0, 0, 22, 6, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(23, '352.348633, -1197.984619, 76.515625', '1262.020874, -785.229187, 1091.906616', 'xxxtentacion_', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 1, 1, 10, 1, 1, 10000, 0, 4, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(24, '-2621.040527, 114.922272, 5.000000', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(25, '300.240265, -1154.447266, 81.391075', '1262.020874, -785.229187, 1091.906616', 'Drey_Exodus', 'Ninguem', 'Mansao', 'Lenda', 5, 15000000, 1, 25, 1, 1, 10000, 5, 4, 450000, 51500, 1, 1, '281.280792, -1158.484131, 80.914063', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(26, '265.688507, -1287.998291, 74.632507', '235.509003, 1189.169922, 1080.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 214639, 0, 30, 1, 0, 0, 0, 0, 16096, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(27, '2483.327881, -1995.343140, 13.834324', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(28, '2465.389648, -2020.793701, 14.124164', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(29, '818.328857, -509.319092, 18.012922', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 1, 1, '827.184082, -494.408020, 17.328125', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(30, '-2173.748535, -2481.576660, 31.816273', '318.565002, 1118.209961, 1083.882813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(31, '-2193.123047, -2510.362305, 31.816273', '225.630997, 1022.479980, 1084.014648', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 7, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 1, 1, '-2202.875244, -2506.061035, 30.624306', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(32, '-2161.414551, -2535.581055, 31.816271', '446.813110, 1397.625122, 1084.304688', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 2, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(33, '-2132.680420, -2510.953125, 31.816273', '2324.531250, -1149.012939, 1050.710083', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 12, 2500000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(34, '836.058228, -894.930115, 68.768898', '235.509003, 1189.169922, 1080.257813', 'Ninguem', 'Ninguem', 'Mansao', 'Nenhuma', 3, 18000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(35, '1094.043335, -807.109985, 107.418625', '24.063801, 1340.165405, 1084.375000', 'Ninguem', 'Ninguem', 'Mansao', 'Nenhuma', 10, 25000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(36, '980.734741, -1814.769165, 13.888632', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 2500000, 0, 30, 1, 0, 0, 0, 13, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(37, '937.828003, -848.664978, 93.586044', '1262.020874, -785.229187, 1091.906616', 'Peterson_Ruan', 'Ninguem', 'Casa Free', '.', 5, 2500000, 1, 50, 1, 1, 1000, 4, 4, 37500, 0, 1, 1, '946.445801, -844.714966, 93.575821', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(38, '1906.031982, -1113.215698, 26.664063', '975.315125, -8.644600, 1001.148376', 'Brennin', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 195221, 1, 5, 1, 0, 500, 3, 4, 3904, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(39, '1921.522339, -1115.022949, 27.088310', '260.407501, 1238.664551, 1084.257813', 'Shotzzin_xP', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 185909, 1, 4, 1, 0, 10000, 3, 4, 3720, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(40, '1938.932861, -1114.482666, 27.452295', '1262.020874, -785.229187, 1091.906616', 'NeedHvN', 'Ninguem', 'Casa Free', 'GO MORRO', 5, 194972, 1, 4, 1, 1, 10000, 5, 4, 1950, 119250, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(41, '791.541077, -1753.460571, 13.454508', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(42, '1955.523560, -1115.360840, 27.830498', '1262.020874, -785.229187, 1091.906616', 'posidonio', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 162237, 1, 5, 1, 1, 5000, 3, 4, 3244, 13600, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(43, '769.009338, -1746.045898, 13.077295', '446.813110, 1397.625122, 1084.304688', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 2, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(44, '797.235229, -1729.272339, 13.546875', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(45, '1999.921021, -1115.391357, 27.131804', '1262.020874, -785.229187, 1091.906616', 'CunHa_', 'Ninguem', 'Casa VIP', 'Nenhuma', 5, 184089, 1, 4, 1, 1, 777, 3, 4, 3680, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(46, '1442.555908, -628.840149, 95.718567', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Mansao', 'Nenhuma', 6, 30000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(47, '2022.620972, -1120.263550, 26.421045', '975.315125, -8.644600, 1001.148376', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 194769, 0, 4, 1, 1, 5000, 0, 0, 6818, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(48, '2094.061523, -1122.877075, 27.689873', '1262.020874, -785.229187, 1091.906616', 'Wz7_Staff', 'Ninguem', 'Casa VIP', 'Nenhuma', 5, 293483, 1, 5, 1, 1, 10000, 5, 4, 2934, 1063960, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(49, '769.228577, -1696.667480, 5.155420', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(50, '2095.345947, -1145.033203, 26.592920', '1262.020874, -785.229187, 1091.906616', 'CauaX', 'Ninguem', 'Casa VIP', 'Vai morro po', 5, 228998, 1, 4, 1, 1, 10000, 4, 4, 3435, 96500, 1, 2, '2093.690430, -1140.781860, 25.586040', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(51, '2092.060303, -1166.350952, 26.585938', '140.338394, 1366.235596, 1083.859375', 'clzinnhuh_Staff', 'Ninguem', 'Casa VIP', 'Nenhuma', 5, 212162, 1, 4, 1, 1, 20000, 4, 4, 3183, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(52, '768.080017, -1655.862305, 5.609375', '744.252991, 1436.686890, 1102.703125', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(53, '2091.682373, -1185.281982, 27.057060', '1262.020874, -785.229187, 1091.906616', 'Ninguem', 'Ninguem', 'Casa VIP', 'ZeeeL BB', 5, 271837, 0, 4, 1, 1, 20000, 0, 0, 28812, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(54, '766.923889, -1606.022949, 13.803858', '446.813110, 1397.625122, 1084.304688', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 2, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(55, '2090.773926, -1234.923584, 25.688660', '2324.531250, -1149.012939, 1050.710083', 'Ninguem', 'Ninguem', 'Casa VIP', 'Nenhuma', 12, 214752, 0, 3, 1, 1, 500, 0, 0, 22114, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(56, '2110.919922, -1244.155640, 25.851563', '1262.020874, -785.229187, 1091.906616', 'macedozera', 'Ninguem', 'Casa VIP', 'boss is back', 5, 231552, 1, 5, 1, 1, 500, 3, 4, 4632, 22085, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(57, '794.808960, -1692.095825, 14.463310', '744.252991, 1436.686890, 1102.703125', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(58, '793.974426, -1707.492676, 14.038233', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(59, '791.012329, -1661.141235, 13.485147', '328.493988, 1480.589966, 1084.437500', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 15, 3000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(60, '693.547180, -1705.708008, 3.819483', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(61, '694.957336, -1690.731201, 4.346123', '140.338394, 1366.235596, 1083.859375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 4000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(62, '693.756531, -1645.795532, 4.093750', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(63, '697.279175, -1626.905396, 3.749170', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(64, '692.790161, -1602.774048, 15.046875', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 4000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(65, '2396.826172, 690.342773, 11.453125', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(66, '653.243530, -1619.780762, 15.000000', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(67, '655.880615, -1635.865112, 15.861748', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(68, '657.228333, -1652.853638, 15.406250', '318.565002, 1118.209961, 1083.882813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(69, '652.404114, -1693.839355, 14.559120', '446.813110, 1397.625122, 1084.304688', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 2, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(70, '653.595459, -1713.878540, 14.764795', '2324.531250, -1149.012939, 1050.710083', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 12, 3000000, 0, 30, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(71, '2065.100098, -1703.564087, 14.148438', '1262.020874, -785.229187, 1091.906616', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 4000000, 0, 15, 1, 0, 10000, 33, 12, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(72, '648.853943, -1489.833374, 14.841743', '225.630997, 1022.479980, 1084.014648', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 7, 4000000, 0, 45, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(73, '1535.033936, -800.238159, 72.849457', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 4000000, 0, 45, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(74, '738.881042, -1418.278076, 13.523438', '1262.020874, -785.229187, 1091.906616', 'bigsHvN', 'Ninguem', 'Casa Free', 'HQ HeaveN (LTDA)', 5, 4000000, 1, 45, 1, 0, 0, 4, 4, 60000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(75, '1680.375732, 2069.234863, 11.359375', '221.929398, 1140.198608, 1082.609375', 'Ninguém', 'Ninguem', 'Casa Free', 'Nenhuma', 4, 2000000, 0, 6, 1, 0, 0, 0, 0, 70000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(76, '1845.436646, 741.258545, 11.460938', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 3000000, 0, 6, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(86, '2191.430420, -1275.621338, 25.156250', '235.509003, 1189.169922, 1080.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(87, '2191.770508, -1239.235474, 24.487879', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(79, '-2710.690918, 967.472595, 54.460938', '221.929398, 1140.198608, 1082.609375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 4, 3000000, 0, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(80, '-2662.065430, 876.335205, 79.773796', '446.813110, 1397.625122, 1084.304688', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 2, 4000000, 0, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(81, '824.639160, -1424.202026, 14.498854', '226.697601, 1114.272949, 1080.994995', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 3000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(82, '842.654419, -1422.203369, 12.457691', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(83, '856.888367, -1422.605347, 12.386133', '221.929398, 1140.198608, 1082.609375', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 4, 3000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(84, '880.024170, -1424.820068, 14.484375', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 3000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(77, '2250.437988, -1280.793335, 25.476563', '235.509003, 1189.169922, 1080.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(78, '2015.353027, -1732.652222, 14.234375', '744.252991, 1436.686890, 1102.703125', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 4000000, 0, 25, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(85, '2207.927246, -1281.016113, 24.790222', '235.509003, 1189.169922, 1080.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(89, '850.247742, -1525.605347, 12.634022', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 3000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(90, '851.000000, -1510.223877, 12.639947', '744.252991, 1436.686890, 1102.703125', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 3000000, 0, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(88, '2209.682617, -1240.246826, 24.480066', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(91, '2229.584229, -1240.865723, 25.656250', '24.063801, 1340.165405, 1084.375000', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 10, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(92, '2249.751709, -1238.759155, 25.898438', '1262.020874, -785.229187, 1091.906616', 'Ninguem', 'Ninguem', 'FIEL LULISTA 13', 'Nenhuma', 5, 4000000, 0, 35, 1, 0, 7777, 3, 1, 80000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(93, '2388.232178, -1279.450806, 25.129105', '226.697601, 1114.272949, 1080.994995', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(94, '2387.759766, -1328.486328, 25.124165', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(95, '2389.575684, -1346.311768, 25.076973', '226.697601, 1114.272949, 1080.994995', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(96, '2383.354980, -1366.282227, 24.491352', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(97, '2433.604980, -1275.031494, 24.756660', '2324.531250, -1149.012939, 1050.710083', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 12, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(98, '2434.802246, -1289.305298, 25.347855', '260.407501, 1238.664551, 1084.257813', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(99, '2433.932617, -1303.353394, 25.323433', '328.493988, 1480.589966, 1084.437500', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 15, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(100, '2433.932129, -1320.734619, 25.323433', '83.062599, 1322.286621, 1083.866211', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 9, 4000000, 0, 35, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(101, '2467.704834, -1200.404541, 36.811665', '234.084305, 1064.689575, 1084.210815', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 6, 4000000, 0, 7, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(102, '252.884476, -121.431252, 3.535393', '24.063801, 1340.165405, 1084.375000', 'Ninguem', 'Ninguem', 'Casa Free', '& Os Mayans', 10, 1500000, 0, 6, 1, 1, 1000, 0, 0, 108000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 100, 0, 0, 0, '19479, 86, 11, 19479, 19479, 19479, 19479, 19479, 19479', '0, 1, 1, 0, 0, 0, 0, 0, 0', 0, 0),
(103, '1540.459839, -851.448547, 64.336060', '226.697601, 1114.272949, 1080.994995', 'TNT_SUPREME', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 3000000, 1, 6, 1, 0, 0, 2, 4, 75000, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(104, '1421.967529, -886.230896, 50.686451', '226.697601, 1114.272949, 1080.994995', 'IgorN_Exodus', 'Ninguem', 'Casa Free', 'Nenhuma', 5, 1, 1, 6, 1, 0, 0, 7, 4, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(105, '1298.706055, -798.271790, 84.140625', '235.509003, 1189.169922, 1080.257813', 'Ninguem', 'Ninguem', 'Mansao Socio', 'Nenhuma', 3, 1, 0, 999, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(106, '251.583832, -1220.232788, 76.102371', '975.315125, -8.644600, 1001.148376', 'General_Brasil', 'Ninguem', 'Casa Free', 'Nenhuma', 3, 223630, 1, 4, 0, 0, 6000, 17, 4, 0, 100000, 1, 0, '260.507751, -1201.755859, 75.306969', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(107, '1332.486694, -633.377686, 109.134903', '225.630997, 1022.479980, 1084.014648', 'CincoG', 'Ninguem', 'Casa Free', 'Vende-se Casa!', 7, 1, 1, 50, 1, 1, 5000, 18, 4, 0, 72880, 1, 1, '1352.306274, -625.214233, 109.132813', 106, 0, 0, 96, '19479, 342, 348, 356, 371, 19479, 1578, 1654, 1578', '0, 10, 10, 700, 1, 0, 100, 8, 100', 0, 0),
(108, '2409.565918, 157.359818, 26.519938', '225.630997, 1022.479980, 1084.014648', 'Bene_Exodus', 'Ninguem', 'Casa Free', 'Nenhuma', 7, 50000000, 1, 60, 1, 1, 10000, 19, 4, 0, 0, 1, 1, '2438.252441, 165.886475, 26.500000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(109, '2986.065918, -740.041016, 3.125988', '24.063801, 1340.165405, 1084.375000', 'Ninguem', 'Ninguem', 'Casa Free', 'Nenhuma', 10, 150000000, 0, 1500, 1, 0, 0, 0, 0, 0, 0, 0, 0, '0.000000, 0.000000, 0.000000', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0),
(110, '980.297058, -676.938416, 121.976257', '1262.020874, -785.229187, 1091.906616', 'FieL_HvN', 'Ninguem', 'Casa Free', '{00FFFF}TIPO MANSAO', 5, 3200000, 1, 45, 1, 1, 7777, 20, 4, 0, 5756, 1, 1, '466.368774, -1146.670288, 68.443008', 0, 0, 0, 0, '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `casavendida`
--

CREATE TABLE `casavendida` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatadmin`
--

CREATE TABLE `chatadmin` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chataovivo`
--

CREATE TABLE `chataovivo` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatarena`
--

CREATE TABLE `chatarena` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatatendimento`
--

CREATE TABLE `chatatendimento` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatcq`
--

CREATE TABLE `chatcq` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatcs`
--

CREATE TABLE `chatcs` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatdep`
--

CREATE TABLE `chatdep` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatdesmanche`
--

CREATE TABLE `chatdesmanche` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatemprego`
--

CREATE TABLE `chatemprego` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatevento`
--

CREATE TABLE `chatevento` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatfamilia`
--

CREATE TABLE `chatfamilia` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chathelper`
--

CREATE TABLE `chathelper` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chathelperadmin`
--

CREATE TABLE `chathelperadmin` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatlanhouse`
--

CREATE TABLE `chatlanhouse` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatlider`
--

CREATE TABLE `chatlider` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatlocutor`
--

CREATE TABLE `chatlocutor` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatlog`
--

CREATE TABLE `chatlog` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatnoob`
--

CREATE TABLE `chatnoob` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatnovato`
--

CREATE TABLE `chatnovato` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatorganizacao`
--

CREATE TABLE `chatorganizacao` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatsocio`
--

CREATE TABLE `chatsocio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `chatvip`
--

CREATE TABLE `chatvip` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cnn`
--

CREATE TABLE `cnn` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cofrecasa`
--

CREATE TABLE `cofrecasa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `colocouacessorio`
--

CREATE TABLE `colocouacessorio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `colocoubau`
--

CREATE TABLE `colocoubau` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `colocougrafite`
--

CREATE TABLE `colocougrafite` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `colocouitemportamala`
--

CREATE TABLE `colocouitemportamala` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `colocouobjeto`
--

CREATE TABLE `colocouobjeto` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `colocouportao`
--

CREATE TABLE `colocouportao` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `comandos`
--

CREATE TABLE `comandos` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `combates`
--

CREATE TABLE `combates` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `comprarloja`
--

CREATE TABLE `comprarloja` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `concecars`
--

CREATE TABLE `concecars` (
  `conce_id` int(11) NOT NULL,
  `conce_model` int(11) NOT NULL DEFAULT 400,
  `conce_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `conce_pos` varchar(256) NOT NULL DEFAULT '0.0000, 0.0000, 0.0000, 0.0000',
  `conce_color` varchar(10) NOT NULL DEFAULT '0, 0',
  `conce_paintjob` int(11) NOT NULL DEFAULT -1,
  `conce_tunning` varchar(100) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `conce_trancado` int(11) NOT NULL DEFAULT 0,
  `conce_placa` varchar(10) NOT NULL DEFAULT 'XXX-0000',
  `conce_seguro` int(11) NOT NULL DEFAULT 0,
  `conce_registro` int(11) NOT NULL DEFAULT 0,
  `conce_interior` int(11) NOT NULL DEFAULT 0,
  `conce_virtualworld` int(11) NOT NULL DEFAULT 0,
  `conce_materiais` int(11) NOT NULL DEFAULT 0,
  `conce_dinheiro` int(11) NOT NULL DEFAULT 0,
  `conce_gun` varchar(100) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `conce_ammo` varchar(256) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `conce_drogas` varchar(30) NOT NULL DEFAULT '0, 0, 0, 0',
  `conce_invid` varchar(256) NOT NULL DEFAULT '19479, 19479, 19479, 19479',
  `conce_invunit` varchar(256) NOT NULL DEFAULT '0, 0, 0, 0',
  `conce_health` float NOT NULL DEFAULT 1000,
  `conce_blindagem` int(11) NOT NULL DEFAULT 0,
  `conce_gasolina` int(11) NOT NULL DEFAULT 100,
  `conce_milhagem` float NOT NULL DEFAULT 0,
  `conce_desmanchado` int(11) NOT NULL DEFAULT 0,
  `conce_corrida` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `concessionaria`
--

CREATE TABLE `concessionaria` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `conexao`
--

CREATE TABLE `conexao` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contadeletada`
--

CREATE TABLE `contadeletada` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contasuspeita`
--

CREATE TABLE `contasuspeita` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contatos`
--

CREATE TABLE `contatos` (
  `contato_id` int(11) NOT NULL,
  `contato_owner_id` int(11) NOT NULL,
  `contato_icone` int(11) NOT NULL,
  `contato_nome` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `contato_numero` varchar(7) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `crash`
--

CREATE TABLE `crash` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupom`
--

CREATE TABLE `cupom` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `danos_armas`
--

CREATE TABLE `danos_armas` (
  `danos_id` int(11) NOT NULL,
  `danos_valor` float NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `danos_armas`
--

INSERT INTO `danos_armas` (`danos_id`, `danos_valor`) VALUES
(54, 25),
(32, 100),
(0, 1),
(17, 0),
(23, 13.18),
(24, 30),
(29, 4.5),
(31, 7),
(34, 50),
(9, 1),
(8, 1),
(37, 1),
(25, 2.97),
(38, 46),
(30, 12);

-- --------------------------------------------------------

--
-- Estrutura para tabela `depositarempresa`
--

CREATE TABLE `depositarempresa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `desban`
--

CREATE TABLE `desban` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `desbanall`
--

CREATE TABLE `desbanall` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `desbanimentovip`
--

CREATE TABLE `desbanimentovip` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `desmanches`
--

CREATE TABLE `desmanches` (
  `desmanche_id` int(11) NOT NULL,
  `desmanche_pos` varchar(65) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000',
  `desmanche_area_pos` varchar(87) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000, 0.000000000',
  `desmanche_vencimento` int(11) NOT NULL DEFAULT 0,
  `desmanche_vencimento_data` int(11) NOT NULL DEFAULT 0,
  `desmanche_cofre` int(11) NOT NULL DEFAULT 0,
  `desmanche_lider` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_0` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_1` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_2` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_3` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_4` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_5` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_6` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_7` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_8` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_membro_9` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `desmanche_veiculo_id_0` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_1` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_2` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_3` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_4` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_5` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_6` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_7` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_8` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_9` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_10` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000	',
  `desmanche_veiculo_id_11` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000	',
  `desmanche_veiculo_id_12` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_13` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_14` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_15` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_16` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_17` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_18` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000',
  `desmanche_veiculo_id_19` varchar(103) NOT NULL DEFAULT '0, 0, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `despesa`
--

CREATE TABLE `despesa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `deuacessorio`
--

CREATE TABLE `deuacessorio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `deuvip`
--

CREATE TABLE `deuvip` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `dinheirosujo`
--

CREATE TABLE `dinheirosujo` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `discord`
--

CREATE TABLE `discord` (
  `id` bigint(30) NOT NULL,
  `access_token` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `discord_doacoes_log`
--

CREATE TABLE `discord_doacoes_log` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) DEFAULT NULL,
  `valor` float DEFAULT 0,
  `moedas` int(11) DEFAULT 0,
  `bonus` int(11) DEFAULT 0,
  `forma_pagamento` varchar(24) DEFAULT NULL,
  `link_comprovante` text DEFAULT NULL,
  `data` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_discord` varchar(64) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `divulgou`
--

CREATE TABLE `divulgou` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `doacoes_discord`
--

CREATE TABLE `doacoes_discord` (
  `id` int(11) NOT NULL,
  `iddc` varchar(64) NOT NULL,
  `nick` varchar(24) NOT NULL,
  `valor` float NOT NULL DEFAULT 0,
  `forma` varchar(32) NOT NULL,
  `link_comprovante` text DEFAULT NULL,
  `data` int(11) NOT NULL DEFAULT unix_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `dropougrana`
--

CREATE TABLE `dropougrana` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `dropouitem`
--

CREATE TABLE `dropouitem` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `duvida`
--

CREATE TABLE `duvida` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `editar`
--

CREATE TABLE `editar` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `editaroff`
--

CREATE TABLE `editaroff` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `empresas`
--

CREATE TABLE `empresas` (
  `empresa_id` int(11) NOT NULL,
  `empresa_entrada` varchar(38) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000	',
  `empresa_saida` varchar(38) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000	',
  `empresa_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `empresa_extorcao` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `empresa_nome` varchar(255) NOT NULL DEFAULT 'Nenhum',
  `empresa_interior` int(11) NOT NULL DEFAULT 0,
  `empresa_world` int(11) NOT NULL DEFAULT 0,
  `empresa_valor` int(11) NOT NULL DEFAULT 0,
  `empresa_comprada` int(11) NOT NULL DEFAULT 0,
  `empresa_level` int(11) NOT NULL DEFAULT 0,
  `empresa_valor_entrada` int(11) NOT NULL DEFAULT 0,
  `empresa_cofre` int(11) NOT NULL DEFAULT 0,
  `empresa_dias` int(11) NOT NULL DEFAULT 0,
  `empresa_data` int(11) NOT NULL DEFAULT 0,
  `empresa_valor_imposto` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `empresas`
--

INSERT INTO `empresas` (`empresa_id`, `empresa_entrada`, `empresa_saida`, `empresa_dono`, `empresa_extorcao`, `empresa_nome`, `empresa_interior`, `empresa_world`, `empresa_valor`, `empresa_comprada`, `empresa_level`, `empresa_valor_entrada`, `empresa_cofre`, `empresa_dias`, `empresa_data`, `empresa_valor_imposto`) VALUES
(0, '2556.888916, 2065.250732, 11.099520', '316.403290, -169.750290, 999.601013', 'Ninguem', 'Ninguem', 'Loja de Armas LV', 6, 0, 20000000, 0, 20, 500, 4000, 6, 9, 260000),
(1, '-2625.835938, 208.234589, 4.812500', '285.733795, -86.137901, 1001.522888', 'Ninguem', 'Ninguem', 'Loja de Armas SF', 4, 0, 15000000, 0, 20, 500, 3000, 6, 6, 195000),
(2, '1498.467407, -1580.516235, 13.549828', '-794.936218, 490.632385, 1376.195313', 'CunHa_', 'Ninguem', 'Restaurante', 1, 0, 15000000, 1, 25, 500, 2161723, 3, 4, 300000),
(3, '1352.441406, -1758.912109, 13.507812', '-27.272661, -58.260265, 1003.546875', 'TgJn_Staff', 'Ninguem', 'Mercado 24/7', 6, 10, 20000000, 1, 30, 444, 1182979, 4, 4, 300000),
(4, '1461.950073, -1022.933533, 23.833103', '2304.679688, -16.075377, 26.742188', 'Wz7_Staff', 'Ninguem', 'Banco', 0, 1, 10000000, 1, 100, 500, 169912, 5, 4, 100000),
(5, '1411.559326, -1699.526978, 13.539486', '1494.234863, 1303.581909, 1093.289063', 'CincoG', 'Ninguem', 'Centro de LicenÃƒÂ§as L', 3, 0, 15000000, 1, 30, 500, 1703938, 2, 4, 375000),
(6, '1368.993774, -1279.653931, 13.546875', '315.701904, -142.983994, 999.601624', 'Ninguem', 'Ninguem', 'Loja de Armas LS', 7, 0, 15000000, 0, 99, 500, 0, 2, 7, 930000),
(7, '1631.886963, -1172.930420, 24.084280', '834.665222, 7.383611, 1004.187012', 'Ninguem', 'Ninguem', 'LotÃƒÂ©rica LS', 3, 0, 20000000, 0, 50, 500, 11163, 3, 1, 400000),
(8, '2244.342285, -1665.554199, 15.476600', '207.679565, -111.266846, 1005.132813', 'Ninguem', 'Ninguem', 'Binco', 15, 0, 15000000, 0, 25, 500, 13500, 7, 28, 0),
(9, '-2026.665527, -101.822281, 35.164063', '-2029.719971, -119.550003, 1035.171875', 'Ninguem', 'Ninguem', 'Centro de LicenÃƒÂ§as S', 3, 0, 15000000, 0, 20, 500, 0, 0, 0, 50000),
(10, '2205.467041, 1433.066406, 11.054688', '-2158.695801, 643.140625, 1052.375000', 'Ninguem', 'Ninguem', 'LotÃƒÂ©rica LV', 1, 0, 15000000, 0, 20, 500, 4500, 0, 0, 50000),
(11, '-1882.809326, 866.210571, 35.171875', '161.490601, -96.388000, 1001.804688', 'Ninguem', 'Ninguem', 'ZIP San Fierro', 18, 0, 15000000, 0, 20, 500, 6500, 0, 0, 50000),
(12, '1328.118896, -1271.287598, 13.546875', '204.215240, -168.689636, 1000.523438', 'Ninguem', 'Ninguem', 'Loja de AcessÃƒÂ³rios', 14, 0, 15000000, 0, 20, 500, 15400, 6, 9, 75000),
(13, '-271.156311, 175.011566, 6.866190', '2301.034668, -1996.920898, -13.344400', 'NeedHvN', 'Ninguem', 'Mercado Clandestino', 26, 0, 15000000, 1, 75, 500, 19000, 5, 4, 150000),
(14, '1242.893799, -1816.324707, 13.417831', '2214.935303, -1150.482788, 1025.796875', 'Ninguem', 'Ninguem', 'Hotel Brasil', 15, 0, 15000000, 0, 99, 500, 107500, 4, 12, 225000),
(15, '1015.635681, -1358.028198, 14.449550', '377.100494, -193.270081, 1000.632813', 'Ninguem', 'Ninguem', 'McDonalds', 17, 0, 15000000, 0, 30, 500, 0, 7, 10, 0),
(16, '2292.246826, -1722.686035, 13.546875', '958.863464, 2102.655273, 1011.027893', 'Ninguem', 'Ninguem', 'Revendedora & Segurador', 1, 0, 15000000, 0, 50, 500, 0, 0, 1, 50000),
(17, '331.985504, -1337.517212, 14.507812', '1697.182007, -1380.166260, 3261.071289', 'Ninguem', 'Ninguem', 'ImÃƒÂ³biliaria', 10, 30, 15000000, 0, 50, 500, 3209075, 0, 28, 50000),
(18, '1833.884277, -1125.639648, 24.679688', '1602.239624, -1565.165649, 1484.675903', 'belphegor_Staff', 'Ninguem', 'ConcessionÃƒÂ¡ria', 23, 75, 20000000, 1, 50, 500, 9737593, 16, 4, 0),
(19, '-2580.225342, 310.075806, 5.179700', '-2158.695801, 643.140625, 1052.375000', 'Ninguem', 'Ninguem', 'LotÃƒÂ©rica SF', 1, 1, 15000000, 0, 20, 500, 1000, 0, 0, 50000),
(20, '-2172.595215, 679.938416, 55.161701', '620.037720, -71.052902, 997.992188', 'Ninguem', 'Ninguem', 'Corrida Ilegal', 2, 90, 15000000, 0, 100, 500, 0, 0, 0, 50000);

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipe_admins`
--

CREATE TABLE `equipe_admins` (
  `admin_id` int(11) NOT NULL,
  `admin_nome` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `admin_setadopor` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `admin_funcao` varchar(32) NOT NULL DEFAULT 'Nenhuma',
  `admin_level` int(11) NOT NULL DEFAULT 0,
  `admin_data` int(11) NOT NULL DEFAULT 0,
  `admin_ultimapromo` int(11) NOT NULL DEFAULT 0,
  `admin_att` int(11) NOT NULL DEFAULT 0,
  `admin_notas` int(11) NOT NULL DEFAULT 0,
  `admin_attsp` int(11) NOT NULL DEFAULT 0,
  `admin_notassp` int(11) NOT NULL DEFAULT 0,
  `admin_atttotal` int(11) NOT NULL DEFAULT 0,
  `admin_notatotal` int(11) NOT NULL DEFAULT 0,
  `admin_tempoafk` int(11) NOT NULL DEFAULT 0,
  `admin_tempojogo` int(11) NOT NULL DEFAULT 0,
  `admin_tempotrabalho` int(11) NOT NULL DEFAULT 0,
  `admin_interditado` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipe_gays`
--

CREATE TABLE `equipe_gays` (
  `gay_id` int(11) NOT NULL,
  `gay_nome` varchar(24) NOT NULL DEFAULT 'Ninguem'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipe_helpers`
--

CREATE TABLE `equipe_helpers` (
  `helper_id` int(11) NOT NULL,
  `helper_nome` varchar(24) NOT NULL DEFAULT 'Ninguem'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `equipe_helpers`
--

INSERT INTO `equipe_helpers` (`helper_id`, `helper_nome`) VALUES
(0, 'Ninguem'),
(1, 'Ninguem'),
(2, 'Ninguem'),
(3, 'Ninguem'),
(4, 'Ninguem'),
(5, 'Ninguem'),
(6, 'Ninguem');

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipe_locutores`
--

CREATE TABLE `equipe_locutores` (
  `locutor_id` int(11) NOT NULL,
  `locutor_nome` varchar(24) NOT NULL DEFAULT 'Ninguem'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipe_youtubers`
--

CREATE TABLE `equipe_youtubers` (
  `yt_id` int(11) NOT NULL,
  `yt_nome` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `yt_setadopor` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `yt_level` int(11) NOT NULL DEFAULT 0,
  `yt_data` int(11) NOT NULL DEFAULT 0,
  `yt_ultimapromo` int(11) NOT NULL DEFAULT 0,
  `yt_funcao` varchar(32) NOT NULL DEFAULT 'Nenhuma'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `errousenha`
--

CREATE TABLE `errousenha` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estatisticas`
--

CREATE TABLE `estatisticas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `familias`
--

CREATE TABLE `familias` (
  `familia_id` int(11) NOT NULL,
  `familia_nome` varchar(30) NOT NULL DEFAULT 'Nenhum',
  `familia_lider` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_sublider` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_spawn` varchar(50) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000	',
  `familia_interior` int(11) NOT NULL DEFAULT 0,
  `familia_world` int(11) NOT NULL DEFAULT 0,
  `familia_criada` int(11) NOT NULL DEFAULT 0,
  `familia_interior_modificado` int(11) NOT NULL DEFAULT 0,
  `familia_garagem` int(11) NOT NULL DEFAULT 0,
  `familia_entrada_garagem` varchar(128) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000, 0.00000000',
  `familia_dias` int(11) NOT NULL DEFAULT 0,
  `familia_data` int(11) NOT NULL DEFAULT 0,
  `familia_veiculo_1` varchar(200) NOT NULL DEFAULT '0, 0.000000, 0.000000, 0.000000, 0.000000, -1, -1, 0, 0',
  `familia_veiculo_2` varchar(200) NOT NULL DEFAULT '0, 0.000000, 0.000000, 0.000000, 0.000000, -1, -1, 0, 0',
  `familia_veiculo_3` varchar(200) NOT NULL DEFAULT '0, 0.000000, 0.000000, 0.000000, 0.000000, -1, -1, 0, 0',
  `familia_veiculo_4` varchar(200) NOT NULL DEFAULT '0, 0.000000, 0.000000, 0.000000, 0.000000, -1, -1, 0, 0',
  `familia_veiculo_5` varchar(200) NOT NULL DEFAULT '0, 0.000000, 0.000000, 0.000000, 0.000000, -1, -1, 0, 0',
  `familia_membro_1` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_2` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_3` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_4` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_5` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_6` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_7` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_8` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_9` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_10` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_11` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_12` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_13` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_14` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_15` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_16` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_17` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_18` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_19` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_20` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_21` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_22` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_23` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_24` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `familia_membro_25` varchar(24) NOT NULL DEFAULT 'Ninguem'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fazendas`
--

CREATE TABLE `fazendas` (
  `fazenda_id` int(11) NOT NULL,
  `fazenda_entrada` varchar(38) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000	',
  `fazenda_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `fazenda_extorcao` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `fazenda_nome` varchar(255) NOT NULL DEFAULT 'Nenhum',
  `fazenda_valor` int(11) NOT NULL DEFAULT 0,
  `fazenda_comprada` int(11) NOT NULL DEFAULT 0,
  `fazenda_level` int(11) NOT NULL DEFAULT 0,
  `fazenda_cofre` int(11) NOT NULL DEFAULT 0,
  `fazenda_dias` int(11) NOT NULL DEFAULT 0,
  `fazenda_data` int(11) NOT NULL DEFAULT 0,
  `fazenda_valor_imposto` int(11) NOT NULL DEFAULT 0,
  `fazenda_produtos` int(11) NOT NULL DEFAULT 0,
  `fazenda_maximo_produtos` int(11) NOT NULL DEFAULT 0,
  `fazenda_produtos_requeridos` int(11) NOT NULL DEFAULT 0,
  `fazenda_preco_produto` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `fazendas`
--

INSERT INTO `fazendas` (`fazenda_id`, `fazenda_entrada`, `fazenda_dono`, `fazenda_extorcao`, `fazenda_nome`, `fazenda_valor`, `fazenda_comprada`, `fazenda_level`, `fazenda_cofre`, `fazenda_dias`, `fazenda_data`, `fazenda_valor_imposto`, `fazenda_produtos`, `fazenda_maximo_produtos`, `fazenda_produtos_requeridos`, `fazenda_preco_produto`) VALUES
(31, '263.424225, 22.001047, 3.433196', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(32, '-582.699280, -1041.252808, 23.591061', 'Wz7_Staff', 'Wz7_Staff', 'Fazenda 32', 0, 1, 1, 3528037, 5, 4, 0, 98539527, 0, 0, 50),
(33, '215.863647, 14.556409, 2.570801', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(17, '2529.545654, 962.048828, 10.820312', 'NeedHvN', 'Ninguem', 'Farms trizon', 50000000, 1, 50, 10717273, 5, 4, 500000, 49350, 0, 861999, 1),
(18, '816.667358, 856.722107, 12.789062', 'Ninguem', 'Ninguem', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(19, '510.616364, 1116.078125, 14.938094', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(20, '300.728607, 1141.263184, 9.137486', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(21, '-11.686450, 974.922668, 19.802505', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(22, '1713.410034, 987.330688, 10.820312', 'FieL_HvN', '', 'Rede Phoenix  ReLiQuia', 50000000, 1, 99, 4844075, 37, 4, 0, 220307, 0, 662500, 2),
(23, '1054.819580, 2148.257568, 10.820312', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9999, 0, 0, 0),
(24, '1693.989014, 2208.914307, 11.069178', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9999, 0, 0, 0),
(25, '-1463.275024, 2628.609375, 55.835938', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(26, '-1427.136963, 2171.362549, 50.625000', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(27, '-858.049011, 1535.436157, 22.587044', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(28, '-314.094147, 1774.783813, 43.640625', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(29, '-19.180611, 1175.228638, 19.563381', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(30, '-5.600229, 67.824348, 3.117188', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(15, '1547.096558, 32.452053, 24.140625', 'IgorN_Exodus', 'Ninguem', 'Farm Brasil', 199999999, 1, 999, 15117868, 7, 4, 4000000, 51137, 0, 29496, 150),
(16, '-36.170265, 2350.517090, 24.302555', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(0, '-381.843140, -1438.918457, 25.726563', 'Ninguem', '', 'Fazenda 0', 0, 0, 99, 0, 0, 0, 0, 0, 0, 9883699, 1),
(1, '-407.695435, -1426.347900, 26.198872', 'General_Brasil', '', 'FAZENDA Rede Phoenix ', 90000000, 1, 99, 17005655, 26, 4, 0, 7967505, 0, 939099, 80),
(2, '-88.327072, -1212.233521, 2.890625', 'TNT_SUPREME', 'TNT_Elonmusk7', 'Fazenda do Gege', 50000000, 1, 99, 6405359, 2, 4, 2250000, 0, 0, 919999, 145),
(3, '-572.853088, -1498.412476, 9.576810', 'Bene_Exodus', 'Ninguem', 'Fazenda Exodus', 50000000, 1, 50, 9980415, 33, 4, 0, 23698, 0, 9984999, 5),
(4, '-266.408356, -2213.682373, 29.041954', 'belphegor_Staff', 'Ninguem', 'Goodman LTDA', 0, 1, 99, 10877122, 23, 4, 0, 983823, 0, 490353, 1),
(5, '-283.353638, -2174.679932, 28.666622', 'Ramon_Staff', '', 'Fazenda 5', 1, 1, 1, 3349253, 28, 4, 0, 583403, 0, 9130863, 90),
(6, '-588.918884, -1049.648560, 23.333057', 'CincoG', '', 'Antatics', 1, 1, 99, 18439577, 33, 4, 0, 161820, 0, 9560920, 20),
(7, '-595.021729, -1058.120361, 23.362549', 'bigsHvN', 'Ninguem', 'HeaveN FarMs LTDA', 1, 1, 1, 13241987, 10, 4, 0, 165684, 0, 9612500, 1),
(8, '-576.735291, -1032.321777, 23.816580', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(9, '-347.897644, -1046.355835, 59.812500', 'Ruan_WanteD', '', 'Fazenda 9', 50000000, 1, 50, 15970591, 32, 4, 0, 73567, 0, 9696464, 140),
(10, '-59.550751, 83.152420, 3.117188', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(11, '341.657806, 62.361115, 3.838059', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(12, '747.243225, 305.128235, 20.234375', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(13, '783.824829, 353.188049, 19.593750', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(14, '1461.465576, 341.665283, 18.953125', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 0, 0, 0, 0),
(34, '1352.103027, 348.462860, 20.500160', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9900, 0, 0, 0),
(35, '1227.827515, 181.566391, 20.409733', '', '', '', 50000000, 0, 99, 0, 0, 0, 0, 9800, 0, 0, 1),
(36, '-1432.012451, -1468.311035, 101.697632', 'Ninguem', 'Ninguem', 'USO PARA TESTES DO SIST', 50000000, 0, 99, 0, 7, 8, 0, 7900, 0, 100000, 9),
(37, '-1438.681152, -1544.792358, 102.257813', 'Ninguem', 'Ninguem', 'Fazenda Rede Phoenix  R', 50000000, 0, 99, 0, 36, 12, 0, 647, 0, 9999999, 10),
(38, '2811.118408, 1987.730835, 10.820312', 'Drey_Exodus', 'Ninguem', 'Elaine Te Amo', 50000000, 1, 50, 591, 9, 4, 500000, 0, 0, 9863999, 1),
(39, '-1060.857666, -1205.537476, 129.442917', 'Ninguem', '', 'Fazenda 39', 50000000, 0, 99, 2033481, 0, 0, 5600000, 0, 0, 9983499, 75);

-- --------------------------------------------------------

--
-- Estrutura para tabela `fixados`
--

CREATE TABLE `fixados` (
  `fixado_id` int(11) NOT NULL,
  `fixado_placa` varchar(10) NOT NULL DEFAULT 'XXX-0000',
  `fixado_posicao` varchar(256) NOT NULL DEFAULT '0.0000, 0.0000, 0.0000, 0.0000',
  `fixado_world` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `gmx`
--

CREATE TABLE `gmx` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `grafites`
--

CREATE TABLE `grafites` (
  `id` int(11) NOT NULL,
  `dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `vw` int(11) NOT NULL DEFAULT 0,
  `int` int(11) NOT NULL DEFAULT 0,
  `modelid` int(11) NOT NULL DEFAULT 0,
  `pos` varchar(256) NOT NULL DEFAULT '0.0000, 0.0000, 0.0000, 0.0000, 0.0000, 0.0000',
  `text` varchar(100) NOT NULL DEFAULT 'Seu nome',
  `materialsize` int(11) NOT NULL DEFAULT 13,
  `fontsize` int(11) NOT NULL DEFAULT 70,
  `bold` int(11) NOT NULL DEFAULT 1,
  `fontcolor` int(11) NOT NULL DEFAULT 255,
  `backcolor` int(11) NOT NULL DEFAULT 255,
  `textalignment` int(11) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `grana`
--

CREATE TABLE `grana` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardouacessorio`
--

CREATE TABLE `guardouacessorio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardoubau`
--

CREATE TABLE `guardoubau` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardougrafite`
--

CREATE TABLE `guardougrafite` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardouitembau`
--

CREATE TABLE `guardouitembau` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardouitemcasa`
--

CREATE TABLE `guardouitemcasa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardouobjeto`
--

CREATE TABLE `guardouobjeto` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `guardouportao`
--

CREATE TABLE `guardouportao` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `imobiliaria`
--

CREATE TABLE `imobiliaria` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `impostos`
--

CREATE TABLE `impostos` (
  `imposto_id` int(11) NOT NULL DEFAULT 0,
  `imposto_tipo` int(11) NOT NULL DEFAULT 0,
  `imposto_arrecadado` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `impostos`
--

INSERT INTO `impostos` (`imposto_id`, `imposto_tipo`, `imposto_arrecadado`) VALUES
(6, 1, 22155),
(5, 4, 42609),
(4, 2, 49249),
(0, 0, 18385278),
(3, 2, 4114),
(8, 0, 5274183),
(7, 4, 0),
(1, 0, 0),
(2, 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens`
--

CREATE TABLE `itens` (
  `item_id` int(11) NOT NULL DEFAULT 0,
  `item_nome` varchar(128) NOT NULL DEFAULT 'Nenhum'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens`
--

INSERT INTO `itens` (`item_id`, `item_nome`) VALUES
(321, 'Pau Roxo'),
(322, 'Pau'),
(323, 'Vibrador'),
(324, 'Vibrador Cinza'),
(325, 'Flores'),
(326, 'Bengala'),
(331, 'Soqueira'),
(333, 'Taco de Golf'),
(334, 'Cacetete'),
(335, 'Faca'),
(336, 'Taco de Baseball'),
(337, 'Pa'),
(338, 'Taco de Sinuca'),
(339, 'Katana'),
(341, 'Serra Eletrica'),
(342, 'Granada'),
(343, 'Grana de Fumaca'),
(344, 'Coquetel Molotov'),
(346, 'Pistola 9mm'),
(347, 'Pistola 9mm Silenciada'),
(348, 'Desert Eagle'),
(349, 'Shotgun'),
(350, 'Sawnoff Shotgun'),
(351, 'Combat Shotgun'),
(352, 'Micro SMG/Uzi'),
(353, 'MP5'),
(354, 'Charuto do Hax'),
(355, 'AK-47'),
(356, 'M4'),
(357, 'Espingarda'),
(358, 'Sniper'),
(359, 'RPG'),
(360, 'RPG Teleguiado'),
(361, 'Lanca Chamas'),
(362, 'Minigun'),
(363, 'C4'),
(364, 'Detonador'),
(365, 'Spray'),
(366, 'Extintor'),
(367, 'Camera'),
(368, 'Visao Nortuna'),
(369, 'Visao Termica'),
(370, 'Jetpack'),
(371, 'Paraquedas'),
(372, 'Tec-9'),
(902, 'Estrela'),
(954, 'Respawn Org'),
(1010, 'Nitro'),
(1073, 'Estepe'),
(1212, 'Dinheiro'),
(1234, 'Phone Sign'),
(1240, 'Coracao'),
(1252, 'CB'),
(1271, 'Bau de Itens'),
(1276, 'Ursinho da Hadassam'),
(1277, 'Memory Card'),
(1313, 'Caveira'),
(1314, 'Criar Familia'),
(1371, 'Hipopotamo'),
(1518, 'TV'),
(1550, 'Grana do planum'),
(1575, 'Crack'),
(1576, 'LSD'),
(1578, 'Maconha'),
(1579, 'Cocaina'),
(1608, 'Tubarao'),
(1609, 'Tartaruga'),
(1650, 'Galao de Gasolina'),
(1654, 'Dinamite'),
(1853, 'Ficha Bronze'),
(1854, 'Ficha Prata'),
(1855, 'Ficha Ouro'),
(1856, 'Ficha Platina'),
(1952, 'Nick Brilhoso'),
(1985, 'Saco de Box'),
(2034, 'Coldre'),
(2035, 'M4 de Enfeite'),
(2036, 'Sniper de Enfeite'),
(2045, 'Bastao'),
(2114, 'Bola de Basquete'),
(2203, 'Mudinha de Maconha'),
(2226, 'Radio Portatil'),
(2406, 'Prancha de Surf'),
(2484, 'Barquinho'),
(2499, 'Pipa'),
(2510, 'Aviaozinho'),
(2511, 'Aviaozinho'),
(2647, 'Coca-Cola'),
(2752, 'Grafite'),
(2768, 'Hamburguer'),
(2780, 'Fumaca'),
(2805, 'Saco de Carne'),
(2881, 'Pizza'),
(2912, 'Caixa Natal'),
(2966, 'Anuncio Personalizado'),
(2992, 'Anjo'),
(3014, 'Caixa de Equipamentos'),
(3016, 'Kit Socio Permanente'),
(3026, 'Mochila'),
(3461, 'Tocha'),
(3524, 'Caveira'),
(6865, 'Cabeca de Boi'),
(11704, 'Mascara DEMON'),
(11712, 'Cruz'),
(11745, 'Kit Tunning'),
(11746, 'Carro Brilhoso'),
(16442, 'Vaca'),
(16776, 'Galinha'),
(18295, 'Boina Verde'),
(18632, 'Vara de Pesca'),
(18633, 'Kit Reparo'),
(18638, 'Capacete de Pedreiro'),
(18643, 'Laser Vermelho'),
(18688, 'Fogo'),
(18693, 'Brilho Branco'),
(18708, 'Bolhas'),
(18717, 'Faiscas'),
(18728, 'Brilho Vermelho'),
(18729, 'Fumaca Verde'),
(18731, 'Gas'),
(18739, 'Fonte'),
(18740, 'Hidrante'),
(18749, 'Logo SAMP'),
(18875, 'Titulo Personalizado'),
(18923, 'Boina Azul'),
(18924, 'Boina Vermelha'),
(18941, 'Bone pra traz preto'),
(18942, 'Bone pra traz cinza'),
(18943, 'Bone pra traz verde'),
(18967, 'Chapeu Preto'),
(19036, 'Mascara do Jason Branca'),
(19037, 'Mascara do Jason Vermelha'),
(19038, 'Mascara do Jason Verde'),
(19054, 'Caixa BRONZE'),
(19055, 'Caixa PRATA'),
(19056, 'Caixa OURO'),
(19057, 'Caixa PLATINA'),
(19058, 'Caixa RP'),
(19065, 'Gorro'),
(19078, 'Arara'),
(19080, 'Laser Azul'),
(19081, 'Laser Rosa'),
(19082, 'Laser Laranja'),
(19083, 'Laser Verde'),
(19084, 'Laser Amarelo'),
(19085, 'Tapa Olho'),
(19086, 'Vibrador'),
(19119, 'Chapeu Azul'),
(19133, 'Seta Vermelha'),
(19141, 'Capacete COP'),
(19142, 'Colete COP'),
(19161, 'Bone COP Preto'),
(19273, 'Decodificador'),
(19314, 'Chifre'),
(19315, 'Veado'),
(19317, 'Guitarra Baixo'),
(19318, 'Guitarra Branca'),
(19319, 'Guitarra Preta'),
(19320, 'Abobora'),
(19421, 'iPad'),
(19472, 'Mascara de Gas'),
(19515, 'Colete Branco'),
(19527, 'Caldeirao'),
(19528, 'Chapeu de Bruxa'),
(19553, 'Chapeu do zBicudin'),
(19555, 'Luva'),
(19557, 'Mascara de Puta'),
(19562, 'Cereal'),
(19570, 'Leite'),
(19575, 'Maca'),
(19578, 'Banana'),
(19583, 'Baioneta'),
(19584, 'Panela'),
(19590, 'Espada de Samurai'),
(19605, 'Luz Vermelha'),
(19606, 'Luz Verde'),
(19607, 'Luz Azul'),
(19610, 'Microfone'),
(19620, 'Sirene'),
(19631, 'Marreta'),
(19632, 'Fogueira'),
(19654, 'Maleta'),
(19773, 'Cigarro'),
(19801, 'Touca Ninja'),
(19820, 'Pinga'),
(19878, 'Skate'),
(19893, 'Notebook Aberto'),
(19894, 'Notebook Fechado'),
(19904, 'Colete Operario'),
(19914, 'Bastao'),
(19918, 'Caixa Halloween'),
(19941, 'Respeito'),
(19942, 'Radin'),
(19966, 'Placa do Fagner');

-- --------------------------------------------------------

--
-- Estrutura para tabela `juntouitem`
--

CREATE TABLE `juntouitem` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `kick`
--

CREATE TABLE `kick` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lider`
--

CREATE TABLE `lider` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lideres`
--

CREATE TABLE `lideres` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lideresfamilias`
--

CREATE TABLE `lideresfamilias` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `log_trade`
--

CREATE TABLE `log_trade` (
  `trade_id` int(11) NOT NULL,
  `trade_timestamp` int(11) NOT NULL DEFAULT 0,
  `trade_data` varchar(23) NOT NULL DEFAULT '00/00/0000 As 00:00:00',
  `trade_vendedor` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `trade_comprador` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `dinheiro_vendedor` int(11) NOT NULL DEFAULT 0,
  `moedas_vendedor` int(11) NOT NULL DEFAULT 0,
  `ouros_vendedor` int(11) NOT NULL DEFAULT 0,
  `dinheiro_comprador` int(11) NOT NULL DEFAULT 0,
  `moedas_comprador` int(11) NOT NULL DEFAULT 0,
  `ouros_comprador` int(11) NOT NULL DEFAULT 0,
  `inv_slot_vendedor` varchar(27) NOT NULL DEFAULT '19479, 19479, 19479, 19479',
  `inv_unit_vendedor` varchar(51) NOT NULL DEFAULT '0, 0, 0, 0',
  `inv_slot_comprador` varchar(27) NOT NULL DEFAULT '19479, 19479, 19479, 19479',
  `inv_unit_comprador` varchar(51) NOT NULL DEFAULT '0, 0, 0, 0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `loja`
--

CREATE TABLE `loja` (
  `loja_id` int(11) NOT NULL,
  `loja_item` int(11) NOT NULL DEFAULT 19479,
  `loja_unidades` int(11) NOT NULL DEFAULT 0,
  `loja_moedas` int(11) NOT NULL DEFAULT 0,
  `loja_dinheiro` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `loja_free`
--

CREATE TABLE `loja_free` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lojaobjeto`
--

CREATE TABLE `lojaobjeto` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `loja_vip`
--

CREATE TABLE `loja_vip` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `maconhas`
--

CREATE TABLE `maconhas` (
  `maconha_id` int(11) NOT NULL,
  `maconha_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `maconha_pos` varchar(50) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000',
  `maconha_gramas` int(11) NOT NULL DEFAULT 0,
  `maconha_interior` int(11) NOT NULL DEFAULT 0,
  `maconha_virtualworld` int(11) NOT NULL DEFAULT 0,
  `maconha_data` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `mapas`
--

CREATE TABLE `mapas` (
  `mapa_id` int(11) NOT NULL,
  `mapa_status` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `mapas`
--

INSERT INTO `mapas` (`mapa_id`, `mapa_status`) VALUES
(0, 0),
(1, 0),
(2, 1),
(3, 0),
(4, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `meavalie`
--

CREATE TABLE `meavalie` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `moedas`
--

CREATE TABLE `moedas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `moedasagendadas`
--

CREATE TABLE `moedasagendadas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `moveis`
--

CREATE TABLE `moveis` (
  `movel_id` int(11) NOT NULL,
  `casa_id` int(11) NOT NULL DEFAULT -1,
  `model_id` int(11) NOT NULL DEFAULT 0,
  `model_pos` varchar(44) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000',
  `model_rot` varchar(44) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `moveuitem`
--

CREATE TABLE `moveuitem` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `name`
--

CREATE TABLE `name` (
  `name_id` int(11) NOT NULL,
  `name_nome` varchar(128) NOT NULL DEFAULT 'Nenhum'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `name`
--

INSERT INTO `name` (`name_id`, `name_nome`) VALUES
(0, 'Rede Phoenix  RPG [Android/PC]'),
(1, 'Rede Phoenix  RPG | Vagas Li?deres'),
(2, 'Rede Phoenix  RPG | Vagas Administracao'),
(3, 'Rede Phoenix  RPG | [PT/BR]'),
(4, 'Nenhum');

-- --------------------------------------------------------

--
-- Estrutura para tabela `nick`
--

CREATE TABLE `nick` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) NOT NULL,
  `remetente` varchar(24) NOT NULL,
  `mensagem` varchar(200) NOT NULL,
  `data` datetime NOT NULL DEFAULT current_timestamp(),
  `lida` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `notificacoes`
--

INSERT INTO `notificacoes` (`id`, `nick`, `remetente`, `mensagem`, `data`, `lida`) VALUES
(1372, 'wh0rty', 'RP Informa', 'Seja Bem Vindo(a) ao servidor, caso tenha duvidas digite: /faq ou /atendimento.', '2025-07-03 18:21:12', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `numeropersonalizado`
--

CREATE TABLE `numeropersonalizado` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `objetos`
--

CREATE TABLE `objetos` (
  `objeto_id` int(11) NOT NULL,
  `objeto_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `objeto_model` int(11) NOT NULL DEFAULT 0,
  `objeto_pos` varchar(128) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000',
  `objeto_rot` varchar(128) NOT NULL DEFAULT '0.00000000, 0.00000000, 0.00000000',
  `objeto_interior` int(11) NOT NULL DEFAULT 0,
  `objeto_virtualworld` int(11) NOT NULL DEFAULT 0,
  `objeto_texto` int(11) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `old`
--

CREATE TABLE `old` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `organizacoes`
--

CREATE TABLE `organizacoes` (
  `org_id` int(11) NOT NULL,
  `org_dinheiro` int(11) NOT NULL DEFAULT 0,
  `org_materiais` int(11) NOT NULL DEFAULT 0,
  `org_maconha` int(11) NOT NULL DEFAULT 0,
  `org_cocaina` int(11) NOT NULL DEFAULT 0,
  `org_crack` int(11) NOT NULL DEFAULT 0,
  `org_lsd` int(11) NOT NULL DEFAULT 0,
  `org_salario` varchar(55) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0',
  `org_vip_dias` int(11) NOT NULL DEFAULT 0,
  `org_vip_data` int(11) NOT NULL DEFAULT 0,
  `org_desativada` tinyint(1) NOT NULL DEFAULT 1,
  `org_responsavel` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_admissao` int(11) NOT NULL DEFAULT 0,
  `org_pontos` int(11) NOT NULL DEFAULT 0,
  `org_vendas` int(11) NOT NULL DEFAULT 0,
  `org_lider` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_sublider` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_sublider2` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_0` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_1` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_2` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_3` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_4` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_5` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_6` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_7` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_8` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_9` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_10` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_11` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_12` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_13` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_14` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_15` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_16` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_17` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_18` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_19` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_20` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_21` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_22` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_23` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_24` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_25` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_26` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_27` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_28` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_29` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_30` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_31` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_32` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_33` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_34` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_35` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_36` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_37` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_38` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `org_membro_39` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `ul_lider` int(11) NOT NULL DEFAULT 0,
  `ul_sublider` int(11) NOT NULL DEFAULT 0,
  `ul_sublider2` int(11) NOT NULL DEFAULT 0,
  `ul_membro_0` int(11) NOT NULL DEFAULT 0,
  `ul_membro_1` int(11) NOT NULL DEFAULT 0,
  `ul_membro_2` int(11) NOT NULL DEFAULT 0,
  `ul_membro_3` int(11) NOT NULL DEFAULT 0,
  `ul_membro_4` int(11) NOT NULL DEFAULT 0,
  `ul_membro_5` int(11) NOT NULL DEFAULT 0,
  `ul_membro_6` int(11) NOT NULL DEFAULT 0,
  `ul_membro_7` int(11) NOT NULL DEFAULT 0,
  `ul_membro_8` int(11) NOT NULL DEFAULT 0,
  `ul_membro_9` int(11) NOT NULL DEFAULT 0,
  `ul_membro_10` int(11) NOT NULL DEFAULT 0,
  `ul_membro_11` int(11) NOT NULL DEFAULT 0,
  `ul_membro_12` int(11) NOT NULL DEFAULT 0,
  `ul_membro_13` int(11) NOT NULL DEFAULT 0,
  `ul_membro_14` int(11) NOT NULL DEFAULT 0,
  `ul_membro_15` int(11) NOT NULL DEFAULT 0,
  `ul_membro_16` int(11) NOT NULL DEFAULT 0,
  `ul_membro_17` int(11) NOT NULL DEFAULT 0,
  `ul_membro_18` int(11) NOT NULL DEFAULT 0,
  `ul_membro_19` int(11) NOT NULL DEFAULT 0,
  `ul_membro_20` int(11) NOT NULL DEFAULT 0,
  `ul_membro_21` int(11) NOT NULL DEFAULT 0,
  `ul_membro_22` int(11) NOT NULL DEFAULT 0,
  `ul_membro_23` int(11) NOT NULL DEFAULT 0,
  `ul_membro_24` int(11) NOT NULL DEFAULT 0,
  `ul_membro_25` int(11) NOT NULL DEFAULT 0,
  `ul_membro_26` int(11) NOT NULL DEFAULT 0,
  `ul_membro_27` int(11) NOT NULL DEFAULT 0,
  `ul_membro_28` int(11) NOT NULL DEFAULT 0,
  `ul_membro_29` int(11) NOT NULL DEFAULT 0,
  `ul_membro_30` int(11) NOT NULL DEFAULT 0,
  `ul_membro_31` int(11) NOT NULL DEFAULT 0,
  `ul_membro_32` int(11) NOT NULL DEFAULT 0,
  `ul_membro_33` int(11) NOT NULL DEFAULT 0,
  `ul_membro_34` int(11) NOT NULL DEFAULT 0,
  `ul_membro_35` int(11) NOT NULL DEFAULT 0,
  `ul_membro_36` int(11) NOT NULL DEFAULT 0,
  `ul_membro_37` int(11) NOT NULL DEFAULT 0,
  `ul_membro_38` int(11) NOT NULL DEFAULT 0,
  `ul_membro_39` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `organizacoes`
--

INSERT INTO `organizacoes` (`org_id`, `org_dinheiro`, `org_materiais`, `org_maconha`, `org_cocaina`, `org_crack`, `org_lsd`, `org_salario`, `org_vip_dias`, `org_vip_data`, `org_desativada`, `org_responsavel`, `org_admissao`, `org_pontos`, `org_vendas`, `org_lider`, `org_sublider`, `org_sublider2`, `org_membro_0`, `org_membro_1`, `org_membro_2`, `org_membro_3`, `org_membro_4`, `org_membro_5`, `org_membro_6`, `org_membro_7`, `org_membro_8`, `org_membro_9`, `org_membro_10`, `org_membro_11`, `org_membro_12`, `org_membro_13`, `org_membro_14`, `org_membro_15`, `org_membro_16`, `org_membro_17`, `org_membro_18`, `org_membro_19`, `org_membro_20`, `org_membro_21`, `org_membro_22`, `org_membro_23`, `org_membro_24`, `org_membro_25`, `org_membro_26`, `org_membro_27`, `org_membro_28`, `org_membro_29`, `org_membro_30`, `org_membro_31`, `org_membro_32`, `org_membro_33`, `org_membro_34`, `org_membro_35`, `org_membro_36`, `org_membro_37`, `org_membro_38`, `org_membro_39`, `ul_lider`, `ul_sublider`, `ul_sublider2`, `ul_membro_0`, `ul_membro_1`, `ul_membro_2`, `ul_membro_3`, `ul_membro_4`, `ul_membro_5`, `ul_membro_6`, `ul_membro_7`, `ul_membro_8`, `ul_membro_9`, `ul_membro_10`, `ul_membro_11`, `ul_membro_12`, `ul_membro_13`, `ul_membro_14`, `ul_membro_15`, `ul_membro_16`, `ul_membro_17`, `ul_membro_18`, `ul_membro_19`, `ul_membro_20`, `ul_membro_21`, `ul_membro_22`, `ul_membro_23`, `ul_membro_24`, `ul_membro_25`, `ul_membro_26`, `ul_membro_27`, `ul_membro_28`, `ul_membro_29`, `ul_membro_30`, `ul_membro_31`, `ul_membro_32`, `ul_membro_33`, `ul_membro_34`, `ul_membro_35`, `ul_membro_36`, `ul_membro_37`, `ul_membro_38`, `ul_membro_39`) VALUES
(1, 80340, 0, 0, 0, 0, 0, '5000, 5000, 10000, 15000, 25000, 25000, 100000', 30, 6, 1, 'clzinnhuh_Staff', 1730909295, 0, 0, 'ySixxSoares', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1731175095, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(2, 24060, 0, 0, 0, 0, 0, '0, 600, 700, 800, 900, 1000, 0', 31, 22, 1, 'clzinnhuh_Staff', 1730853179, 0, 0, 'Longlegs29', 'Ninguem', 'Ninguem', 'tery29', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1731278286, 0, 0, 1730946626, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(3, 0, 0, 0, 0, 0, 0, '20000, 25000, 30000, 40000, 70000, 70000, 100000', 0, 0, 1, 'Ninguem', 0, 0, 1, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(4, 8144318, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 31, 9, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(5, 15365, 22680, 0, 0, 0, 0, '15000, 20000, 25000, 30000, 45000, 45000, 50000', 19, 17, 1, 'WateR_Brasil', 1730761344, 0, 0, 'Cearense', 'Ninguem', 'Ninguem', 'Dasw', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1731288905, 0, 0, 1731295141, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(6, 0, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 16692189, 0, 0, 0, 0, 0, '15000, 20000, 30000, 40000, 90000, 90000, 100000', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(8, 22096137, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 100000', 31, 31, 1, 'Ninguem', 0, 0, 4, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(9, 1462412, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(10, 0, 0, 0, 0, 0, 0, '30000, 50000, 60000, 70000, 90000, 90000, 100000', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(11, 3624112, 1997348, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(12, 10016133, 4670571, 0, 0, 0, 0, '20000, 30000, 40000, 50000, 70000, 70000, 100000', 29, 7, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(13, 66100, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 1, 3, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(14, 6381747, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(15, 10500, 0, 0, 0, 0, 0, '10000, 15000, 20000, 25000, 30000, 30000, 35000', 21, 14, 1, 'clzinnhuh_Staff', 1731197777, 0, 2, 'winner00', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1731201980, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(16, 3696121, 2040390, 0, 0, 0, 0, '20000, 30000, 40000, 50000, 60000, 80000, 100000', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(17, 46140, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 30, 28, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, 0, 0, 0, 0, 0, 0, '1000, 0, 0, 0, 0, 0, 0', 0, 0, 1, 'Ramon_Staff', 1731168972, 0, 0, 'TNT_SUPREME', 'TNT_WILLIAN88', 'TNT_Toddy', 'TNT_100Nome', 'TNT_Martins', 'Brennin', 'Shotzzin_xP', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1731270479, 1729906832, 1730857659, 1729905842, 1729647174, 1730932180, 1730932098, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, 1960496, 8254, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 0, 0, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, 2428156, 9906, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 31, 14, 1, 'clzinnhuh_Staff', 1731173656, 0, 34, 'Batman', 'ROBIN', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1731271691, 1731269841, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, 5999541, 11513, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 30, 30, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, 24055846, 31098, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0', 31, 1, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, 18308256, 122272, 0, 0, 0, 21976, '20000, 25000, 30000, 35000, 50000, 50000, 100000', 16, 20, 1, 'Ninguem', 0, 0, 218, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, 117741342, 641825, 0, 0, 0, 0, '10000, 20000, 30000, 40000, 50000, 50000, 100000', 18, 17, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(25, 495480, 9976, 0, 0, 0, 0, '5000, 10000, 15000, 20000, 0, 0, 0', 8, 31, 1, 'Ninguem', 0, 0, 0, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(26, 79359939, 0, 0, 0, 0, 0, '20000, 30000, 40000, 50000, 60000, 80000, 100000', 18, 15, 1, 'WateR_Staff', 1729033843, 1, 0, 'i2k', 'Ninguem', 'Ninguem', 'Popeye', '7Bala_XtReM', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 1730600113, 0, 0, 1730920698, 1729040225, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `org_blacklist`
--

CREATE TABLE `org_blacklist` (
  `bl_org_id` int(11) NOT NULL,
  `bl_nick_0` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_1` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_2` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_3` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_4` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_5` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_6` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_7` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_8` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_9` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_10` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_11` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_12` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_13` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_14` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_15` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_16` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_17` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_18` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_19` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_20` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_21` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_22` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_23` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_24` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_25` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_26` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_27` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_28` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_29` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_30` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_31` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_32` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_33` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_34` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_35` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_36` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_37` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_38` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_nick_39` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `bl_motivo_0` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_1` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_2` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_3` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_4` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_5` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_6` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_7` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_8` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_9` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_10` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_11` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_12` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_13` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_14` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_15` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_16` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_17` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_18` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_19` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_20` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_21` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_22` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_23` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_24` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_25` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_26` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_27` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_28` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_29` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_30` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_31` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_32` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_33` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_34` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_35` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_36` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_37` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_38` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_motivo_39` varchar(24) NOT NULL DEFAULT 'Nenhum',
  `bl_responsavel_0` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_1` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_2` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_3` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_4` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_5` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_6` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_7` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_8` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_9` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_10` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_11` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_12` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_13` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_14` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_15` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_16` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_17` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_18` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_19` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_20` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_21` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_22` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_23` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_24` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_25` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_26` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_27` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_28` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_29` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_30` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_31` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_32` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_33` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_34` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_35` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_36` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_37` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_38` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00',
  `bl_responsavel_39` varchar(50) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `org_blacklist`
--

INSERT INTO `org_blacklist` (`bl_org_id`, `bl_nick_0`, `bl_nick_1`, `bl_nick_2`, `bl_nick_3`, `bl_nick_4`, `bl_nick_5`, `bl_nick_6`, `bl_nick_7`, `bl_nick_8`, `bl_nick_9`, `bl_nick_10`, `bl_nick_11`, `bl_nick_12`, `bl_nick_13`, `bl_nick_14`, `bl_nick_15`, `bl_nick_16`, `bl_nick_17`, `bl_nick_18`, `bl_nick_19`, `bl_nick_20`, `bl_nick_21`, `bl_nick_22`, `bl_nick_23`, `bl_nick_24`, `bl_nick_25`, `bl_nick_26`, `bl_nick_27`, `bl_nick_28`, `bl_nick_29`, `bl_nick_30`, `bl_nick_31`, `bl_nick_32`, `bl_nick_33`, `bl_nick_34`, `bl_nick_35`, `bl_nick_36`, `bl_nick_37`, `bl_nick_38`, `bl_nick_39`, `bl_motivo_0`, `bl_motivo_1`, `bl_motivo_2`, `bl_motivo_3`, `bl_motivo_4`, `bl_motivo_5`, `bl_motivo_6`, `bl_motivo_7`, `bl_motivo_8`, `bl_motivo_9`, `bl_motivo_10`, `bl_motivo_11`, `bl_motivo_12`, `bl_motivo_13`, `bl_motivo_14`, `bl_motivo_15`, `bl_motivo_16`, `bl_motivo_17`, `bl_motivo_18`, `bl_motivo_19`, `bl_motivo_20`, `bl_motivo_21`, `bl_motivo_22`, `bl_motivo_23`, `bl_motivo_24`, `bl_motivo_25`, `bl_motivo_26`, `bl_motivo_27`, `bl_motivo_28`, `bl_motivo_29`, `bl_motivo_30`, `bl_motivo_31`, `bl_motivo_32`, `bl_motivo_33`, `bl_motivo_34`, `bl_motivo_35`, `bl_motivo_36`, `bl_motivo_37`, `bl_motivo_38`, `bl_motivo_39`, `bl_responsavel_0`, `bl_responsavel_1`, `bl_responsavel_2`, `bl_responsavel_3`, `bl_responsavel_4`, `bl_responsavel_5`, `bl_responsavel_6`, `bl_responsavel_7`, `bl_responsavel_8`, `bl_responsavel_9`, `bl_responsavel_10`, `bl_responsavel_11`, `bl_responsavel_12`, `bl_responsavel_13`, `bl_responsavel_14`, `bl_responsavel_15`, `bl_responsavel_16`, `bl_responsavel_17`, `bl_responsavel_18`, `bl_responsavel_19`, `bl_responsavel_20`, `bl_responsavel_21`, `bl_responsavel_22`, `bl_responsavel_23`, `bl_responsavel_24`, `bl_responsavel_25`, `bl_responsavel_26`, `bl_responsavel_27`, `bl_responsavel_28`, `bl_responsavel_29`, `bl_responsavel_30`, `bl_responsavel_31`, `bl_responsavel_32`, `bl_responsavel_33`, `bl_responsavel_34`, `bl_responsavel_35`, `bl_responsavel_36`, `bl_responsavel_37`, `bl_responsavel_38`, `bl_responsavel_39`) VALUES
(1, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(2, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(3, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(4, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(5, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(6, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(7, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(8, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(9, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(10, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(11, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(12, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(13, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(14, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(15, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(16, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(17, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(18, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(19, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(20, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(21, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00');
INSERT INTO `org_blacklist` (`bl_org_id`, `bl_nick_0`, `bl_nick_1`, `bl_nick_2`, `bl_nick_3`, `bl_nick_4`, `bl_nick_5`, `bl_nick_6`, `bl_nick_7`, `bl_nick_8`, `bl_nick_9`, `bl_nick_10`, `bl_nick_11`, `bl_nick_12`, `bl_nick_13`, `bl_nick_14`, `bl_nick_15`, `bl_nick_16`, `bl_nick_17`, `bl_nick_18`, `bl_nick_19`, `bl_nick_20`, `bl_nick_21`, `bl_nick_22`, `bl_nick_23`, `bl_nick_24`, `bl_nick_25`, `bl_nick_26`, `bl_nick_27`, `bl_nick_28`, `bl_nick_29`, `bl_nick_30`, `bl_nick_31`, `bl_nick_32`, `bl_nick_33`, `bl_nick_34`, `bl_nick_35`, `bl_nick_36`, `bl_nick_37`, `bl_nick_38`, `bl_nick_39`, `bl_motivo_0`, `bl_motivo_1`, `bl_motivo_2`, `bl_motivo_3`, `bl_motivo_4`, `bl_motivo_5`, `bl_motivo_6`, `bl_motivo_7`, `bl_motivo_8`, `bl_motivo_9`, `bl_motivo_10`, `bl_motivo_11`, `bl_motivo_12`, `bl_motivo_13`, `bl_motivo_14`, `bl_motivo_15`, `bl_motivo_16`, `bl_motivo_17`, `bl_motivo_18`, `bl_motivo_19`, `bl_motivo_20`, `bl_motivo_21`, `bl_motivo_22`, `bl_motivo_23`, `bl_motivo_24`, `bl_motivo_25`, `bl_motivo_26`, `bl_motivo_27`, `bl_motivo_28`, `bl_motivo_29`, `bl_motivo_30`, `bl_motivo_31`, `bl_motivo_32`, `bl_motivo_33`, `bl_motivo_34`, `bl_motivo_35`, `bl_motivo_36`, `bl_motivo_37`, `bl_motivo_38`, `bl_motivo_39`, `bl_responsavel_0`, `bl_responsavel_1`, `bl_responsavel_2`, `bl_responsavel_3`, `bl_responsavel_4`, `bl_responsavel_5`, `bl_responsavel_6`, `bl_responsavel_7`, `bl_responsavel_8`, `bl_responsavel_9`, `bl_responsavel_10`, `bl_responsavel_11`, `bl_responsavel_12`, `bl_responsavel_13`, `bl_responsavel_14`, `bl_responsavel_15`, `bl_responsavel_16`, `bl_responsavel_17`, `bl_responsavel_18`, `bl_responsavel_19`, `bl_responsavel_20`, `bl_responsavel_21`, `bl_responsavel_22`, `bl_responsavel_23`, `bl_responsavel_24`, `bl_responsavel_25`, `bl_responsavel_26`, `bl_responsavel_27`, `bl_responsavel_28`, `bl_responsavel_29`, `bl_responsavel_30`, `bl_responsavel_31`, `bl_responsavel_32`, `bl_responsavel_33`, `bl_responsavel_34`, `bl_responsavel_35`, `bl_responsavel_36`, `bl_responsavel_37`, `bl_responsavel_38`, `bl_responsavel_39`) VALUES
(22, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Vaquero_WalKer, 30/09/2024 As 14:09:06', 'Vaquero_WalKer, 30/09/2024 As 14:12:22', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(23, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(24, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(25, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00'),
(26, 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Ninguem', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Nenhum', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'i2k, 28/10/2024 As 12:39:02', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00', 'Ninguem, 00/00/0000 As 00:00:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `ouros`
--

CREATE TABLE `ouros` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `outros`
--

CREATE TABLE `outros` (
  `estatisticas_acessos` int(11) NOT NULL DEFAULT 0,
  `estatisticas_registro` int(11) NOT NULL DEFAULT 0,
  `estatisticas_recorde` int(11) NOT NULL DEFAULT 0,
  `casarao` int(11) NOT NULL DEFAULT 0,
  `morro` int(11) NOT NULL DEFAULT 0,
  `maximo_ip` int(11) NOT NULL DEFAULT 0,
  `distancia_titulo` float NOT NULL DEFAULT 45,
  `horario_transporte_cf` int(11) NOT NULL DEFAULT 0,
  `dinheiro_carro_forte` int(11) NOT NULL DEFAULT 0,
  `dono_fabrica` int(11) NOT NULL DEFAULT 0,
  `tempo_fabrica` int(11) NOT NULL DEFAULT 0,
  `veiculo_loja_vip_id` int(11) NOT NULL DEFAULT 400,
  `veiculo_loja_vip_preco` int(11) NOT NULL DEFAULT 500000,
  `item_caixaRP` int(11) NOT NULL DEFAULT 1,
  `status_caixaouro` int(11) NOT NULL DEFAULT 0,
  `link_radio` varchar(128) NOT NULL DEFAULT 'http://stream.zeno.fm/8u5mfd67vv8uv',
  `limite_evento` int(11) NOT NULL DEFAULT 0,
  `senha_administracao` varchar(128) NOT NULL DEFAULT 'rpstaff2020',
  `reset_semanal` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `outros`
--

INSERT INTO `outros` (`estatisticas_acessos`, `estatisticas_registro`, `estatisticas_recorde`, `casarao`, `morro`, `maximo_ip`, `distancia_titulo`, `horario_transporte_cf`, `dinheiro_carro_forte`, `dono_fabrica`, `tempo_fabrica`, `veiculo_loja_vip_id`, `veiculo_loja_vip_preco`, `item_caixaRP`, `status_caixaouro`, `link_radio`, `limite_evento`, `senha_administracao`, `reset_semanal`) VALUES
(2, 0, 1, 0, 0, 20, 45, 1696310334, 547004682, 5, 1730771173, 402, 250000, 19142, 0, 'http://srv8.ipstm.net:7028/;?type=http&nocache=1', 50, 'BRGG@', 1751577612);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pagamentos`
--

CREATE TABLE `pagamentos` (
  `id` int(11) NOT NULL,
  `nick` varchar(24) NOT NULL,
  `object` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `particularadmin`
--

CREATE TABLE `particularadmin` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pegoucaixa`
--

CREATE TABLE `pegoucaixa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pegouitem`
--

CREATE TABLE `pegouitem` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `performance_metrics`
--

CREATE TABLE `performance_metrics` (
  `id` int(11) NOT NULL,
  `metric_name` varchar(50) DEFAULT NULL,
  `metric_value` float DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pichacoes`
--

CREATE TABLE `pichacoes` (
  `pichacao_id` int(11) NOT NULL,
  `pichacao_org` int(11) NOT NULL DEFAULT 0,
  `pichacao_pichador` varchar(24) NOT NULL DEFAULT 'Ninguem'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `players`
--

CREATE TABLE `players` (
  `ID` int(11) NOT NULL,
  `Nick` varchar(24) NOT NULL,
  `Senha` varchar(255) NOT NULL,
  `IP` varchar(30) NOT NULL,
  `Serial` varchar(300) NOT NULL,
  `Since` int(11) DEFAULT 0,
  `LastLogin` int(11) NOT NULL DEFAULT 0,
  `Moedas` int(11) DEFAULT 0,
  `ReceberMoedas` int(11) DEFAULT 0,
  `Conta` int(11) DEFAULT 0,
  `Ouros` int(11) DEFAULT 0,
  `Dinheiro` int(11) DEFAULT 0,
  `DinheiroSujo` int(11) DEFAULT 0,
  `Level` int(11) DEFAULT 2,
  `Respeitos` int(11) DEFAULT 0,
  `Admin` int(11) DEFAULT 0,
  `Helper` int(11) DEFAULT 0,
  `Avaliacoes` int(11) DEFAULT 0,
  `Atendimentos` int(11) DEFAULT 0,
  `VIP` int(11) DEFAULT 0,
  `Socio` int(11) DEFAULT 0,
  `DiaVIP` int(11) DEFAULT 0,
  `HorasJogadas` int(11) DEFAULT 0,
  `PontosCaixa` int(11) DEFAULT 0,
  `FamiliaID` int(11) DEFAULT -1,
  `FamiliaLeader` int(11) DEFAULT -1,
  `FamiliaSubLeader` int(11) DEFAULT -1,
  `MudarNick` int(11) DEFAULT 0,
  `Sexo` int(11) DEFAULT 0,
  `Crimes` int(11) DEFAULT 0,
  `WantedLevel` int(11) DEFAULT 0,
  `JailedLevel` int(11) DEFAULT 0,
  `Kills` int(11) DEFAULT 0,
  `Deaths` int(11) DEFAULT 0,
  `AgendaT` int(11) DEFAULT 0,
  `Bilhete` int(11) DEFAULT 0,
  `Emprego` int(11) DEFAULT 0,
  `Salario` int(11) DEFAULT 0,
  `DeslogandoSocio` int(11) DEFAULT 0,
  `DeslogandoEnforcer` int(11) DEFAULT 0,
  `DeslogouNoTiroteio` int(11) DEFAULT 0,
  `DeslogouInvasao` int(11) DEFAULT 0,
  `Contrato` int(11) DEFAULT 0,
  `ContratoOrganizacao` int(11) DEFAULT 0,
  `Preso` int(11) DEFAULT 0,
  `TempoCadeia` int(11) DEFAULT 0,
  `RespJailed` varchar(24) DEFAULT 'Ninguem',
  `MotivoJailed` varchar(64) DEFAULT 'Nenhum',
  `BlockArmas` int(11) DEFAULT 0,
  `BloqueadoChatDuvida` int(11) DEFAULT 0,
  `Materiais` int(11) DEFAULT 0,
  `sMats` int(11) DEFAULT 0,
  `Lider` int(11) DEFAULT 0,
  `Membro` int(11) DEFAULT 0,
  `Team` int(11) DEFAULT 0,
  `Cargo` int(11) DEFAULT 0,
  `Skin` int(11) DEFAULT 0,
  `SkinFixa` int(11) DEFAULT 0,
  `Conquistas` varchar(405) DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `DetSkill` int(11) DEFAULT 0,
  `LawSkill` int(11) DEFAULT 0,
  `MechSkill` int(11) DEFAULT 0,
  `DrogasSkill` int(11) DEFAULT 0,
  `MinerSkill` int(11) DEFAULT 0,
  `Celular` int(11) DEFAULT 0,
  `ChaveCasa` int(11) DEFAULT 999,
  `ChaveAluguel` int(11) DEFAULT 999,
  `ChaveEmpresa` int(11) DEFAULT 255,
  `ChaveFazenda` int(11) DEFAULT 255,
  `CarLic` int(11) DEFAULT 0,
  `MotoLic` int(11) DEFAULT 0,
  `FlyLic` int(11) DEFAULT 0,
  `BoatLic` int(11) DEFAULT 0,
  `CamOniLic` int(11) DEFAULT 0,
  `GunLic` int(11) DEFAULT 0,
  `Avisos` int(11) DEFAULT 0,
  `CasadoCom` varchar(24) DEFAULT 'Ninguem',
  `Casado` int(11) DEFAULT 0,
  `Spawn` int(11) DEFAULT 0,
  `SafeDrogas` varchar(51) DEFAULT '0, 0, 0, 0',
  `Luta` int(11) DEFAULT 0,
  `Dorgado` int(11) DEFAULT 0,
  `Dorgado2` int(11) DEFAULT 0,
  `Doenca` int(11) DEFAULT 0,
  `Creditos` int(11) DEFAULT 0,
  `LU` varchar(21) DEFAULT '00:00:00 00/00/0000!',
  `Caixinha` int(11) DEFAULT 0,
  `RoubosEvitados` int(11) DEFAULT 0,
  `Sequestros` int(11) DEFAULT 0,
  `Multas` int(11) DEFAULT 0,
  `Maconheiro` int(11) DEFAULT 0,
  `Cheirador` int(11) DEFAULT 0,
  `Cracudo` int(11) DEFAULT 0,
  `Psicopata` int(11) DEFAULT 0,
  `Presao` int(11) DEFAULT 0,
  `Carcereiro` int(11) DEFAULT 0,
  `Cacador` int(11) DEFAULT 0,
  `AtiradorElite` int(11) DEFAULT 0,
  `Bazucador` int(11) DEFAULT 0,
  `Assaltante` int(11) DEFAULT 0,
  `Dominador` int(11) DEFAULT 0,
  `Traficante` int(11) DEFAULT 0,
  `Ladrao` int(11) DEFAULT 0,
  `Matador` int(11) DEFAULT 0,
  `Incendiador` int(11) DEFAULT 0,
  `Apagador` int(11) DEFAULT 0,
  `Alcolatra` int(11) DEFAULT 0,
  `Winner` int(11) DEFAULT 0,
  `Deejay` int(11) DEFAULT 0,
  `Degolador` int(11) DEFAULT 0,
  `Titulo` varchar(128) DEFAULT 'Nenhum',
  `Pontos` int(11) DEFAULT 0,
  `Multa` int(11) DEFAULT 0,
  `Notebook` int(11) DEFAULT 0,
  `ChatVip` int(11) DEFAULT 0,
  `AoVivao` int(11) DEFAULT 0,
  `ChatSocioDesativado` int(11) DEFAULT 0,
  `ChatTerritorio` int(11) DEFAULT 0,
  `TipoRG` int(11) DEFAULT 0,
  `ChatGlobal` int(11) DEFAULT 0,
  `MensagemCaixinha` int(11) DEFAULT 0,
  `MensagemAnuncio` int(11) DEFAULT 0,
  `UP` int(11) DEFAULT 0,
  `ChatDuvida` int(11) DEFAULT 0,
  `FomeSedeONOFF` int(11) DEFAULT 0,
  `MoedasONOFF` int(11) DEFAULT 0,
  `ValidadeCarro` int(11) DEFAULT 0,
  `ValidadeMoto` int(11) DEFAULT 0,
  `ValidadeBarco` int(11) DEFAULT 0,
  `ValidadeAviao` int(11) DEFAULT 0,
  `ValidadeOnibus` int(11) DEFAULT 0,
  `Tiroteio` int(11) DEFAULT 0,
  `Tutorial` int(11) DEFAULT 0,
  `Missao` int(11) DEFAULT 0,
  `Xininho` int(11) DEFAULT 0,
  `Fome` int(11) DEFAULT 0,
  `Sede` int(11) DEFAULT 0,
  `DuvidaMensagens` int(11) DEFAULT 0,
  `MinutosPayday` int(11) DEFAULT 0,
  `SegundosPayday` int(11) DEFAULT 0,
  `SpawnGuerra` int(11) DEFAULT 0,
  `LicencaAdvogado` int(11) DEFAULT 0,
  `MotoGuincho` varchar(34) DEFAULT '0, 0, 0, 0, 0',
  `DeatEvento` int(11) DEFAULT 0,
  `KillEvento` int(11) DEFAULT 0,
  `TempoHospital` int(11) DEFAULT 0,
  `Mark` varchar(38) DEFAULT '0.000000000, 0.000000000, 0.000000000',
  `EntrarOrgTempo` int(11) DEFAULT 0,
  `Dado` int(11) DEFAULT 0,
  `Pichador` int(11) DEFAULT 0,
  `LogarDireto` int(11) DEFAULT 0,
  `LogarDiretoIP` varchar(30) NOT NULL,
  `LogarDiretoSerial` varchar(300) NOT NULL,
  `TempoFazenda` int(11) DEFAULT 0,
  `ResgatouCupom` varchar(64) DEFAULT 'Nenhum',
  `TempoJogado` int(11) DEFAULT 0,
  `TempoDia` int(11) DEFAULT 0,
  `AguardarEmprego` int(11) DEFAULT 0,
  `Velocimetro` int(11) DEFAULT 0,
  `Inventario` int(11) DEFAULT 0,
  `Maconha` int(11) DEFAULT 0,
  `Cocaina` int(11) DEFAULT 0,
  `Crack` int(11) DEFAULT 0,
  `LSD` int(11) DEFAULT 0,
  `VOIP` int(11) DEFAULT 0,
  `VOIPBloqueado` int(11) DEFAULT 0,
  `Desde` varchar(11) DEFAULT '00/00/0000',
  `Registro` int(11) DEFAULT 0,
  `DeslogouGMX` int(11) DEFAULT 0,
  `Locutor` int(11) DEFAULT 0,
  `VOIPORG` int(11) DEFAULT 0,
  `Bolsa` int(11) DEFAULT 0,
  `InventarioCor` int(11) DEFAULT 0,
  `Discord` varchar(21) DEFAULT NULL,
  `FormatoFS` int(11) DEFAULT 0,
  `Presos` int(11) DEFAULT 0,
  `Ajustado` int(11) DEFAULT 0,
  `DetetiveAguardar` int(11) DEFAULT 0,
  `AguardarContrato` int(11) DEFAULT 0,
  `AudioStream` int(11) DEFAULT 0,
  `Inventario_Slot` varchar(600) DEFAULT '19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479',
  `Inventario_Unidades` varchar(1100) DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `VPN_Liberado` int(11) DEFAULT 0,
  `UltimaPosicao_Pos` varchar(256) DEFAULT '0.0, 0.0, 0.0, 0.0',
  `upInterior` int(11) DEFAULT 0,
  `upWorld` int(11) DEFAULT 0,
  `upInteriorAtual` int(11) DEFAULT 0,
  `upLocalAtual` int(11) DEFAULT 999,
  `upHouseEntered` int(11) DEFAULT -1,
  `upGarageEntered` int(11) DEFAULT -1,
  `upFamiliaEntrada` int(11) DEFAULT -1,
  `upFamiliaGaragemEntrada` int(11) NOT NULL DEFAULT -1,
  `upEmpresaEntrada` int(11) DEFAULT -1,
  `upFazendaEntrada` int(11) DEFAULT -1,
  `AlertaLogin` int(11) DEFAULT 0,
  `ChatEmprego` int(11) DEFAULT 0,
  `Cidade` int(11) DEFAULT 0,
  `Cronometro` int(11) DEFAULT 0,
  `ExibindoAcessorio` int(11) DEFAULT 0,
  `Weapon` varchar(47) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `Ammo` varchar(155) NOT NULL DEFAULT '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0',
  `Plataforma` int(11) NOT NULL DEFAULT 0,
  `LiderDesmanche` int(11) NOT NULL DEFAULT -1,
  `Desmanche` int(11) NOT NULL DEFAULT -1,
  `Pontuacao_SDC` int(11) NOT NULL DEFAULT 0,
  `Pontuacao_Stunts` int(11) NOT NULL DEFAULT 0,
  `Pontuacao_Paraquedismo` int(11) NOT NULL DEFAULT 0,
  `Pontuacao_Parkour` int(11) NOT NULL DEFAULT 0,
  `Logado` int(11) DEFAULT 0,
  `PresenteNatal` int(11) NOT NULL DEFAULT 0,
  `OcultarTitulo` int(11) DEFAULT 0,
  `TempoContrato` int(11) DEFAULT 0,
  `ConfigEvento` int(11) DEFAULT 0,
  `ConfigEntrada` int(11) DEFAULT 0,
  `ConfigRespeito` int(11) DEFAULT 0,
  `InventoryColor` int(11) DEFAULT 121,
  `Youtuber` int(11) DEFAULT 0,
  `InventoryModel` int(11) DEFAULT 0,
  `Widescreen` int(11) DEFAULT 0,
  `LimiteObjetos` int(11) DEFAULT 600,
  `RouboCarro` int(11) DEFAULT 0,
  `CarrosDesmanchados` int(11) DEFAULT 0,
  `Lavagens` int(11) DEFAULT 0,
  `Rounds` int(11) DEFAULT 0,
  `Beta` int(1) DEFAULT 0,
  `Desafios` int(11) DEFAULT 0,
  `CaminhaoEntregue` int(11) NOT NULL DEFAULT 0,
  `KillsEmEventos` int(11) NOT NULL DEFAULT 0,
  `TextRPONOFF` int(11) DEFAULT 0,
  `LicencaCorridaIlegal` int(11) DEFAULT 0,
  `GpsCorridaIlegal` int(11) DEFAULT 0,
  `CarroCorridaIlegal` int(11) DEFAULT 0,
  `TempoCorridaLS` int(11) NOT NULL DEFAULT 0,
  `GasolinaINV` int(11) NOT NULL DEFAULT 100,
  `CarroTemp` int(11) NOT NULL DEFAULT 0,
  `CarroTempID` int(11) NOT NULL DEFAULT 0,
  `CarroTempDias` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `players`
--

INSERT INTO `players` (`ID`, `Nick`, `Senha`, `IP`, `Serial`, `Since`, `LastLogin`, `Moedas`, `ReceberMoedas`, `Conta`, `Ouros`, `Dinheiro`, `DinheiroSujo`, `Level`, `Respeitos`, `Admin`, `Helper`, `Avaliacoes`, `Atendimentos`, `VIP`, `Socio`, `DiaVIP`, `HorasJogadas`, `PontosCaixa`, `FamiliaID`, `FamiliaLeader`, `FamiliaSubLeader`, `MudarNick`, `Sexo`, `Crimes`, `WantedLevel`, `JailedLevel`, `Kills`, `Deaths`, `AgendaT`, `Bilhete`, `Emprego`, `Salario`, `DeslogandoSocio`, `DeslogandoEnforcer`, `DeslogouNoTiroteio`, `DeslogouInvasao`, `Contrato`, `ContratoOrganizacao`, `Preso`, `TempoCadeia`, `RespJailed`, `MotivoJailed`, `BlockArmas`, `BloqueadoChatDuvida`, `Materiais`, `sMats`, `Lider`, `Membro`, `Team`, `Cargo`, `Skin`, `SkinFixa`, `Conquistas`, `DetSkill`, `LawSkill`, `MechSkill`, `DrogasSkill`, `MinerSkill`, `Celular`, `ChaveCasa`, `ChaveAluguel`, `ChaveEmpresa`, `ChaveFazenda`, `CarLic`, `MotoLic`, `FlyLic`, `BoatLic`, `CamOniLic`, `GunLic`, `Avisos`, `CasadoCom`, `Casado`, `Spawn`, `SafeDrogas`, `Luta`, `Dorgado`, `Dorgado2`, `Doenca`, `Creditos`, `LU`, `Caixinha`, `RoubosEvitados`, `Sequestros`, `Multas`, `Maconheiro`, `Cheirador`, `Cracudo`, `Psicopata`, `Presao`, `Carcereiro`, `Cacador`, `AtiradorElite`, `Bazucador`, `Assaltante`, `Dominador`, `Traficante`, `Ladrao`, `Matador`, `Incendiador`, `Apagador`, `Alcolatra`, `Winner`, `Deejay`, `Degolador`, `Titulo`, `Pontos`, `Multa`, `Notebook`, `ChatVip`, `AoVivao`, `ChatSocioDesativado`, `ChatTerritorio`, `TipoRG`, `ChatGlobal`, `MensagemCaixinha`, `MensagemAnuncio`, `UP`, `ChatDuvida`, `FomeSedeONOFF`, `MoedasONOFF`, `ValidadeCarro`, `ValidadeMoto`, `ValidadeBarco`, `ValidadeAviao`, `ValidadeOnibus`, `Tiroteio`, `Tutorial`, `Missao`, `Xininho`, `Fome`, `Sede`, `DuvidaMensagens`, `MinutosPayday`, `SegundosPayday`, `SpawnGuerra`, `LicencaAdvogado`, `MotoGuincho`, `DeatEvento`, `KillEvento`, `TempoHospital`, `Mark`, `EntrarOrgTempo`, `Dado`, `Pichador`, `LogarDireto`, `LogarDiretoIP`, `LogarDiretoSerial`, `TempoFazenda`, `ResgatouCupom`, `TempoJogado`, `TempoDia`, `AguardarEmprego`, `Velocimetro`, `Inventario`, `Maconha`, `Cocaina`, `Crack`, `LSD`, `VOIP`, `VOIPBloqueado`, `Desde`, `Registro`, `DeslogouGMX`, `Locutor`, `VOIPORG`, `Bolsa`, `InventarioCor`, `Discord`, `FormatoFS`, `Presos`, `Ajustado`, `DetetiveAguardar`, `AguardarContrato`, `AudioStream`, `Inventario_Slot`, `Inventario_Unidades`, `VPN_Liberado`, `UltimaPosicao_Pos`, `upInterior`, `upWorld`, `upInteriorAtual`, `upLocalAtual`, `upHouseEntered`, `upGarageEntered`, `upFamiliaEntrada`, `upFamiliaGaragemEntrada`, `upEmpresaEntrada`, `upFazendaEntrada`, `AlertaLogin`, `ChatEmprego`, `Cidade`, `Cronometro`, `ExibindoAcessorio`, `Weapon`, `Ammo`, `Plataforma`, `LiderDesmanche`, `Desmanche`, `Pontuacao_SDC`, `Pontuacao_Stunts`, `Pontuacao_Paraquedismo`, `Pontuacao_Parkour`, `Logado`, `PresenteNatal`, `OcultarTitulo`, `TempoContrato`, `ConfigEvento`, `ConfigEntrada`, `ConfigRespeito`, `InventoryColor`, `Youtuber`, `InventoryModel`, `Widescreen`, `LimiteObjetos`, `RouboCarro`, `CarrosDesmanchados`, `Lavagens`, `Rounds`, `Beta`, `Desafios`, `CaminhaoEntregue`, `KillsEmEventos`, `TextRPONOFF`, `LicencaCorridaIlegal`, `GpsCorridaIlegal`, `CarroCorridaIlegal`, `TempoCorridaLS`, `GasolinaINV`, `CarroTemp`, `CarroTempID`, `CarroTempDias`) VALUES
(2017, 'wh0rty', '$2y$12$WQCsci1UccLvanNOkyMMwOLj24c1jw/sVjJ40sxoo05uRXOGTifD2', '127.0.0.1', '49CF049DE9489C8EFA50A5FEA5059999E94C08D4', 1751577663, 1751699543, 3500, 0, 800, 0, 42396, 0, 2, 6, 0, 0, 0, 0, 0, 0, 0, 1, 1, -1, -1, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100000, 8, 0, 0, 'Ninguém', 'Nenhum', 0, 0, 0, 0, 0, 0, 3, 0, 289, 1, '1751577673, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0', 0, 0, 0, 0, 0, 0, 999, 999, 255, 255, 0, 0, 0, 0, 0, 0, 0, 'Ninguém', 0, 0, '0, 0, 0, 0', 4, 0, 0, 0, 0, '05/07/2025 04:12:22', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Novato', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 100, 100, 0, 37, 14, 1, 0, '0, 0, 0, 0, 0', 0, 0, 0, '0.000000000, 0.000000000, 0.000000000', 0, 0, 0, 0, 'Nenhum', 'Nenhum', 0, '', 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, '03/07/2025', 1, 0, 0, 0, 1751595672, 0, NULL, 0, 0, 0, 0, 0, 0, '2881, 1668, 1581, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479, 19479', '4, 4, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0', 0, '1272.919800, -1705.393311, 13.546875, 293.471680', 0, 0, -1, 999, -1, -1, -1, -1, -1, -1, 0, 0, 0, 0, 0, '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0', '0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0', 1, -1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 121, 0, 1, 0, 600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `portoes`
--

CREATE TABLE `portoes` (
  `portao_id` int(11) NOT NULL,
  `portao_dono` varchar(24) DEFAULT 'Ninguem',
  `portao_senha` varchar(24) NOT NULL DEFAULT 'Nenhuma',
  `portao_model` int(11) NOT NULL DEFAULT 980,
  `portao_velocity` float NOT NULL DEFAULT 5,
  `portao_pos` varchar(128) NOT NULL DEFAULT '0000.000000, 0000.000000, 0000.000000, 0000.000000, 0000.000000, 0000.000000',
  `portao_posclosed` varchar(128) NOT NULL DEFAULT '0000.000000, 0000.000000, 0000.000000, 0000.000000, 0000.000000, 0000.000000',
  `portao_interior` int(11) NOT NULL DEFAULT 0,
  `portao_virtualworld` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pregos`
--

CREATE TABLE `pregos` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `prisoesefetuadas`
--

CREATE TABLE `prisoesefetuadas` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `promocaoadmin`
--

CREATE TABLE `promocaoadmin` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `promocaodj`
--

CREATE TABLE `promocaodj` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `promocaohelper`
--

CREATE TABLE `promocaohelper` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `punidosaimbot`
--

CREATE TABLE `punidosaimbot` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `radinho`
--

CREATE TABLE `radinho` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rank`
--

CREATE TABLE `rank` (
  `rank_contratos` int(11) NOT NULL DEFAULT 0,
  `rank_contratos_unidades` int(11) NOT NULL DEFAULT 0,
  `rank_suspeitos` int(11) NOT NULL DEFAULT 0,
  `rank_suspeitos_unidades` int(11) NOT NULL DEFAULT 0,
  `rank_gangsters` int(11) NOT NULL DEFAULT 0,
  `rank_gangsters_unidades` int(11) NOT NULL DEFAULT 0,
  `rank_mafiosos` int(11) NOT NULL DEFAULT 0,
  `rank_mafiosos_unidades` int(11) NOT NULL DEFAULT 0,
  `rank_terroristas` int(11) NOT NULL DEFAULT 0,
  `rank_terroristas_unidades` int(11) NOT NULL DEFAULT 0,
  `rank_mercenarios` int(11) NOT NULL DEFAULT 0,
  `rank_mercenarios_unidades` int(11) NOT NULL DEFAULT 0,
  `ultima_hora` int(11) NOT NULL DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `rank`
--

INSERT INTO `rank` (`rank_contratos`, `rank_contratos_unidades`, `rank_suspeitos`, `rank_suspeitos_unidades`, `rank_gangsters`, `rank_gangsters_unidades`, `rank_mafiosos`, `rank_mafiosos_unidades`, `rank_terroristas`, `rank_terroristas_unidades`, `rank_mercenarios`, `rank_mercenarios_unidades`, `ultima_hora`) VALUES
(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `recebeumoeda`
--

CREATE TABLE `recebeumoeda` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `recuperarsenha`
--

CREATE TABLE `recuperarsenha` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `registro`
--

CREATE TABLE `registro` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `registrofamilia`
--

CREATE TABLE `registrofamilia` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `relatorio`
--

CREATE TABLE `relatorio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `report`
--

CREATE TABLE `report` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `retirouitembau`
--

CREATE TABLE `retirouitembau` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `retirouitemcasa`
--

CREATE TABLE `retirouitemcasa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `retirouitemportamala`
--

CREATE TABLE `retirouitemportamala` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `revendedora`
--

CREATE TABLE `revendedora` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rifa`
--

CREATE TABLE `rifa` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rifas`
--

CREATE TABLE `rifas` (
  `rifa_id` int(11) NOT NULL,
  `rifa_status` int(11) NOT NULL DEFAULT 0,
  `rifa_nome` varchar(50) NOT NULL DEFAULT 'Nenhum',
  `rifa_descricao` varchar(50) NOT NULL DEFAULT 'Nenhuma',
  `rifa_moedas` int(11) NOT NULL DEFAULT 0,
  `rifa_dinheiro` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rifas_numeros`
--

CREATE TABLE `rifas_numeros` (
  `rifa_id` int(11) NOT NULL DEFAULT 0,
  `rifa_owner_id` int(11) NOT NULL DEFAULT 0,
  `rifa_numero` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `rifas_numeros`
--

INSERT INTO `rifas_numeros` (`rifa_id`, `rifa_owner_id`, `rifa_numero`) VALUES
(1, 151, 1),
(1, 251, 2),
(1, 447, 3),
(1, 15, 4),
(1, 19, 5),
(1, 9, 6),
(1, 9, 7),
(1, 177, 8),
(2, 81, 9),
(2, 6, 10),
(2, 126, 11),
(1, 22, 12),
(2, 81, 13),
(1, 292, 14);

-- --------------------------------------------------------

--
-- Estrutura para tabela `roleta`
--

CREATE TABLE `roleta` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `roubos`
--

CREATE TABLE `roubos` (
  `roubo_id` int(11) NOT NULL,
  `roubo_tempo` int(11) NOT NULL DEFAULT 0,
  `roubo_ajust` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `roubos`
--

INSERT INTO `roubos` (`roubo_id`, `roubo_tempo`, `roubo_ajust`) VALUES
(0, 21600, 1731240533),
(1, 5400, 1731236418),
(2, 5400, 1731240005),
(3, 6600, 1731271285),
(4, 6600, 1731241307),
(5, 6600, 1731290928),
(6, 7200, 1731256589),
(7, 7200, 1731240259),
(8, 12600, 1731189907),
(9, 230, 1731268360),
(10, 8700, 1731285692),
(11, 5400, 1731241051),
(12, 21600, 1731275391),
(13, 9000, 1731237164),
(14, 7800, 1731271002),
(15, 5400, 1731239120),
(17, 5400, 1731284797),
(16, 5400, 1731255586),
(18, 6600, 1731255858),
(19, 6000, 1731237411),
(20, 5400, 1731201918),
(21, 5400, 1731241521),
(22, 5700, 1731240753),
(23, 9900, 1731255324),
(24, 7200, 1731270758),
(25, 6000, 1731256855);

-- --------------------------------------------------------

--
-- Estrutura para tabela `seguradora`
--

CREATE TABLE `seguradora` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sempresas`
--

CREATE TABLE `sempresas` (
  `empresa_id` int(11) NOT NULL,
  `empresa_entrada` varchar(38) NOT NULL DEFAULT '0.000000000, 0.000000000, 0.000000000	',
  `empresa_dono` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `empresa_extorcao` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `empresa_nome` varchar(255) NOT NULL DEFAULT 'Nenhum',
  `empresa_interior` int(11) NOT NULL DEFAULT 0,
  `empresa_world` int(11) NOT NULL DEFAULT 0,
  `empresa_valor` int(11) NOT NULL DEFAULT 0,
  `empresa_comprada` int(11) NOT NULL DEFAULT 0,
  `empresa_level` int(11) NOT NULL DEFAULT 0,
  `empresa_valor_entrada` int(11) NOT NULL DEFAULT 0,
  `empresa_cofre` int(11) NOT NULL DEFAULT 0,
  `empresa_dias` int(11) NOT NULL DEFAULT 0,
  `empresa_data` int(11) NOT NULL DEFAULT 0,
  `empresa_valor_imposto` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `sempresas`
--

INSERT INTO `sempresas` (`empresa_id`, `empresa_entrada`, `empresa_dono`, `empresa_extorcao`, `empresa_nome`, `empresa_interior`, `empresa_world`, `empresa_valor`, `empresa_comprada`, `empresa_level`, `empresa_valor_entrada`, `empresa_cofre`, `empresa_dias`, `empresa_data`, `empresa_valor_imposto`) VALUES
(0, '224.776718, 1406.540283, 10.585938', 'Ninguem', 'Ninguem', 'Empresa de Pretolifera', 0, 0, 40000000, 0, 999, 100, 786224, 0, 12, 0),
(1, '764.931519, 2087.618896, 6.710900', 'Ninguem', 'Ninguem', 'Empresa de Eletricidade', 0, 0, 9999, 0, 15, 500, 124400, 2, 1, 250),
(2, '-1933.788208, 619.937378, 35.171875', 'Ninguem', 'Ninguem', 'Empresa de Pedagio', 0, 0, 10000000, 0, 30, 500, 34320, 0, 1, 350000),
(3, '207.821243, -61.913887, 1.940740', 'Ninguem', 'Ninguem', 'Empresa Diamante', 0, 0, 10000000, 0, 30, 500, 12750, 0, 0, 0),
(4, '-91.547409, -1557.424683, 2.703124', 'Bene_Exodus', 'Ninguem', 'Mecanica do Bene', 0, 0, 50000000, 1, 50, 500, 20273, 31, 4, 0),
(5, '1324.379639, 286.432343, 20.045195', 'Ninguem', 'Ninguem', 'Fabrica de Bebidas', 0, 0, 10000000, 0, 50, 500, 20, 0, 0, 0),
(6, '931.917908, -1071.141235, 24.296200', 'bigsHvN', 'Ninguem', 'FunenÃƒÂ¡ria', 0, 0, 10000000, 1, 50, 500, 970700, 1, 4, 300000),
(7, '1888.005371, 2408.646973, 11.178249', 'Ninguem', 'Ninguem', 'Fabrica de Interiores', 0, 0, 10000000, 0, 50, 500, 0, 0, 0, 0),
(16, '2073.451904, -1583.144287, 13.473590', 'Ninguem', 'Ninguem', 'Fabrica de Drogas', 0, 0, 10000000, 0, 50, 500, 2500, 0, 0, 0),
(8, '-594.738281, 2018.375000, 60.539063', 'Ninguem', 'Ninguem', 'Fabrica de Agua', 0, 0, 10000000, 0, 50, 500, 9700, 0, 0, 0),
(9, '2229.760010, -2062.118652, 13.546900', 'Ninguem', 'Ninguem', 'Fabrica de Lixos', 0, 0, 10000000, 0, 50, 500, 1332, 0, 0, 0),
(10, '2814.673096, 973.083801, 10.750000', 'i2k', 'Ninguem', 'Empresa de Produtos', 0, 0, 6000000, 1, 30, 500, 6133438, 0, 4, 210000),
(11, '-85.932091, 2.453539, 3.117188', 'Ninguem', 'Ninguem', 'Fazenda RP', 0, 0, 10000000, 0, 50, 500, 2500, 0, 0, 0),
(12, '1321.442139, -1812.517212, 13.546875', 'Ninguem', 'Ninguem', 'Lan House', 0, 0, 10000000, 0, 50, 500, 2600, 0, 0, 0),
(13, '-817.636292, 1560.587646, 27.117188', 'Ruan_WanteD', 'Ninguem', 'Empresa Clandestina', 0, 0, 10000000, 1, 50, 500, 1515781, 30, 4, 0),
(14, '1934.529053, -2086.499023, 13.572254', 'Ninguem', 'Ninguem', 'Empresa de Localizacao', 0, 0, 10000000, 0, 50, 500, 9944, 0, 28, 0),
(15, '-1782.366699, 572.864075, 35.164063', 'NeedHvN', 'Ninguem', 'Empresa de Comunicacao', 0, 0, 15000000, 1, 15, 500, 2433425, 3, 4, 300000),
(17, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(18, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(19, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(20, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(21, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(22, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(23, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(24, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 1000, 0, 0, 0),
(25, '0.000000, 0.000000, 0.000000', '', '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `separouitem`
--

CREATE TABLE `separouitem` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `serial`
--

CREATE TABLE `serial` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sistemas`
--

CREATE TABLE `sistemas` (
  `sistema_id` int(11) NOT NULL,
  `sistema_status` int(11) NOT NULL DEFAULT 1,
  `sistema_alteracao` varchar(47) NOT NULL DEFAULT 'Ninguem, 00/00/0000 As 00:00:00'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `sistemas`
--

INSERT INTO `sistemas` (`sistema_id`, `sistema_status`, `sistema_alteracao`) VALUES
(0, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(1, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(2, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(3, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(4, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(5, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(6, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(7, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(8, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(9, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(10, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(11, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(12, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(13, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(14, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(15, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(16, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(17, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(18, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(19, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(20, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(21, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(22, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(23, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(24, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(25, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(26, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(27, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(28, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(29, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(30, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(31, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(32, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(33, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(34, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(35, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(36, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(37, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(38, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(39, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(40, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(41, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(42, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(43, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(44, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(46, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(47, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(48, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(49, 0, 'Ninguem, 00/00/2025 As 00:00:00'),
(50, 1, 'Ninguem, 00/00/2025 As 00:00:00'),
(45, 0, 'Ninguem, 00/00/2025 As 00:00:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `spyligacao`
--

CREATE TABLE `spyligacao` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `spysms`
--

CREATE TABLE `spysms` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `stuff`
--

CREATE TABLE `stuff` (
  `Jackpot` int(11) NOT NULL DEFAULT 0,
  `Tax` int(11) NOT NULL DEFAULT 0,
  `PLE` int(11) NOT NULL DEFAULT 0,
  `PLO` int(11) NOT NULL DEFAULT 0,
  `PLPG` int(11) NOT NULL DEFAULT 0,
  `PMA` int(11) NOT NULL DEFAULT 0,
  `PTC` int(11) NOT NULL DEFAULT 0,
  `PLV` int(11) NOT NULL DEFAULT 0,
  `PMC` int(11) NOT NULL DEFAULT 0,
  `PMH` int(11) NOT NULL DEFAULT 0,
  `PME` int(11) NOT NULL DEFAULT 0,
  `PRE` int(11) NOT NULL DEFAULT 0,
  `PCE` int(11) NOT NULL DEFAULT 0,
  `PDU` int(11) NOT NULL DEFAULT 0,
  `PLP` int(11) NOT NULL DEFAULT 0,
  `Ouros` int(11) NOT NULL DEFAULT 1000000
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `s_ban`
--

CREATE TABLE `s_ban` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tantixiter`
--

CREATE TABLE `tantixiter` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `territorio`
--

CREATE TABLE `territorio` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `territorios`
--

CREATE TABLE `territorios` (
  `territorio_id` int(11) NOT NULL,
  `territorio_dono` int(11) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `territorios`
--

INSERT INTO `territorios` (`territorio_id`, `territorio_dono`) VALUES
(0, 0),
(1, 0),
(2, 0),
(3, 0),
(4, 0),
(5, 0),
(6, 0),
(7, 0),
(8, 0),
(9, 0),
(10, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `channel` varchar(21) NOT NULL DEFAULT '0',
  `nick` varchar(24) NOT NULL DEFAULT 'Ninguem',
  `valor` float NOT NULL DEFAULT 0,
  `pagamento` varchar(13) NOT NULL DEFAULT 'Nenhum',
  `comprovante` varchar(128) NOT NULL DEFAULT 'Nenhum',
  `user` varchar(21) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) NOT NULL,
  `status` text NOT NULL,
  `products` longtext NOT NULL,
  `username` varchar(24) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transferiudinheiro`
--

CREATE TABLE `transferiudinheiro` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transferiuitem`
--

CREATE TABLE `transferiuitem` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `trocouskin`
--

CREATE TABLE `trocouskin` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tutorial`
--

CREATE TABLE `tutorial` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usoudinheiro`
--

CREATE TABLE `usoudinheiro` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `valorizacaoouros`
--

CREATE TABLE `valorizacaoouros` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `veiculos_multas`
--

CREATE TABLE `veiculos_multas` (
  `id` int(11) NOT NULL,
  `placa` varchar(10) NOT NULL DEFAULT 'XXX-0000',
  `valor` int(11) NOT NULL DEFAULT 0,
  `descricao` varchar(50) NOT NULL DEFAULT 'Nada',
  `local` varchar(37) NOT NULL DEFAULT 'Desconhecido',
  `data` datetime NOT NULL DEFAULT current_timestamp(),
  `responsavel` varchar(24) NOT NULL DEFAULT 'Ninguem'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendamoeda`
--

CREATE TABLE `vendamoeda` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendanick`
--

CREATE TABLE `vendanick` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `vipretirado`
--

CREATE TABLE `vipretirado` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `youtubers`
--

CREATE TABLE `youtubers` (
  `id` int(11) NOT NULL,
  `data` int(13) NOT NULL DEFAULT 0,
  `log` varchar(256) NOT NULL DEFAULT '---'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Ýndices para tabelas despejadas
--

--
-- Ýndices de tabela `abriucaixa`
--
ALTER TABLE `abriucaixa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `acessorios`
--
ALTER TABLE `acessorios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Ýndices de tabela `administracao`
--
ALTER TABLE `administracao`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `administracaodiretor`
--
ALTER TABLE `administracaodiretor`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `administracaodono`
--
ALTER TABLE `administracaodono`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `administracaofundador`
--
ALTER TABLE `administracaofundador`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `administracaomaster`
--
ALTER TABLE `administracaomaster`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `agendados`
--
ALTER TABLE `agendados`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `antiabuso`
--
ALTER TABLE `antiabuso`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `anuncio`
--
ALTER TABLE `anuncio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `anuncioitens`
--
ALTER TABLE `anuncioitens`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `anunciomoedas`
--
ALTER TABLE `anunciomoedas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `anuncionoticia`
--
ALTER TABLE `anuncionoticia`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `anuncioserver`
--
ALTER TABLE `anuncioserver`
  ADD PRIMARY KEY (`AnuncioID`);

--
-- Ýndices de tabela `anuncios_itens`
--
ALTER TABLE `anuncios_itens`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `anuncios_moedas`
--
ALTER TABLE `anuncios_moedas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `apreendidos`
--
ALTER TABLE `apreendidos`
  ADD PRIMARY KEY (`placa`);

--
-- Ýndices de tabela `ativacoes`
--
ALTER TABLE `ativacoes`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `ativacoesloja`
--
ALTER TABLE `ativacoesloja`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `atividades`
--
ALTER TABLE `atividades`
  ADD PRIMARY KEY (`atividade_id`);

--
-- Ýndices de tabela `autuacoescrimes`
--
ALTER TABLE `autuacoescrimes`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `autuacoesmultas`
--
ALTER TABLE `autuacoesmultas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `avisoadmin`
--
ALTER TABLE `avisoadmin`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `ban`
--
ALTER TABLE `ban`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `banidos`
--
ALTER TABLE `banidos`
  ADD PRIMARY KEY (`ban_id`),
  ADD UNIQUE KEY `ban_nome` (`ban_nome`,`ban_ip`);

--
-- Ýndices de tabela `bantemp`
--
ALTER TABLE `bantemp`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `baus`
--
ALTER TABLE `baus`
  ADD PRIMARY KEY (`bau_id`);

--
-- Ýndices de tabela `beneficiovencido`
--
ALTER TABLE `beneficiovencido`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `beta`
--
ALTER TABLE `beta`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `blockan`
--
ALTER TABLE `blockan`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `blockarmas`
--
ALTER TABLE `blockarmas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `bug`
--
ALTER TABLE `bug`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `cadeia`
--
ALTER TABLE `cadeia`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `caixas`
--
ALTER TABLE `caixas`
  ADD PRIMARY KEY (`caixa_id`);

--
-- Ýndices de tabela `carandiru`
--
ALTER TABLE `carandiru`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `carandiruagendado`
--
ALTER TABLE `carandiruagendado`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `carandirudesagendados`
--
ALTER TABLE `carandirudesagendados`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `casas`
--
ALTER TABLE `casas`
  ADD PRIMARY KEY (`casa_id`),
  ADD UNIQUE KEY `casa_id` (`casa_id`),
  ADD KEY `casa_id_2` (`casa_id`);

--
-- Ýndices de tabela `casavendida`
--
ALTER TABLE `casavendida`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatadmin`
--
ALTER TABLE `chatadmin`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chataovivo`
--
ALTER TABLE `chataovivo`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatarena`
--
ALTER TABLE `chatarena`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatatendimento`
--
ALTER TABLE `chatatendimento`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatcq`
--
ALTER TABLE `chatcq`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatcs`
--
ALTER TABLE `chatcs`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatdep`
--
ALTER TABLE `chatdep`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatdesmanche`
--
ALTER TABLE `chatdesmanche`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatemprego`
--
ALTER TABLE `chatemprego`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatevento`
--
ALTER TABLE `chatevento`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatfamilia`
--
ALTER TABLE `chatfamilia`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chathelper`
--
ALTER TABLE `chathelper`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chathelperadmin`
--
ALTER TABLE `chathelperadmin`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatlanhouse`
--
ALTER TABLE `chatlanhouse`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatlider`
--
ALTER TABLE `chatlider`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatlocutor`
--
ALTER TABLE `chatlocutor`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatlog`
--
ALTER TABLE `chatlog`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatnoob`
--
ALTER TABLE `chatnoob`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatnovato`
--
ALTER TABLE `chatnovato`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatorganizacao`
--
ALTER TABLE `chatorganizacao`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatsocio`
--
ALTER TABLE `chatsocio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `chatvip`
--
ALTER TABLE `chatvip`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `cnn`
--
ALTER TABLE `cnn`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `cofrecasa`
--
ALTER TABLE `cofrecasa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `colocouacessorio`
--
ALTER TABLE `colocouacessorio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `colocoubau`
--
ALTER TABLE `colocoubau`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `colocougrafite`
--
ALTER TABLE `colocougrafite`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `colocouitemportamala`
--
ALTER TABLE `colocouitemportamala`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `colocouobjeto`
--
ALTER TABLE `colocouobjeto`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `colocouportao`
--
ALTER TABLE `colocouportao`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `comandos`
--
ALTER TABLE `comandos`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `combates`
--
ALTER TABLE `combates`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `comprarloja`
--
ALTER TABLE `comprarloja`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `concecars`
--
ALTER TABLE `concecars`
  ADD PRIMARY KEY (`conce_id`),
  ADD UNIQUE KEY `conce_id` (`conce_id`,`conce_placa`);

--
-- Ýndices de tabela `concessionaria`
--
ALTER TABLE `concessionaria`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `conexao`
--
ALTER TABLE `conexao`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `contadeletada`
--
ALTER TABLE `contadeletada`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `contasuspeita`
--
ALTER TABLE `contasuspeita`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `contatos`
--
ALTER TABLE `contatos`
  ADD PRIMARY KEY (`contato_id`);

--
-- Ýndices de tabela `crash`
--
ALTER TABLE `crash`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `cupom`
--
ALTER TABLE `cupom`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `danos_armas`
--
ALTER TABLE `danos_armas`
  ADD PRIMARY KEY (`danos_id`),
  ADD UNIQUE KEY `danos_id` (`danos_id`),
  ADD KEY `danos_id_2` (`danos_id`);

--
-- Ýndices de tabela `depositarempresa`
--
ALTER TABLE `depositarempresa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `desban`
--
ALTER TABLE `desban`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `desbanall`
--
ALTER TABLE `desbanall`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `desbanimentovip`
--
ALTER TABLE `desbanimentovip`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `desmanches`
--
ALTER TABLE `desmanches`
  ADD PRIMARY KEY (`desmanche_id`),
  ADD UNIQUE KEY `desmanche_id` (`desmanche_id`);

--
-- Ýndices de tabela `despesa`
--
ALTER TABLE `despesa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `deuacessorio`
--
ALTER TABLE `deuacessorio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `deuvip`
--
ALTER TABLE `deuvip`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `dinheirosujo`
--
ALTER TABLE `dinheirosujo`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `discord`
--
ALTER TABLE `discord`
  ADD UNIQUE KEY `id` (`id`);

--
-- Ýndices de tabela `discord_doacoes_log`
--
ALTER TABLE `discord_doacoes_log`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `divulgou`
--
ALTER TABLE `divulgou`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `doacoes_discord`
--
ALTER TABLE `doacoes_discord`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `dropougrana`
--
ALTER TABLE `dropougrana`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `dropouitem`
--
ALTER TABLE `dropouitem`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `duvida`
--
ALTER TABLE `duvida`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `editar`
--
ALTER TABLE `editar`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `editaroff`
--
ALTER TABLE `editaroff`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`empresa_id`),
  ADD UNIQUE KEY `empresa_id` (`empresa_id`),
  ADD KEY `empresa_id_2` (`empresa_id`);

--
-- Ýndices de tabela `equipe_admins`
--
ALTER TABLE `equipe_admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `admin_id` (`admin_id`),
  ADD KEY `admin_id_2` (`admin_id`);

--
-- Ýndices de tabela `equipe_gays`
--
ALTER TABLE `equipe_gays`
  ADD PRIMARY KEY (`gay_id`),
  ADD UNIQUE KEY `admin_id` (`gay_id`),
  ADD KEY `admin_id_2` (`gay_id`);

--
-- Ýndices de tabela `equipe_helpers`
--
ALTER TABLE `equipe_helpers`
  ADD PRIMARY KEY (`helper_id`),
  ADD UNIQUE KEY `admin_id` (`helper_id`),
  ADD KEY `admin_id_2` (`helper_id`);

--
-- Ýndices de tabela `equipe_locutores`
--
ALTER TABLE `equipe_locutores`
  ADD PRIMARY KEY (`locutor_id`),
  ADD UNIQUE KEY `admin_id` (`locutor_id`),
  ADD KEY `admin_id_2` (`locutor_id`);

--
-- Ýndices de tabela `equipe_youtubers`
--
ALTER TABLE `equipe_youtubers`
  ADD PRIMARY KEY (`yt_id`),
  ADD KEY `yt_nome` (`yt_nome`);

--
-- Ýndices de tabela `errousenha`
--
ALTER TABLE `errousenha`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `estatisticas`
--
ALTER TABLE `estatisticas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `familias`
--
ALTER TABLE `familias`
  ADD PRIMARY KEY (`familia_id`),
  ADD KEY `familia_nome` (`familia_nome`);

--
-- Ýndices de tabela `fazendas`
--
ALTER TABLE `fazendas`
  ADD PRIMARY KEY (`fazenda_id`),
  ADD UNIQUE KEY `empresa_id` (`fazenda_id`),
  ADD KEY `empresa_id_2` (`fazenda_id`);

--
-- Ýndices de tabela `fixados`
--
ALTER TABLE `fixados`
  ADD PRIMARY KEY (`fixado_id`),
  ADD UNIQUE KEY `fixado_id` (`fixado_id`);

--
-- Ýndices de tabela `gmx`
--
ALTER TABLE `gmx`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `grafites`
--
ALTER TABLE `grafites`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `grana`
--
ALTER TABLE `grana`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardouacessorio`
--
ALTER TABLE `guardouacessorio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardoubau`
--
ALTER TABLE `guardoubau`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardougrafite`
--
ALTER TABLE `guardougrafite`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardouitembau`
--
ALTER TABLE `guardouitembau`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardouitemcasa`
--
ALTER TABLE `guardouitemcasa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardouobjeto`
--
ALTER TABLE `guardouobjeto`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `guardouportao`
--
ALTER TABLE `guardouportao`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `imobiliaria`
--
ALTER TABLE `imobiliaria`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `itens`
--
ALTER TABLE `itens`
  ADD PRIMARY KEY (`item_id`),
  ADD UNIQUE KEY `item_id` (`item_id`),
  ADD KEY `item_id_2` (`item_id`);

--
-- Ýndices de tabela `juntouitem`
--
ALTER TABLE `juntouitem`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `kick`
--
ALTER TABLE `kick`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `lider`
--
ALTER TABLE `lider`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `lideres`
--
ALTER TABLE `lideres`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `lideresfamilias`
--
ALTER TABLE `lideresfamilias`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `log_trade`
--
ALTER TABLE `log_trade`
  ADD PRIMARY KEY (`trade_id`,`trade_vendedor`,`trade_comprador`);

--
-- Ýndices de tabela `loja`
--
ALTER TABLE `loja`
  ADD PRIMARY KEY (`loja_id`);

--
-- Ýndices de tabela `loja_free`
--
ALTER TABLE `loja_free`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `lojaobjeto`
--
ALTER TABLE `lojaobjeto`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `loja_vip`
--
ALTER TABLE `loja_vip`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `maconhas`
--
ALTER TABLE `maconhas`
  ADD PRIMARY KEY (`maconha_id`);

--
-- Ýndices de tabela `mapas`
--
ALTER TABLE `mapas`
  ADD PRIMARY KEY (`mapa_id`),
  ADD UNIQUE KEY `mapa_id_2` (`mapa_id`),
  ADD KEY `mapa_id` (`mapa_id`);

--
-- Ýndices de tabela `meavalie`
--
ALTER TABLE `meavalie`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `moedas`
--
ALTER TABLE `moedas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `moedasagendadas`
--
ALTER TABLE `moedasagendadas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `moveis`
--
ALTER TABLE `moveis`
  ADD PRIMARY KEY (`movel_id`),
  ADD KEY `casa_id` (`casa_id`);

--
-- Ýndices de tabela `moveuitem`
--
ALTER TABLE `moveuitem`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `name`
--
ALTER TABLE `name`
  ADD PRIMARY KEY (`name_id`),
  ADD UNIQUE KEY `name_id` (`name_id`),
  ADD KEY `name_id_2` (`name_id`);

--
-- Ýndices de tabela `nick`
--
ALTER TABLE `nick`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nick` (`nick`,`remetente`);

--
-- Ýndices de tabela `numeropersonalizado`
--
ALTER TABLE `numeropersonalizado`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `objetos`
--
ALTER TABLE `objetos`
  ADD PRIMARY KEY (`objeto_id`);

--
-- Ýndices de tabela `old`
--
ALTER TABLE `old`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `organizacoes`
--
ALTER TABLE `organizacoes`
  ADD PRIMARY KEY (`org_id`),
  ADD UNIQUE KEY `org_id` (`org_id`),
  ADD KEY `org_id_2` (`org_id`);

--
-- Ýndices de tabela `org_blacklist`
--
ALTER TABLE `org_blacklist`
  ADD PRIMARY KEY (`bl_org_id`),
  ADD UNIQUE KEY `bl_org_id` (`bl_org_id`),
  ADD KEY `bl_org_id_2` (`bl_org_id`);

--
-- Ýndices de tabela `ouros`
--
ALTER TABLE `ouros`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `pagamentos`
--
ALTER TABLE `pagamentos`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `particularadmin`
--
ALTER TABLE `particularadmin`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `pegoucaixa`
--
ALTER TABLE `pegoucaixa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `pegouitem`
--
ALTER TABLE `pegouitem`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `performance_metrics`
--
ALTER TABLE `performance_metrics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_metric_time` (`metric_name`,`timestamp`);

--
-- Ýndices de tabela `pichacoes`
--
ALTER TABLE `pichacoes`
  ADD PRIMARY KEY (`pichacao_id`),
  ADD UNIQUE KEY `pichacao_id` (`pichacao_id`),
  ADD KEY `pichacao_id_2` (`pichacao_id`);

--
-- Ýndices de tabela `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `Nick` (`Nick`);

--
-- Ýndices de tabela `portoes`
--
ALTER TABLE `portoes`
  ADD PRIMARY KEY (`portao_id`);

--
-- Ýndices de tabela `pregos`
--
ALTER TABLE `pregos`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `prisoesefetuadas`
--
ALTER TABLE `prisoesefetuadas`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `promocaoadmin`
--
ALTER TABLE `promocaoadmin`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `promocaodj`
--
ALTER TABLE `promocaodj`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `promocaohelper`
--
ALTER TABLE `promocaohelper`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `punidosaimbot`
--
ALTER TABLE `punidosaimbot`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `radinho`
--
ALTER TABLE `radinho`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `recebeumoeda`
--
ALTER TABLE `recebeumoeda`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `recuperarsenha`
--
ALTER TABLE `recuperarsenha`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `registro`
--
ALTER TABLE `registro`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `registrofamilia`
--
ALTER TABLE `registrofamilia`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `relatorio`
--
ALTER TABLE `relatorio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `report`
--
ALTER TABLE `report`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `retirouitembau`
--
ALTER TABLE `retirouitembau`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `retirouitemcasa`
--
ALTER TABLE `retirouitemcasa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `retirouitemportamala`
--
ALTER TABLE `retirouitemportamala`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `revendedora`
--
ALTER TABLE `revendedora`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `rifa`
--
ALTER TABLE `rifa`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `rifas`
--
ALTER TABLE `rifas`
  ADD PRIMARY KEY (`rifa_id`);

--
-- Ýndices de tabela `rifas_numeros`
--
ALTER TABLE `rifas_numeros`
  ADD PRIMARY KEY (`rifa_numero`);

--
-- Ýndices de tabela `roleta`
--
ALTER TABLE `roleta`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `seguradora`
--
ALTER TABLE `seguradora`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `sempresas`
--
ALTER TABLE `sempresas`
  ADD PRIMARY KEY (`empresa_id`),
  ADD UNIQUE KEY `empresa_id` (`empresa_id`),
  ADD KEY `empresa_id_2` (`empresa_id`);

--
-- Ýndices de tabela `separouitem`
--
ALTER TABLE `separouitem`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `serial`
--
ALTER TABLE `serial`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `sistemas`
--
ALTER TABLE `sistemas`
  ADD PRIMARY KEY (`sistema_id`),
  ADD UNIQUE KEY `sistema_id` (`sistema_id`),
  ADD KEY `sistema_id_2` (`sistema_id`);

--
-- Ýndices de tabela `spyligacao`
--
ALTER TABLE `spyligacao`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `spysms`
--
ALTER TABLE `spysms`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `s_ban`
--
ALTER TABLE `s_ban`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `tantixiter`
--
ALTER TABLE `tantixiter`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `territorio`
--
ALTER TABLE `territorio`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `territorios`
--
ALTER TABLE `territorios`
  ADD PRIMARY KEY (`territorio_id`),
  ADD UNIQUE KEY `territorio_id` (`territorio_id`),
  ADD KEY `territorio_id_2` (`territorio_id`);

--
-- Ýndices de tabela `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `transferiudinheiro`
--
ALTER TABLE `transferiudinheiro`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `transferiuitem`
--
ALTER TABLE `transferiuitem`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `trocouskin`
--
ALTER TABLE `trocouskin`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `tutorial`
--
ALTER TABLE `tutorial`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `usoudinheiro`
--
ALTER TABLE `usoudinheiro`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `valorizacaoouros`
--
ALTER TABLE `valorizacaoouros`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `veiculos_multas`
--
ALTER TABLE `veiculos_multas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `idx_placa_data` (`placa`,`data`);

--
-- Ýndices de tabela `vendamoeda`
--
ALTER TABLE `vendamoeda`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `vendanick`
--
ALTER TABLE `vendanick`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `vipretirado`
--
ALTER TABLE `vipretirado`
  ADD PRIMARY KEY (`id`);

--
-- Ýndices de tabela `youtubers`
--
ALTER TABLE `youtubers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `abriucaixa`
--
ALTER TABLE `abriucaixa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `acessorios`
--
ALTER TABLE `acessorios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=782;

--
-- AUTO_INCREMENT de tabela `administracao`
--
ALTER TABLE `administracao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `administracaodiretor`
--
ALTER TABLE `administracaodiretor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `administracaodono`
--
ALTER TABLE `administracaodono`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `administracaofundador`
--
ALTER TABLE `administracaofundador`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `administracaomaster`
--
ALTER TABLE `administracaomaster`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `agendados`
--
ALTER TABLE `agendados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT de tabela `antiabuso`
--
ALTER TABLE `antiabuso`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anuncio`
--
ALTER TABLE `anuncio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anuncioitens`
--
ALTER TABLE `anuncioitens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anunciomoedas`
--
ALTER TABLE `anunciomoedas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anuncionoticia`
--
ALTER TABLE `anuncionoticia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anuncioserver`
--
ALTER TABLE `anuncioserver`
  MODIFY `AnuncioID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anuncios_itens`
--
ALTER TABLE `anuncios_itens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT de tabela `anuncios_moedas`
--
ALTER TABLE `anuncios_moedas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT de tabela `ativacoes`
--
ALTER TABLE `ativacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2007;

--
-- AUTO_INCREMENT de tabela `ativacoesloja`
--
ALTER TABLE `ativacoesloja`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `atividades`
--
ALTER TABLE `atividades`
  MODIFY `atividade_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4489;

--
-- AUTO_INCREMENT de tabela `autuacoescrimes`
--
ALTER TABLE `autuacoescrimes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `autuacoesmultas`
--
ALTER TABLE `autuacoesmultas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `avisoadmin`
--
ALTER TABLE `avisoadmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ban`
--
ALTER TABLE `ban`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `banidos`
--
ALTER TABLE `banidos`
  MODIFY `ban_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT de tabela `bantemp`
--
ALTER TABLE `bantemp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `baus`
--
ALTER TABLE `baus`
  MODIFY `bau_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `beneficiovencido`
--
ALTER TABLE `beneficiovencido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `beta`
--
ALTER TABLE `beta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `blockan`
--
ALTER TABLE `blockan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `blockarmas`
--
ALTER TABLE `blockarmas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `bug`
--
ALTER TABLE `bug`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cadeia`
--
ALTER TABLE `cadeia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `caixas`
--
ALTER TABLE `caixas`
  MODIFY `caixa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `carandiru`
--
ALTER TABLE `carandiru`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `carandiruagendado`
--
ALTER TABLE `carandiruagendado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `carandirudesagendados`
--
ALTER TABLE `carandirudesagendados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `casavendida`
--
ALTER TABLE `casavendida`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatadmin`
--
ALTER TABLE `chatadmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chataovivo`
--
ALTER TABLE `chataovivo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatarena`
--
ALTER TABLE `chatarena`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatatendimento`
--
ALTER TABLE `chatatendimento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatcq`
--
ALTER TABLE `chatcq`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatcs`
--
ALTER TABLE `chatcs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatdep`
--
ALTER TABLE `chatdep`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatdesmanche`
--
ALTER TABLE `chatdesmanche`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatemprego`
--
ALTER TABLE `chatemprego`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatevento`
--
ALTER TABLE `chatevento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatfamilia`
--
ALTER TABLE `chatfamilia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chathelper`
--
ALTER TABLE `chathelper`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chathelperadmin`
--
ALTER TABLE `chathelperadmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatlanhouse`
--
ALTER TABLE `chatlanhouse`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatlider`
--
ALTER TABLE `chatlider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatlocutor`
--
ALTER TABLE `chatlocutor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatlog`
--
ALTER TABLE `chatlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatnoob`
--
ALTER TABLE `chatnoob`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatnovato`
--
ALTER TABLE `chatnovato`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatorganizacao`
--
ALTER TABLE `chatorganizacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatsocio`
--
ALTER TABLE `chatsocio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `chatvip`
--
ALTER TABLE `chatvip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cnn`
--
ALTER TABLE `cnn`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cofrecasa`
--
ALTER TABLE `cofrecasa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `colocouacessorio`
--
ALTER TABLE `colocouacessorio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `colocoubau`
--
ALTER TABLE `colocoubau`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `colocougrafite`
--
ALTER TABLE `colocougrafite`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `colocouitemportamala`
--
ALTER TABLE `colocouitemportamala`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `colocouobjeto`
--
ALTER TABLE `colocouobjeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `colocouportao`
--
ALTER TABLE `colocouportao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `comandos`
--
ALTER TABLE `comandos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `combates`
--
ALTER TABLE `combates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `comprarloja`
--
ALTER TABLE `comprarloja`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `concecars`
--
ALTER TABLE `concecars`
  MODIFY `conce_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=376;

--
-- AUTO_INCREMENT de tabela `concessionaria`
--
ALTER TABLE `concessionaria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `conexao`
--
ALTER TABLE `conexao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contadeletada`
--
ALTER TABLE `contadeletada`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contasuspeita`
--
ALTER TABLE `contasuspeita`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `contatos`
--
ALTER TABLE `contatos`
  MODIFY `contato_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `crash`
--
ALTER TABLE `crash`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cupom`
--
ALTER TABLE `cupom`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `depositarempresa`
--
ALTER TABLE `depositarempresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `desban`
--
ALTER TABLE `desban`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `desbanall`
--
ALTER TABLE `desbanall`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `desbanimentovip`
--
ALTER TABLE `desbanimentovip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `desmanches`
--
ALTER TABLE `desmanches`
  MODIFY `desmanche_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `despesa`
--
ALTER TABLE `despesa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `deuacessorio`
--
ALTER TABLE `deuacessorio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `deuvip`
--
ALTER TABLE `deuvip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `dinheirosujo`
--
ALTER TABLE `dinheirosujo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `discord_doacoes_log`
--
ALTER TABLE `discord_doacoes_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1940;

--
-- AUTO_INCREMENT de tabela `divulgou`
--
ALTER TABLE `divulgou`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `doacoes_discord`
--
ALTER TABLE `doacoes_discord`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `dropougrana`
--
ALTER TABLE `dropougrana`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `dropouitem`
--
ALTER TABLE `dropouitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `duvida`
--
ALTER TABLE `duvida`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `editar`
--
ALTER TABLE `editar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `editaroff`
--
ALTER TABLE `editaroff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `equipe_admins`
--
ALTER TABLE `equipe_admins`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de tabela `equipe_youtubers`
--
ALTER TABLE `equipe_youtubers`
  MODIFY `yt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `errousenha`
--
ALTER TABLE `errousenha`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estatisticas`
--
ALTER TABLE `estatisticas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `familias`
--
ALTER TABLE `familias`
  MODIFY `familia_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `fixados`
--
ALTER TABLE `fixados`
  MODIFY `fixado_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5307;

--
-- AUTO_INCREMENT de tabela `gmx`
--
ALTER TABLE `gmx`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `grafites`
--
ALTER TABLE `grafites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `grana`
--
ALTER TABLE `grana`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardouacessorio`
--
ALTER TABLE `guardouacessorio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardoubau`
--
ALTER TABLE `guardoubau`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardougrafite`
--
ALTER TABLE `guardougrafite`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardouitembau`
--
ALTER TABLE `guardouitembau`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardouitemcasa`
--
ALTER TABLE `guardouitemcasa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardouobjeto`
--
ALTER TABLE `guardouobjeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `guardouportao`
--
ALTER TABLE `guardouportao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `imobiliaria`
--
ALTER TABLE `imobiliaria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `juntouitem`
--
ALTER TABLE `juntouitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `kick`
--
ALTER TABLE `kick`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lider`
--
ALTER TABLE `lider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lideres`
--
ALTER TABLE `lideres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lideresfamilias`
--
ALTER TABLE `lideresfamilias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `log_trade`
--
ALTER TABLE `log_trade`
  MODIFY `trade_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=765;

--
-- AUTO_INCREMENT de tabela `loja`
--
ALTER TABLE `loja`
  MODIFY `loja_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `loja_free`
--
ALTER TABLE `loja_free`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `lojaobjeto`
--
ALTER TABLE `lojaobjeto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `loja_vip`
--
ALTER TABLE `loja_vip`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `maconhas`
--
ALTER TABLE `maconhas`
  MODIFY `maconha_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=233;

--
-- AUTO_INCREMENT de tabela `meavalie`
--
ALTER TABLE `meavalie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `moedas`
--
ALTER TABLE `moedas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `moedasagendadas`
--
ALTER TABLE `moedasagendadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `moveis`
--
ALTER TABLE `moveis`
  MODIFY `movel_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT de tabela `moveuitem`
--
ALTER TABLE `moveuitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `nick`
--
ALTER TABLE `nick`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1373;

--
-- AUTO_INCREMENT de tabela `numeropersonalizado`
--
ALTER TABLE `numeropersonalizado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `objetos`
--
ALTER TABLE `objetos`
  MODIFY `objeto_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=276;

--
-- AUTO_INCREMENT de tabela `old`
--
ALTER TABLE `old`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `ouros`
--
ALTER TABLE `ouros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pagamentos`
--
ALTER TABLE `pagamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `particularadmin`
--
ALTER TABLE `particularadmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pegoucaixa`
--
ALTER TABLE `pegoucaixa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pegouitem`
--
ALTER TABLE `pegouitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `performance_metrics`
--
ALTER TABLE `performance_metrics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `players`
--
ALTER TABLE `players`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2018;

--
-- AUTO_INCREMENT de tabela `portoes`
--
ALTER TABLE `portoes`
  MODIFY `portao_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

--
-- AUTO_INCREMENT de tabela `pregos`
--
ALTER TABLE `pregos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `prisoesefetuadas`
--
ALTER TABLE `prisoesefetuadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `promocaoadmin`
--
ALTER TABLE `promocaoadmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `promocaodj`
--
ALTER TABLE `promocaodj`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `promocaohelper`
--
ALTER TABLE `promocaohelper`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `punidosaimbot`
--
ALTER TABLE `punidosaimbot`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `radinho`
--
ALTER TABLE `radinho`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `recebeumoeda`
--
ALTER TABLE `recebeumoeda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `recuperarsenha`
--
ALTER TABLE `recuperarsenha`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `registro`
--
ALTER TABLE `registro`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `registrofamilia`
--
ALTER TABLE `registrofamilia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `relatorio`
--
ALTER TABLE `relatorio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `report`
--
ALTER TABLE `report`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `retirouitembau`
--
ALTER TABLE `retirouitembau`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `retirouitemcasa`
--
ALTER TABLE `retirouitemcasa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `retirouitemportamala`
--
ALTER TABLE `retirouitemportamala`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `revendedora`
--
ALTER TABLE `revendedora`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `rifa`
--
ALTER TABLE `rifa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `rifas`
--
ALTER TABLE `rifas`
  MODIFY `rifa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `rifas_numeros`
--
ALTER TABLE `rifas_numeros`
  MODIFY `rifa_numero` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `roleta`
--
ALTER TABLE `roleta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `seguradora`
--
ALTER TABLE `seguradora`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `separouitem`
--
ALTER TABLE `separouitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `serial`
--
ALTER TABLE `serial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `spyligacao`
--
ALTER TABLE `spyligacao`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `spysms`
--
ALTER TABLE `spysms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `s_ban`
--
ALTER TABLE `s_ban`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tantixiter`
--
ALTER TABLE `tantixiter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `territorio`
--
ALTER TABLE `territorio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2907;

--
-- AUTO_INCREMENT de tabela `transferiudinheiro`
--
ALTER TABLE `transferiudinheiro`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transferiuitem`
--
ALTER TABLE `transferiuitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `trocouskin`
--
ALTER TABLE `trocouskin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tutorial`
--
ALTER TABLE `tutorial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usoudinheiro`
--
ALTER TABLE `usoudinheiro`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `valorizacaoouros`
--
ALTER TABLE `valorizacaoouros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `veiculos_multas`
--
ALTER TABLE `veiculos_multas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1940;

--
-- AUTO_INCREMENT de tabela `vendamoeda`
--
ALTER TABLE `vendamoeda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vendanick`
--
ALTER TABLE `vendanick`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `vipretirado`
--
ALTER TABLE `vipretirado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `youtubers`
--
ALTER TABLE `youtubers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

DELIMITER $$
--
-- Eventos
--
DROP EVENT IF EXISTS `daily_cleanup`;

CREATE DEFINER=`root`@`localhost` EVENT `daily_cleanup` ON SCHEDULE EVERY 1 DAY STARTS '2025-07-05 04:20:22' ON COMPLETION NOT PRESERVE ENABLE DO CALL cleanup_old_data()$$

DELIMITER ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
