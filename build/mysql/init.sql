CREATE DATABASE IF NOT EXISTS sigaa_legado
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE sigaa_legado;

-- ---------------------------------------------------------
-- usuario: credenciais de login de qualquer pessoa no sistema
-- (professor, aluno, monitor — todos compartilham essa base,
-- reforçando o tema de reuso indevido de credenciais)
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuario (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nome     VARCHAR(100) NOT NULL,
    username VARCHAR(50)  NOT NULL UNIQUE,
    senha    VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- professor: aponta para usuario
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS professor (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- aluno: aponta para usuario. nota = nota atual na disciplina
-- (simplificação: aqui 1 aluno = 1 nota, suficiente para o
-- escopo do CTF; num sistema real seria por matrícula/turma)
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS aluno (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    matricula  VARCHAR(20) NOT NULL UNIQUE,
    nota       VARCHAR(10) NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- turma: aponta para professor + nome da disciplina
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS turma (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    disciplina    VARCHAR(100) NOT NULL,
    professor_id  INT NOT NULL,
    FOREIGN KEY (professor_id) REFERENCES professor(id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- monitor: aponta para aluno + turma
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS monitor (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id  INT NOT NULL,
    turma_id  INT NOT NULL,
    FOREIGN KEY (aluno_id) REFERENCES aluno(id),
    FOREIGN KEY (turma_id) REFERENCES turma(id)
) ENGINE=InnoDB;

-- ===========================================================
-- Dados
-- ===========================================================

INSERT IGNORE INTO usuario (nome, username, senha) VALUES
    ('Prof. Ricardo Silva',        'professor.silva', 'professor123'),
    ('Prof. Camila Duarte',        'professor.camila', 'Prof@2025'),
    ('Joao Victor Almeida',        'joao.victor',       'joaoV2024'),
    ('Fernanda Oliveira Santos',   'fernanda.santos',   'fernandaSS2024'),
    ('Lucas Martins Pereira',      'lucas.pereira',     'lucasMM2024'),
    ('Monitor da Disciplina TAC',  'aluno.monitor',     'matriculaUnB2026');

INSERT IGNORE INTO professor (usuario_id) VALUES
    (1),  -- professor.silva
    (2);  -- professor.camila (decoy)

INSERT IGNORE INTO aluno (usuario_id, matricula, nota) VALUES
    (3, '200045678', '2.0'),   -- João Victor (precisa de nota máxima)
    (4, '200056789', '8.5'),   -- Fernanda (decoy)
    (5, '210067890', '6.0'),   -- Lucas (decoy)
    (6, '190099999', '10.0');  -- aluno.monitor (já é monitor, nota máxima)

INSERT IGNORE INTO turma (disciplina, professor_id) VALUES
    ('Técnicas de Ataque e Contramedidas', 1),  -- TAC, prof. Ricardo
    ('Redes de Computadores',               2); -- decoy

INSERT IGNORE INTO monitor (aluno_id, turma_id) VALUES
    (4, 1),  -- aluno.monitor é monitor de TAC (o alvo real)
    (3, 2);  -- Lucas é monitor de Redes (decoy, ruído)

-- ===========================================================
-- Usuário de aplicação (menor privilégio)
-- ===========================================================
CREATE USER IF NOT EXISTS 'sigaa_app'@'localhost' IDENTIFIED BY 'App_Sigaa_2026!';
CREATE USER IF NOT EXISTS 'sigaa_app'@'127.0.0.1' IDENTIFIED BY 'App_Sigaa_2026!';

GRANT SELECT ON sigaa_legado.usuario   TO 'sigaa_app'@'localhost';
GRANT SELECT ON sigaa_legado.professor TO 'sigaa_app'@'localhost';
GRANT SELECT ON sigaa_legado.aluno     TO 'sigaa_app'@'localhost';
GRANT SELECT ON sigaa_legado.turma     TO 'sigaa_app'@'localhost';
GRANT SELECT ON sigaa_legado.monitor   TO 'sigaa_app'@'localhost';

GRANT SELECT ON sigaa_legado.usuario   TO 'sigaa_app'@'127.0.0.1';
GRANT SELECT ON sigaa_legado.professor TO 'sigaa_app'@'127.0.0.1';
GRANT SELECT ON sigaa_legado.aluno     TO 'sigaa_app'@'127.0.0.1';
GRANT SELECT ON sigaa_legado.turma     TO 'sigaa_app'@'127.0.0.1';
GRANT SELECT ON sigaa_legado.monitor   TO 'sigaa_app'@'127.0.0.1';

FLUSH PRIVILEGES;