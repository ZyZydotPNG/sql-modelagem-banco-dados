-- =================================================================
-- SCRIPT 01: CRIAÇÃO DAS TABELAS (DDL) E INSERÇÃO DE DADOS (INSERT)
-- SGBD de Referência: PostgreSQL
-- =================================================================

-- 1. CRIAÇÃO DAS TABELAS (DDL)

-- Tabela ONG
CREATE TABLE ONG (
    id_ong SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL,
    missao TEXT,
    contato VARCHAR(100)
);

-- Tabela PROJETO
CREATE TABLE PROJETO (
    id_projeto SERIAL PRIMARY KEY,
    id_ong INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT,
    meta_arrecadacao DECIMAL(10, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'Ativo',
    FOREIGN KEY (id_ong) REFERENCES ONG(id_ong) ON DELETE CASCADE
);

-- Tabela DOADOR
CREATE TABLE DOADOR (
    id_doador SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

-- Tabela VOLUNTARIO
CREATE TABLE VOLUNTARIO (
    id_voluntario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    habilidades TEXT,
    disponibilidade VARCHAR(50)
);

-- Tabela DOACAO
CREATE TABLE DOACAO (
    id_doacao SERIAL PRIMARY KEY,
    id_doador INT NOT NULL,
    id_projeto INT NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    data_doacao TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    forma_pagamento VARCHAR(50),
    FOREIGN KEY (id_doador) REFERENCES DOADOR(id_doador) ON DELETE RESTRICT,
    FOREIGN KEY (id_projeto) REFERENCES PROJETO(id_projeto) ON DELETE RESTRICT
);

-- Tabela ATIVIDADE_VOLUNTARIADO (Tabela Associativa para N:N entre VOLUNTARIO e PROJETO)
CREATE TABLE ATIVIDADE_VOLUNTARIADO (
    id_atividade SERIAL PRIMARY KEY,
    id_voluntario INT NOT NULL,
    id_projeto INT NOT NULL,
    data_atividade DATE NOT NULL,
    horas_registradas DECIMAL(4, 2) NOT NULL,
    descricao TEXT,
    FOREIGN KEY (id_voluntario) REFERENCES VOLUNTARIO(id_voluntario) ON DELETE RESTRICT,
    FOREIGN KEY (id_projeto) REFERENCES PROJETO(id_projeto) ON DELETE RESTRICT
);

-- Tabela RELATORIO_IMPACTO
CREATE TABLE RELATORIO_IMPACTO (
    id_relatorio SERIAL PRIMARY KEY,
    id_projeto INT NOT NULL,
    data_publicacao DATE NOT NULL,
    descricao_uso_recursos TEXT,
    link_midia VARCHAR(255),
    FOREIGN KEY (id_projeto) REFERENCES PROJETO(id_projeto) ON DELETE CASCADE
);

-- 2. INSERÇÃO DE DADOS (DML - INSERT)

-- Inserir ONGs
INSERT INTO ONG (nome, cnpj, missao, contato) VALUES
('Solidariedade Sem Fronteiras', '11.111.111/0001-11', 'Promover a inclusão social e o desenvolvimento comunitário.', 'contato@ssf.org'),
('Amigos da Natureza', '22.222.222/0001-22', 'Proteger o meio ambiente e educar para a sustentabilidade.', 'natureza@amigos.com');

-- Inserir Projetos
INSERT INTO PROJETO (id_ong, titulo, descricao, meta_arrecadacao, status) VALUES
(1, 'Cozinha Comunitária', 'Fornecer refeições diárias para famílias em situação de vulnerabilidade.', 15000.00, 'Ativo'),
(1, 'Capacitação Digital', 'Oferecer cursos de informática básica para jovens.', 5000.00, 'Concluído'),
(2, 'Reflorestamento Urbano', 'Plantio de 1000 mudas em áreas degradadas da cidade.', 8000.00, 'Ativo');

-- Inserir Doadores
INSERT INTO DOADOR (nome, cpf, email, telefone) VALUES
('Matheus Silva', '123.456.789-00', 'matheus.silva@email.com', '(11) 98765-4321'),
('Ana Oliveira', '987.654.321-00', 'ana.oliveira@email.com', '(21) 99887-7665'),
('Empresa Beta', NULL, 'contato@beta.com', '(31) 3333-4444');

-- Inserir Voluntários
INSERT INTO VOLUNTARIO (nome, email, habilidades, disponibilidade) VALUES
('Carlos Santos', 'carlos.santos@email.com', 'Culinária, Logística', 'Fins de Semana'),
('Fernanda Lima', 'fernanda.lima@email.com', 'Programação, Design', 'Dias de Semana'),
('Pedro Rocha', 'pedro.rocha@email.com', 'Jardinagem, Educação Ambiental', 'Qualquer dia');

-- Inserir Doações
INSERT INTO DOACAO (id_doador, id_projeto, valor, forma_pagamento) VALUES
(1, 1, 100.00, 'Cartão de Crédito'),
(2, 1, 50.00, 'PIX'),
(3, 3, 500.00, 'Transferência Bancária'),
(1, 2, 25.00, 'PIX');

-- Inserir Atividades de Voluntariado
INSERT INTO ATIVIDADE_VOLUNTARIADO (id_voluntario, id_projeto, data_atividade, horas_registradas, descricao) VALUES
(1, 1, '2025-10-05', 4.5, 'Auxílio no preparo das refeições da Cozinha Comunitária.'),
(2, 2, '2025-10-10', 8.0, 'Desenvolvimento de material didático para o curso de informática.'),
(3, 3, '2025-10-15', 6.0, 'Plantio de mudas no Parque Central.');
