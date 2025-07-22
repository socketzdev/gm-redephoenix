-- Criar banco de dados para Rede Phoenix
CREATE DATABASE IF NOT EXISTS `database` 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_general_ci;

-- Selecionar o banco
USE `database`;

-- Verificar se foi criado
SELECT DATABASE() as current_database; 