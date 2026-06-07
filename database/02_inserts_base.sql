-- ============================================================
-- Projeto: Desenvolvimento DB Sistema de Avaliação Infantil
-- Arquivo: 02_inserts_base.sql
-- Descrição: Inserção de dados fictícios para teste da estrutura do banco
-- Banco: PostgreSQL
-- ============================================================

-- Observação:
-- Todos os dados deste arquivo são fictícios e foram criados apenas
-- para fins acadêmicos, testes e apresentação em portfólio.


-- ============================================================
-- Escola
-- ============================================================

INSERT INTO escola (
    nome_escola,
    email,
    whatsapp,
    municipio,
    estado,
    secretaria,
    departamento,
    endereco,
    telefone,
    status
) VALUES
(
    'Escola Infantil Exemplo',
    'contato@escolaexemplo.com',
    '(15)90000-0000',
    'Itapetininga',
    'SP',
    'Secretaria Municipal de Educação',
    'Departamento de Educação Infantil',
    'Rua das Crianças, 100',
    '(15)3000-0000',
    'ATIVA'
);


-- ============================================================
-- Funcionários
-- ============================================================

INSERT INTO funcionario (
    id_escola,
    tipo_funcionario,
    nome,
    email,
    senha,
    perfil_acesso,
    status_usuario,
    registro_funcional
) VALUES
(1, 'DIRETOR', 'Mariana Almeida', 'mariana.almeida@escolaexemplo.com', 'senha_ficticia_001', 'DIRETOR', 'ATIVO', 'RF-DIR-001'),
(1, 'COORDENADOR', 'Carlos Henrique Souza', 'carlos.souza@escolaexemplo.com', 'senha_ficticia_002', 'COORDENADOR', 'ATIVO', 'RF-COO-001'),
(1, 'PROFESSOR', 'Fernanda Lima', 'fernanda.lima@escolaexemplo.com', 'senha_ficticia_003', 'PROFESSOR', 'ATIVO', 'RF-PROF-001'),
(1, 'PROFESSOR', 'Juliana Martins', 'juliana.martins@escolaexemplo.com', 'senha_ficticia_004', 'PROFESSOR', 'ATIVO', 'RF-PROF-002'),
(1, 'PROFESSOR', 'Roberto Cardoso', 'roberto.cardoso@escolaexemplo.com', 'senha_ficticia_005', 'PROFESSOR', 'ATIVO', 'RF-PROF-003');


-- ============================================================
-- Turmas
-- ============================================================

INSERT INTO turma (
    nome_turma,
    etapa_ensino,
    turno,
    ano_letivo,
    total_alunos,
    status_turma
) VALUES
('Infantil I - A', 'Educação Infantil', 'MANHA', 2026, 5, 'ATIVA'),
('Infantil II - A', 'Educação Infantil', 'TARDE', 2026, 4, 'ATIVA'),
('Pré-escola - A', 'Educação Infantil', 'MANHA', 2026, 3, 'ATIVA');


-- ============================================================
-- Alunos
-- ============================================================

INSERT INTO aluno (
    nome_completo,
    data_nascimento,
    nome_responsavel,
    telefone_responsavel,
    whatsapp,
    telefone_2,
    endereco,
    observacoes_educacionais,
    status_aluno
) VALUES
('Ana Beatriz Santos', '2020-03-15', 'Patricia Santos', '(15)91000-0001', '(15)91000-0001', NULL, 'Rua das Flores, 101', 'Sem observações registradas.', 'ATIVO'),
('Bruno Henrique Lima', '2020-07-22', 'Marcelo Lima', '(15)91000-0002', '(15)91000-0002', NULL, 'Rua dos Ipês, 202', 'Sem observações registradas.', 'ATIVO'),
('Carolina Mendes Rocha', '2020-11-05', 'Renata Rocha', '(15)91000-0003', '(15)91000-0003', NULL, 'Avenida Central, 303', 'Acompanhamento de adaptação escolar.', 'ATIVO'),
('Davi Oliveira Costa', '2020-05-18', 'Fernanda Costa', '(15)91000-0004', '(15)91000-0004', NULL, 'Rua Primavera, 404', 'Sem observações registradas.', 'ATIVO'),
('Eduarda Ferreira Gomes', '2020-09-30', 'Camila Gomes', '(15)91000-0005', '(15)91000-0005', NULL, 'Rua das Palmeiras, 505', 'Sem observações registradas.', 'ATIVO'),

('Felipe Augusto Martins', '2019-02-10', 'Aline Martins', '(15)91000-0006', '(15)91000-0006', NULL, 'Rua das Acácias, 606', 'Sem observações registradas.', 'ATIVO'),
('Giovana Ribeiro Alves', '2019-06-12', 'Luciana Alves', '(15)91000-0007', '(15)91000-0007', NULL, 'Rua Bela Vista, 707', 'Sem observações registradas.', 'ATIVO'),
('Heitor Nunes Pereira', '2019-08-25', 'Daniel Pereira', '(15)91000-0008', '(15)91000-0008', NULL, 'Avenida Norte, 808', 'Necessita reforço em atividades de comunicação.', 'ATIVO'),
('Isabela Teixeira Ramos', '2019-12-01', 'Priscila Ramos', '(15)91000-0009', '(15)91000-0009', NULL, 'Rua das Violetas, 909', 'Sem observações registradas.', 'ATIVO'),

('Joao Pedro Almeida', '2018-01-17', 'Rafael Almeida', '(15)91000-0010', '(15)91000-0010', NULL, 'Rua do Bosque, 110', 'Sem observações registradas.', 'ATIVO'),
('Laura Cristina Barbosa', '2018-04-09', 'Vanessa Barbosa', '(15)91000-0011', '(15)91000-0011', NULL, 'Rua das Orquídeas, 220', 'Sem observações registradas.', 'ATIVO'),
('Miguel Batista Freitas', '2018-10-28', 'Sabrina Freitas', '(15)91000-0012', '(15)91000-0012', NULL, 'Avenida Sul, 330', 'Acompanhamento de socialização.', 'ATIVO');


-- ============================================================
-- Matrículas
-- ============================================================

INSERT INTO matricula (
    id_aluno,
    id_turma,
    data_matricula,
    numero_chamada,
    ano_letivo,
    situacao_matricula
) VALUES
(1, 1, '2026-02-01', 1, 2026, 'ATIVA'),
(2, 1, '2026-02-01', 2, 2026, 'ATIVA'),
(3, 1, '2026-02-01', 3, 2026, 'ATIVA'),
(4, 1, '2026-02-01', 4, 2026, 'ATIVA'),
(5, 1, '2026-02-01', 5, 2026, 'ATIVA'),

(6, 2, '2026-02-01', 1, 2026, 'ATIVA'),
(7, 2, '2026-02-01', 2, 2026, 'ATIVA'),
(8, 2, '2026-02-01', 3, 2026, 'ATIVA'),
(9, 2, '2026-02-01', 4, 2026, 'ATIVA'),

(10, 3, '2026-02-01', 1, 2026, 'ATIVA'),
(11, 3, '2026-02-01', 2, 2026, 'ATIVA'),
(12, 3, '2026-02-01', 3, 2026, 'ATIVA');


-- ============================================================
-- Vínculo entre professores e turmas
-- ============================================================

INSERT INTO professor_turma (
    id_funcionario,
    id_turma,
    data_vinculo,
    status_vinculo
) VALUES
(3, 1, '2026-02-01', 'ATIVO'),
(4, 2, '2026-02-01', 'ATIVO'),
(5, 3, '2026-02-01', 'ATIVO');


-- ============================================================
-- Eixos de avaliação
-- ============================================================

INSERT INTO eixo_avaliacao (
    nome_eixo,
    sigla,
    descricao,
    tipo_eixo
) VALUES
('O eu, o outro e o nós', 'EO', 'Observa aspectos de convivência, identidade e interação social.', 'Campo de experiência'),
('Corpo, gestos e movimentos', 'CG', 'Observa aspectos motores, expressão corporal e coordenação.', 'Campo de experiência'),
('Traços, sons, cores e formas', 'TS', 'Observa expressão artística, percepção visual e sonora.', 'Campo de experiência'),
('Escuta, fala, pensamento e imaginação', 'EF', 'Observa linguagem oral, escuta, comunicação e imaginação.', 'Campo de experiência'),
('Espaços, tempos, quantidades, relações e transformações', 'ET', 'Observa noções espaciais, temporais, quantidade e relações.', 'Campo de experiência');


-- ============================================================
-- Itens de avaliação
-- ============================================================

INSERT INTO item_avaliacao (
    descricao_item
) VALUES
('Interage com colegas e adultos durante as atividades.'),
('Demonstra autonomia em situações da rotina escolar.'),
('Participa de brincadeiras que envolvem movimentos corporais.'),
('Realiza atividades que envolvem coordenação motora.'),
('Explora cores, formas, sons e diferentes materiais.'),
('Expressa-se por meio de desenhos, pinturas ou produções artísticas.'),
('Escuta histórias, músicas e orientações com atenção.'),
('Comunica ideias, sentimentos e necessidades de forma compreensível.'),
('Reconhece noções de quantidade em situações simples.'),
('Percebe relações de espaço, tempo e transformação no cotidiano.');


-- ============================================================
-- Modelo de avaliação
-- ============================================================

INSERT INTO modelo_avaliacao (
    id_funcionario_criador,
    nome_modelo,
    descricao,
    etapa_ensino,
    tipo_avaliacao,
    periodo_referencia,
    ano_referencia,
    status_modelo,
    data_criacao
) VALUES
(
    2,
    'Modelo de Avaliação Diagnóstica - Educação Infantil',
    'Modelo fictício para registro de avaliação diagnóstica infantil.',
    'Educação Infantil',
    'DIAGNOSTICA',
    '1ª Etapa',
    2026,
    'ATIVO',
    '2026-02-01'
);


-- ============================================================
-- Relação entre modelo e eixos
-- ============================================================

INSERT INTO modelo_eixo (
    id_modelo_avaliacao,
    id_eixo_avaliacao,
    ordem_no_modelo,
    obrigatorio
) VALUES
(1, 1, 1, TRUE),
(1, 2, 2, TRUE),
(1, 3, 3, TRUE),
(1, 4, 4, TRUE),
(1, 5, 5, TRUE);


-- ============================================================
-- Relação entre eixos e itens
-- ============================================================

INSERT INTO eixo_item (
    id_eixo_avaliacao,
    id_item_avaliacao,
    ordem_no_eixo,
    obrigatorio
) VALUES
(1, 1, 1, TRUE),
(1, 2, 2, TRUE),
(2, 3, 1, TRUE),
(2, 4, 2, TRUE),
(3, 5, 1, TRUE),
(3, 6, 2, TRUE),
(4, 7, 1, TRUE),
(4, 8, 2, TRUE),
(5, 9, 1, TRUE),
(5, 10, 2, TRUE);


-- ============================================================
-- Opções de resposta
-- ============================================================

INSERT INTO opcao_resposta (
    id_modelo_avaliacao,
    descricao_opcao,
    valor_opcao,
    cor_representacao
) VALUES
(1, 'Alcançado', 'A', 'Verde'),
(1, 'Em processo', 'EP', 'Amarelo'),
(1, 'Não alcançado', 'NA', 'Vermelho');


-- ============================================================
-- Avaliações
-- ============================================================

INSERT INTO avaliacao (
    id_funcionario,
    id_turma,
    id_modelo_avaliacao,
    nome_avaliacao,
    periodo_avaliacao,
    mes_referencia,
    ano_letivo,
    data_inicio,
    data_fim,
    data_fechamento,
    observacao_geral,
    total_alunos_avaliados,
    status_avaliacao
) VALUES
(
    3,
    1,
    1,
    'Avaliação Diagnóstica Infantil I - A',
    '1ª Etapa',
    'Março',
    2026,
    '2026-03-01',
    '2026-03-20',
    NULL,
    'Avaliação diagnóstica inicial da turma Infantil I - A.',
    5,
    'EM_ANDAMENTO'
),
(
    4,
    2,
    1,
    'Avaliação Diagnóstica Infantil II - A',
    '1ª Etapa',
    'Março',
    2026,
    '2026-03-01',
    '2026-03-20',
    NULL,
    'Avaliação diagnóstica inicial da turma Infantil II - A.',
    4,
    'EM_ANDAMENTO'
),
(
    5,
    3,
    1,
    'Avaliação Diagnóstica Pré-escola - A',
    '1ª Etapa',
    'Março',
    2026,
    '2026-03-01',
    '2026-03-20',
    NULL,
    'Avaliação diagnóstica inicial da turma Pré-escola - A.',
    3,
    'EM_ANDAMENTO'
);


-- ============================================================
-- Respostas avaliativas
-- Amostra fictícia de preenchimento da primeira avaliação
-- ============================================================

INSERT INTO resposta_avaliativa (
    id_avaliacao,
    id_matricula,
    id_item_avaliacao,
    id_opcao_resposta,
    data_preenchimento,
    observacao,
    status_preenchimento
) VALUES
(1, 1, 1, 1, '2026-03-05', 'Boa interação com colegas.', 'PREENCHIDO'),
(1, 1, 2, 2, '2026-03-05', 'Em desenvolvimento de autonomia.', 'PREENCHIDO'),
(1, 1, 3, 1, '2026-03-05', NULL, 'PREENCHIDO'),

(1, 2, 1, 2, '2026-03-06', 'Interage melhor em pequenos grupos.', 'PREENCHIDO'),
(1, 2, 2, 2, '2026-03-06', NULL, 'PREENCHIDO'),
(1, 2, 3, 1, '2026-03-06', NULL, 'PREENCHIDO'),

(1, 3, 1, 1, '2026-03-07', NULL, 'PREENCHIDO'),
(1, 3, 2, 1, '2026-03-07', NULL, 'PREENCHIDO'),
(1, 3, 3, 1, '2026-03-07', NULL, 'PREENCHIDO'),

(1, 4, 1, 3, '2026-03-08', 'Necessita acompanhamento nas interações.', 'PREENCHIDO'),
(1, 4, 2, 2, '2026-03-08', NULL, 'PREENCHIDO'),
(1, 4, 3, 2, '2026-03-08', NULL, 'PREENCHIDO'),

(1, 5, 1, 1, '2026-03-09', NULL, 'PREENCHIDO'),
(1, 5, 2, 1, '2026-03-09', NULL, 'PREENCHIDO'),
(1, 5, 3, 2, '2026-03-09', NULL, 'PREENCHIDO');


-- ============================================================
-- Documento gerado
-- ============================================================

INSERT INTO documento_gerado (
    id_avaliacao,
    id_funcionario,
    tipo_documento,
    nome_arquivo,
    caminho_arquivo,
    data_geracao,
    status_documento
) VALUES
(
    1,
    3,
    'PDF',
    'avaliacao_diagnostica_infantil_i_a.pdf',
    '/documentos/avaliacoes/avaliacao_diagnostica_infantil_i_a.pdf',
    '2026-03-21 10:30:00',
    'GERADO'
);