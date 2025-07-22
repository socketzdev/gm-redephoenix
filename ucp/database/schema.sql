-- Phoenix OMP - Schema do Banco de Dados
-- Baseado no sistema do BPS

-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS phoenix_ucp CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE phoenix_ucp;

-- Tabela de usuários
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('player', 'admin', 'moderator') DEFAULT 'player',
    status ENUM('active', 'banned', 'suspended') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    login_attempts INT DEFAULT 0,
    locked_until TIMESTAMP NULL,
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_status (status)
);

-- Tabela de personagens
CREATE TABLE characters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    level INT DEFAULT 1,
    respect INT DEFAULT 0,
    experience BIGINT DEFAULT 0,
    money DECIMAL(15,2) DEFAULT 0.00,
    bank DECIMAL(15,2) DEFAULT 0.00,
    gold INT DEFAULT 0,
    phone VARCHAR(20) DEFAULT '',
    email VARCHAR(100) DEFAULT '',
    skin_id INT DEFAULT 0,
    pos_x FLOAT DEFAULT 0.0,
    pos_y FLOAT DEFAULT 0.0,
    pos_z FLOAT DEFAULT 0.0,
    interior INT DEFAULT 0,
    virtual_world INT DEFAULT 0,
    health FLOAT DEFAULT 100.0,
    armor FLOAT DEFAULT 0.0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_name (name),
    INDEX idx_level (level)
);

-- Tabela de propriedades
CREATE TABLE properties (
    id INT AUTO_INCREMENT PRIMARY KEY,
    character_id INT NOT NULL,
    type ENUM('house', 'business', 'garage') NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    value DECIMAL(15,2) NOT NULL,
    pos_x FLOAT NOT NULL,
    pos_y FLOAT NOT NULL,
    pos_z FLOAT NOT NULL,
    interior INT DEFAULT 0,
    virtual_world INT DEFAULT 0,
    locked BOOLEAN DEFAULT TRUE,
    owner_name VARCHAR(50) DEFAULT '',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (character_id) REFERENCES characters(id) ON DELETE CASCADE,
    INDEX idx_character_id (character_id),
    INDEX idx_type (type),
    INDEX idx_owner (owner_name)
);

-- Tabela de veículos
CREATE TABLE vehicles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    character_id INT NOT NULL,
    model_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    plate VARCHAR(10) UNIQUE NOT NULL,
    color1 INT DEFAULT 0,
    color2 INT DEFAULT 0,
    health FLOAT DEFAULT 1000.0,
    fuel FLOAT DEFAULT 100.0,
    mileage FLOAT DEFAULT 0.0,
    pos_x FLOAT NOT NULL,
    pos_y FLOAT NOT NULL,
    pos_z FLOAT NOT NULL,
    angle FLOAT DEFAULT 0.0,
    interior INT DEFAULT 0,
    virtual_world INT DEFAULT 0,
    locked BOOLEAN DEFAULT TRUE,
    engine BOOLEAN DEFAULT FALSE,
    lights BOOLEAN DEFAULT FALSE,
    alarm BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (character_id) REFERENCES characters(id) ON DELETE CASCADE,
    INDEX idx_character_id (character_id),
    INDEX idx_plate (plate),
    INDEX idx_model (model_id)
);

-- Tabela de organizações
CREATE TABLE organizations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    type ENUM('gang', 'mafia', 'company', 'government') NOT NULL,
    description TEXT,
    leader_id INT,
    max_members INT DEFAULT 50,
    money DECIMAL(15,2) DEFAULT 0.00,
    bank DECIMAL(15,2) DEFAULT 0.00,
    respect INT DEFAULT 0,
    color VARCHAR(7) DEFAULT '#df5454',
    logo_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (leader_id) REFERENCES characters(id) ON DELETE SET NULL,
    INDEX idx_name (name),
    INDEX idx_type (type),
    INDEX idx_leader (leader_id)
);

-- Tabela de membros de organizações
CREATE TABLE organization_members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    organization_id INT NOT NULL,
    character_id INT NOT NULL,
    rank ENUM('member', 'officer', 'leader') DEFAULT 'member',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (organization_id) REFERENCES organizations(id) ON DELETE CASCADE,
    FOREIGN KEY (character_id) REFERENCES characters(id) ON DELETE CASCADE,
    UNIQUE KEY unique_member (organization_id, character_id),
    INDEX idx_org_id (organization_id),
    INDEX idx_char_id (character_id)
);

-- Tabela de logs
CREATE TABLE logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    character_id INT,
    action VARCHAR(100) NOT NULL,
    description TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (character_id) REFERENCES characters(id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_character_id (character_id),
    INDEX idx_action (action),
    INDEX idx_created_at (created_at)
);

-- Tabela de configurações
CREATE TABLE settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(100) NOT NULL UNIQUE,
    setting_value TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_key (setting_key)
);

-- Tabela de notificações
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type ENUM('info', 'success', 'warning', 'error') DEFAULT 'info',
    read_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_read (read_at),
    INDEX idx_created_at (created_at)
);

-- Inserir configurações padrão
INSERT INTO settings (setting_key, setting_value, description) VALUES
('site_name', 'Phoenix OMP', 'Nome do servidor'),
('site_description', 'O melhor servidor RPG do SA:MP', 'Descrição do servidor'),
('max_characters_per_user', '3', 'Máximo de personagens por usuário'),
('starting_money', '1000.00', 'Dinheiro inicial para novos personagens'),
('starting_bank', '5000.00', 'Dinheiro no banco inicial'),
('respect_gain_rate', '1', 'Taxa de ganho de respeito'),
('maintenance_mode', '0', 'Modo manutenção (0=off, 1=on)'),
('registration_enabled', '1', 'Registro habilitado (0=off, 1=on)');

-- Inserir usuário administrador padrão
-- Senha: admin123 (hash bcrypt)
INSERT INTO users (username, email, password, role) VALUES
('admin', 'admin@phoenixomp.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

-- Inserir personagem padrão para o admin
INSERT INTO characters (user_id, name, level, respect, money, bank, gold) VALUES
(1, 'Administrador', 100, 100, 1000000.00, 5000000.00, 10000);

-- Inserir organização padrão
INSERT INTO organizations (name, type, description, leader_id, color) VALUES
('Phoenix Staff', 'government', 'Equipe administrativa do Phoenix OMP', 1, '#df5454');

-- Inserir membro da organização
INSERT INTO organization_members (organization_id, character_id, rank) VALUES
(1, 1, 'leader');

-- Criar índices adicionais para performance
CREATE INDEX idx_characters_user_level ON characters(user_id, level);
CREATE INDEX idx_properties_character_type ON properties(character_id, type);
CREATE INDEX idx_vehicles_character_model ON vehicles(character_id, model_id);
CREATE INDEX idx_logs_user_action_time ON logs(user_id, action, created_at);
CREATE INDEX idx_notifications_user_unread ON notifications(user_id, read_at);

-- Comentários das tabelas
ALTER TABLE users COMMENT = 'Tabela de usuários do sistema';
ALTER TABLE characters COMMENT = 'Tabela de personagens dos jogadores';
ALTER TABLE properties COMMENT = 'Tabela de propriedades (casas, negócios, etc.)';
ALTER TABLE vehicles COMMENT = 'Tabela de veículos dos jogadores';
ALTER TABLE organizations COMMENT = 'Tabela de organizações (gangs, empresas, etc.)';
ALTER TABLE organization_members COMMENT = 'Tabela de membros das organizações';
ALTER TABLE logs COMMENT = 'Tabela de logs do sistema';
ALTER TABLE settings COMMENT = 'Tabela de configurações do sistema';
ALTER TABLE notifications COMMENT = 'Tabela de notificações dos usuários'; 