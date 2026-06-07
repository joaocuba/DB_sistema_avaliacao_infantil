-- ============================================================
-- Projeto: Desenvolvimento DB Sistema de Avaliação Infantil
-- Arquivo: 03_consultas_validacao.sql
-- Descrição: Consultas simples para validar os dados inseridos
-- Banco: PostgreSQL
-- ============================================================


-- ============================================================
-- Consulta 01 - Verificar escolas cadastradas
-- ============================================================

SELECT *
FROM escola;


-- ============================================================
-- Consulta 02 - Verificar funcionários cadastrados por tipo
-- ============================================================

SELECT 
    tipo_funcionario,
    COUNT(*) AS quantidade_funcionarios
FROM funcionario
GROUP BY tipo_funcionario
ORDER BY tipo_funcionario;


-- ============================================================
-- Consulta 03 - Verificar turmas cadastradas
-- ============================================================

SELECT 
    id_turma,
    nome_turma,
    etapa_ensino,
    turno,
    ano_letivo,
    total_alunos,
    status_turma
FROM turma
ORDER BY id_turma;


-- ============================================================
-- Consulta 04 - Verificar alunos cadastrados
-- ============================================================

SELECT 
    id_aluno,
    nome_completo,
    data_nascimento,
    nome_responsavel,
    status_aluno
FROM aluno
ORDER BY nome_completo;


-- ============================================================
-- Consulta 05 - Verificar matrículas com aluno e turma
-- ============================================================

SELECT 
    m.id_matricula,
    a.nome_completo AS aluno,
    t.nome_turma AS turma,
    m.numero_chamada,
    m.ano_letivo,
    m.situacao_matricula
FROM matricula m
INNER JOIN aluno a 
    ON a.id_aluno = m.id_aluno
INNER JOIN turma t 
    ON t.id_turma = m.id_turma
ORDER BY t.nome_turma, m.numero_chamada;


-- ============================================================
-- Consulta 06 - Verificar professores vinculados às turmas
-- ============================================================

SELECT 
    pt.id_professor_turma,
    f.nome AS professor,
    t.nome_turma,
    pt.data_vinculo,
    pt.status_vinculo
FROM professor_turma pt
INNER JOIN funcionario f 
    ON f.id_funcionario = pt.id_funcionario
INNER JOIN turma t 
    ON t.id_turma = pt.id_turma
ORDER BY t.nome_turma;


-- ============================================================
-- Consulta 07 - Verificar modelo de avaliação cadastrado
-- ============================================================

SELECT 
    ma.id_modelo_avaliacao,
    ma.nome_modelo,
    ma.etapa_ensino,
    ma.tipo_avaliacao,
    ma.periodo_referencia,
    ma.ano_referencia,
    ma.status_modelo,
    f.nome AS funcionario_criador
FROM modelo_avaliacao ma
INNER JOIN funcionario f 
    ON f.id_funcionario = ma.id_funcionario_criador;


-- ============================================================
-- Consulta 08 - Verificar eixos do modelo de avaliação
-- ============================================================

SELECT 
    ma.nome_modelo,
    me.ordem_no_modelo,
    ea.nome_eixo,
    ea.sigla,
    me.obrigatorio
FROM modelo_eixo me
INNER JOIN modelo_avaliacao ma 
    ON ma.id_modelo_avaliacao = me.id_modelo_avaliacao
INNER JOIN eixo_avaliacao ea 
    ON ea.id_eixo_avaliacao = me.id_eixo_avaliacao
ORDER BY me.ordem_no_modelo;


-- ============================================================
-- Consulta 09 - Verificar itens por eixo avaliativo
-- ============================================================

SELECT 
    ea.nome_eixo,
    ei.ordem_no_eixo,
    ia.descricao_item,
    ei.obrigatorio
FROM eixo_item ei
INNER JOIN eixo_avaliacao ea 
    ON ea.id_eixo_avaliacao = ei.id_eixo_avaliacao
INNER JOIN item_avaliacao ia 
    ON ia.id_item_avaliacao = ei.id_item_avaliacao
ORDER BY ea.id_eixo_avaliacao, ei.ordem_no_eixo;


-- ============================================================
-- Consulta 10 - Verificar opções de resposta por modelo
-- ============================================================

SELECT 
    ma.nome_modelo,
    op.descricao_opcao,
    op.valor_opcao,
    op.cor_representacao
FROM opcao_resposta op
INNER JOIN modelo_avaliacao ma 
    ON ma.id_modelo_avaliacao = op.id_modelo_avaliacao
ORDER BY op.id_opcao_resposta;


-- ============================================================
-- Consulta 11 - Verificar avaliações cadastradas
-- ============================================================

SELECT 
    av.id_avaliacao,
    av.nome_avaliacao,
    t.nome_turma,
    f.nome AS professor_responsavel,
    ma.nome_modelo,
    av.periodo_avaliacao,
    av.ano_letivo,
    av.status_avaliacao
FROM avaliacao av
INNER JOIN turma t 
    ON t.id_turma = av.id_turma
INNER JOIN funcionario f 
    ON f.id_funcionario = av.id_funcionario
INNER JOIN modelo_avaliacao ma 
    ON ma.id_modelo_avaliacao = av.id_modelo_avaliacao
ORDER BY av.id_avaliacao;


-- ============================================================
-- Consulta 12 - Verificar respostas avaliativas preenchidas
-- ============================================================

SELECT 
    ra.id_resposta_avaliativa,
    av.nome_avaliacao,
    a.nome_completo AS aluno,
    ia.descricao_item,
    op.descricao_opcao,
    op.valor_opcao,
    ra.data_preenchimento,
    ra.status_preenchimento
FROM resposta_avaliativa ra
INNER JOIN avaliacao av 
    ON av.id_avaliacao = ra.id_avaliacao
INNER JOIN matricula m 
    ON m.id_matricula = ra.id_matricula
INNER JOIN aluno a 
    ON a.id_aluno = m.id_aluno
INNER JOIN item_avaliacao ia 
    ON ia.id_item_avaliacao = ra.id_item_avaliacao
INNER JOIN opcao_resposta op 
    ON op.id_opcao_resposta = ra.id_opcao_resposta
ORDER BY a.nome_completo, ia.id_item_avaliacao;


-- ============================================================
-- Consulta 13 - Total de respostas por opção
-- ============================================================

SELECT 
    op.descricao_opcao,
    op.valor_opcao,
    COUNT(ra.id_resposta_avaliativa) AS quantidade_respostas
FROM opcao_resposta op
LEFT JOIN resposta_avaliativa ra 
    ON ra.id_opcao_resposta = op.id_opcao_resposta
GROUP BY op.descricao_opcao, op.valor_opcao
ORDER BY quantidade_respostas DESC;


-- ============================================================
-- Consulta 14 - Total de respostas por aluno
-- ============================================================

SELECT 
    a.nome_completo AS aluno,
    COUNT(ra.id_resposta_avaliativa) AS quantidade_respostas
FROM aluno a
INNER JOIN matricula m 
    ON m.id_aluno = a.id_aluno
LEFT JOIN resposta_avaliativa ra 
    ON ra.id_matricula = m.id_matricula
GROUP BY a.nome_completo
ORDER BY quantidade_respostas DESC;


-- ============================================================
-- Consulta 15 - Verificar documentos gerados
-- ============================================================

SELECT 
    dg.id_documento,
    av.nome_avaliacao,
    f.nome AS funcionario_responsavel,
    dg.tipo_documento,
    dg.nome_arquivo,
    dg.data_geracao,
    dg.status_documento
FROM documento_gerado dg
INNER JOIN avaliacao av 
    ON av.id_avaliacao = dg.id_avaliacao
INNER JOIN funcionario f 
    ON f.id_funcionario = dg.id_funcionario;


-- ============================================================
-- Consulta 16 - Conferência geral de quantidade de registros
-- ============================================================

SELECT 'escola' AS tabela, COUNT(*) AS total FROM escola
UNION ALL
SELECT 'funcionario', COUNT(*) FROM funcionario
UNION ALL
SELECT 'turma', COUNT(*) FROM turma
UNION ALL
SELECT 'aluno', COUNT(*) FROM aluno
UNION ALL
SELECT 'matricula', COUNT(*) FROM matricula
UNION ALL
SELECT 'professor_turma', COUNT(*) FROM professor_turma
UNION ALL
SELECT 'eixo_avaliacao', COUNT(*) FROM eixo_avaliacao
UNION ALL
SELECT 'item_avaliacao', COUNT(*) FROM item_avaliacao
UNION ALL
SELECT 'modelo_avaliacao', COUNT(*) FROM modelo_avaliacao
UNION ALL
SELECT 'modelo_eixo', COUNT(*) FROM modelo_eixo
UNION ALL
SELECT 'eixo_item', COUNT(*) FROM eixo_item
UNION ALL
SELECT 'opcao_resposta', COUNT(*) FROM opcao_resposta
UNION ALL
SELECT 'avaliacao', COUNT(*) FROM avaliacao
UNION ALL
SELECT 'resposta_avaliativa', COUNT(*) FROM resposta_avaliativa
UNION ALL
SELECT 'documento_gerado', COUNT(*) FROM documento_gerado;