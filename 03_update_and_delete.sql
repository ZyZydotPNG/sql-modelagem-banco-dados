-- =================================================================
-- SCRIPT 03: MANIPULAÇÃO DE DADOS (DML - UPDATE E DELETE)
-- =================================================================

-- 1. UPDATE: Atualizar o status de um projeto que atingiu sua meta (exemplo: Projeto 'Cozinha Comunitária' - ID 1)
-- Supondo que o total arrecadado (150.00) ainda não atingiu a meta (15000.00).
-- Vamos simular que a meta foi atingida para o Projeto 2 ('Capacitação Digital')
UPDATE PROJETO
SET
    status = 'Concluído'
WHERE
    id_projeto = 2;

-- 2. UPDATE: Corrigir o telefone de um doador específico (exemplo: Matheus Silva - ID 1)
UPDATE DOADOR
SET
    telefone = '(11) 99999-8888'
WHERE
    id_doador = 1;

-- 3. UPDATE: Aumentar em 10% as horas registradas em atividades de voluntariado que ocorreram antes de uma data específica.
UPDATE ATIVIDADE_VOLUNTARIADO
SET
    horas_registradas = horas_registradas * 1.10
WHERE
    data_atividade < '2025-10-10';

-- 4. DELETE: Remover uma doação de baixo valor (exemplo: doação de 25.00)
DELETE FROM DOACAO
WHERE
    valor = 25.00;

-- 5. DELETE: Remover um voluntário que não está mais disponível (exemplo: Pedro Rocha - ID 3)
-- A restrição ON DELETE RESTRICT na tabela ATIVIDADE_VOLUNTARIADO impedirá a exclusão se houver atividades registradas.
-- Para que o DELETE funcione, primeiro devemos remover as atividades.
DELETE FROM ATIVIDADE_VOLUNTARIADO
WHERE
    id_voluntario = 3;

DELETE FROM VOLUNTARIO
WHERE
    id_voluntario = 3;

-- 6. DELETE: Remover uma ONG que encerrou suas atividades (exemplo: Amigos da Natureza - ID 2)
-- A restrição ON DELETE CASCADE na tabela PROJETO garantirá que todos os projetos
-- e relatórios de impacto relacionados a esta ONG sejam excluídos automaticamente.
-- As doações e atividades de voluntariado relacionadas aos projetos excluídos
-- (ex: Projeto 3) também serão excluídas devido às restrições nas tabelas DOACAO e ATIVIDADE_VOLUNTARIADO.
DELETE FROM ONG
WHERE
    id_ong = 2;
