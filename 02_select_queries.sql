-- =================================================================
-- SCRIPT 02: CONSULTAS (DML - SELECT)
-- =================================================================

-- 1. Consulta Simples: Selecionar todos os projetos ativos, ordenados pela meta de arrecadação (decrescente).
SELECT
    titulo,
    meta_arrecadacao,
    status
FROM
    PROJETO
WHERE
    status = 'Ativo'
ORDER BY
    meta_arrecadacao DESC;

-- 2. Consulta com JOIN: Listar todas as doações, mostrando o nome do doador e o título do projeto.
SELECT
    D.nome AS nome_doador,
    P.titulo AS titulo_projeto,
    O.nome AS nome_ong,
    DO.valor,
    DO.data_doacao
FROM
    DOACAO DO
JOIN
    DOADOR D ON DO.id_doador = D.id_doador
JOIN
    PROJETO P ON DO.id_projeto = P.id_projeto
JOIN
    ONG O ON P.id_ong = O.id_ong
ORDER BY
    DO.data_doacao DESC;

-- 3. Consulta com Agregação e GROUP BY: Calcular o total arrecadado por projeto.
SELECT
    P.titulo AS titulo_projeto,
    SUM(DO.valor) AS total_arrecadado,
    P.meta_arrecadacao
FROM
    PROJETO P
LEFT JOIN
    DOACAO DO ON P.id_projeto = DO.id_projeto
GROUP BY
    P.id_projeto, P.titulo, P.meta_arrecadacao
ORDER BY
    total_arrecadado DESC;

-- 4. Consulta com WHERE e LIKE: Encontrar voluntários com habilidade em 'Programação'.
SELECT
    nome,
    email,
    habilidades
FROM
    VOLUNTARIO
WHERE
    habilidades LIKE '%Programação%';

-- 5. Consulta com LIMIT e OFFSET: Listar as 2 ONGs mais antigas (assumindo que o ID reflete a ordem de criação).
SELECT
    nome,
    cnpj,
    missao
FROM
    ONG
ORDER BY
    id_ong ASC
LIMIT 2;
