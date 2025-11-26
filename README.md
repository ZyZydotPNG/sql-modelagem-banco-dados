# Projeto SQL - Plataforma de Gestão de Doações e Voluntariado

Este repositório contém os scripts SQL para a implementação e manipulação de dados do Projeto Lógico da **Plataforma de Gestão de Doações e Voluntariado para ONGs**, desenvolvido como parte da Experiência Prática 4 da disciplina de Modelagem de Banco de Dados.

O modelo lógico foi construído a partir de um Diagrama Entidade-Relacionamento (DER) normalizado até a 3ª Forma Normal (3FN).

## Estrutura do Banco de Dados

O banco de dados é composto pelas seguintes tabelas:

| Tabela | Chave Primária (PK) | Chaves Estrangeiras (FK) | Descrição |
| :--- | :--- | :--- | :--- |
| `ONG` | `id_ong` | - | Informações sobre as Organizações Não Governamentais. |
| `PROJETO` | `id_projeto` | `id_ong` | Projetos desenvolvidos pelas ONGs. |
| `DOADOR` | `id_doador` | - | Pessoas ou empresas que realizam doações. |
| `VOLUNTARIO` | `id_voluntario` | - | Pessoas que dedicam tempo aos projetos. |
| `DOACAO` | `id_doacao` | `id_doador`, `id_projeto` | Registro das doações financeiras. |
| `ATIVIDADE_VOLUNTARIADO` | `id_atividade` | `id_voluntario`, `id_projeto` | Registro das horas e descrição das atividades de voluntariado. |
| `RELATORIO_IMPACTO` | `id_relatorio` | `id_projeto` | Documentos de prestação de contas e impacto dos projetos. |

## Scripts SQL

O repositório está organizado com os seguintes scripts, que demonstram a aplicação da Linguagem de Manipulação de Dados (DML):

| Arquivo | Conteúdo | Requisito |
| :--- | :--- | :--- |
| `01_ddl_and_insert.sql` | Comandos `CREATE TABLE` (DDL) e `INSERT` (DML) para popular as tabelas. | Inserção de dados. |
| `02_select_queries.sql` | Comandos `SELECT` com `WHERE`, `JOIN`, `GROUP BY`, `ORDER BY` e `LIMIT`. | Consultas complexas. |
| `03_update_and_delete.sql` | Comandos `UPDATE` e `DELETE` com condições, respeitando a integridade referencial. | Manipulação de dados. |

## Instruções de Execução

O script foi elaborado utilizando a sintaxe do **PostgreSQL**, mas é compatível com a maioria dos SGBDs relacionais (MySQL, SQL Server, etc.) com pequenas adaptações nos tipos de dados (ex: `SERIAL` para `AUTO_INCREMENT`).

**Passos para Execução:**

1.  **Instalar um SGBD:** Instale o PostgreSQL (ou utilize um ambiente online como o DB Fiddle).
2.  **Criar o Banco de Dados:** Crie um novo banco de dados vazio (ex: `ong_solidariedade`).
3.  **Executar `01_ddl_and_insert.sql`:** Este script cria todas as tabelas e insere os dados iniciais.
4.  **Executar `02_select_queries.sql`:** Execute as consultas para verificar os dados.
5.  **Executar `03_update_and_delete.sql`:** Execute os comandos de manipulação (`UPDATE` e `DELETE`) para testar a integridade.

---
**Autor:** Matheus Silva
**Data:** 15 de Novembro de 2025
