-- =========================================================
-- init.sql — Banco de dados do "SIGAA Legado"
-- Executado automaticamente pelo entrypoint.sh na primeira
-- inicialização do container (mysql < init.sql)
-- =========================================================

CREATE DATABASE IF NOT EXISTS sigaa_legado
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE sigaa_legado;

-- ---------------------------------------------------------
-- Tabela: usuarios
-- Representa os usuários da aplicação legada. Por má prática
-- do sysadmin, essa mesma tabela também guarda a conta de
-- serviço "aluno.monitor", usada para automatizar o
-- processamento de notas no sistema operacional — e é essa
-- reutilização indevida de credenciais que o jogador explora.
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuarios (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nome    VARCHAR(100) NOT NULL,
    login   VARCHAR(50)  NOT NULL UNIQUE,
    senha   VARCHAR(100) NOT NULL,   -- texto puro, de propósito (vulnerabilidade documentada)
    cargo   VARCHAR(30)  NOT NULL
) ENGINE=InnoDB;

INSERT IGNORE INTO usuarios (nome, login, senha, cargo) VALUES
    ('Prof. Ricardo Silva',        'professor.silva', 'professor123',     'professor'),
    ('Coordenação Acadêmica TAC',  'coord.tac',        'coordTAC#2025',    'coordenador'),
    ('Monitor de Matrículas',      'aluno.monitor',    'matriculaUnB2026', 'sistema');

-- ---------------------------------------------------------
-- Tabela: matriculas
-- Registros de matrícula/menção dos alunos. É a tabela
-- "legítima" consultada por matriculas.php — e o alvo direto
-- do SQLi. Tem o mesmo número de colunas que `usuarios`
-- (5), permitindo um UNION-based SQLi limpo, sem padding
-- de NULLs.
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS matriculas (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    aluno       VARCHAR(100) NOT NULL,
    matricula   VARCHAR(20)  NOT NULL UNIQUE,
    mencao      VARCHAR(10)  NOT NULL,
    disciplina  VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

INSERT IGNORE INTO matriculas (aluno, matricula, mencao, disciplina) VALUES
    ('Gabriel Augusto Ferreira',   '190012345', 'MM', 'Cálculo 1'),
    ('Mariana Costa Lima',         '190023456', 'SS', 'Arquitetura de Computadores'),
    ('Pedro Henrique Souza',      '200034567', 'MI', 'Estrutura de Dados'),
    ('João Victor Almeida',        '200045678', 'II', 'Técnicas de Ataque e Contramedidas'),
    ('Fernanda Oliveira Santos',   '200056789', 'SS', 'Redes de Computadores'),
    ('Lucas Martins Pereira',      '210067890', 'MM', 'Sistemas Operacionais'),
    ('Camila Rodrigues Alves',     '210078901', 'MS', 'Engenharia de Software'),
    ('Rafael Nunes Barbosa',       '220089012', 'SR', 'Banco de Dados');

-- ---------------------------------------------------------
-- Usuário de banco dedicado à aplicação (princípio do menor
-- privilégio). O config.php usa esta credencial, nunca root.
-- ---------------------------------------------------------
CREATE USER IF NOT EXISTS 'sigaa_app'@'localhost' IDENTIFIED BY 'App_Sigaa_2026!';
CREATE USER IF NOT EXISTS 'sigaa_app'@'127.0.0.1' IDENTIFIED BY 'App_Sigaa_2026!';

GRANT SELECT ON sigaa_legado.usuarios   TO 'sigaa_app'@'localhost';
GRANT SELECT ON sigaa_legado.matriculas TO 'sigaa_app'@'localhost';
GRANT SELECT ON sigaa_legado.usuarios   TO 'sigaa_app'@'127.0.0.1';
GRANT SELECT ON sigaa_legado.matriculas TO 'sigaa_app'@'127.0.0.1';

FLUSH PRIVILEGES;