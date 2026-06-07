-- ============================================================
-- Projeto: Desenvolvimento DB Sistema de Avaliação Infantil
-- Arquivo: 01_criacao_banco_tabelas.sql
-- Descrição: Criação do banco de dados, tabelas e relacionamentos
-- Banco: PostgreSQL
-- ============================================================

-- Observação:
-- Este script cria a estrutura física do banco de dados do Sistema
-- de Avaliação Diagnóstica Infantil.

-- Primeiro, execute o comando CREATE DATABASE.
-- Depois, conecte-se ao banco avaliacao_infantil_db no pgAdmin
-- e execute a criação das tabelas.


-- ============================================================
-- Criação do banco de dados
-- ============================================================

CREATE DATABASE avaliacao_infantil_db;


-- ============================================================
-- Tabela: escola
-- Descrição: Armazena os dados institucionais da escola
-- ============================================================

CREATE TABLE escola (
    id_escola serial PRIMARY KEY,
    nome_escola varchar(150) NOT NULL CHECK (nome_escola <> ''),
    email varchar(150) CHECK (email IS NULL OR email LIKE '%@%'),
    whatsapp varchar(20),
    municipio varchar(100) NOT NULL CHECK (municipio <> ''),
    estado char(2) NOT NULL CHECK (estado <> ''),
    secretaria varchar(150),
    departamento varchar(150),
    endereco varchar(150),
    telefone varchar(20),
    status varchar(20) NOT NULL DEFAULT 'ATIVA' CHECK (status IN ('ATIVA', 'INATIVA'))
);


-- ============================================================
-- Tabela: aluno
-- Descrição: Armazena os dados dos alunos
-- ============================================================

CREATE TABLE aluno (
    id_aluno serial PRIMARY KEY,
    nome_completo varchar(150) NOT NULL CHECK (nome_completo <> ''),
    data_nascimento date NOT NULL CHECK (data_nascimento >= '2010-01-01'),
    nome_responsavel varchar(150),
    telefone_responsavel varchar(20),
    whatsapp varchar(20),
    telefone_2 varchar(20),
    endereco varchar(255),
    observacoes_educacionais varchar(500),
    status_aluno varchar(20) NOT NULL DEFAULT 'ATIVO' 
        CHECK (status_aluno IN ('ATIVO', 'INATIVO', 'TRANSFERIDO'))
);


-- ============================================================
-- Tabela: turma
-- Descrição: Armazena as turmas da instituição
-- ============================================================

CREATE TABLE turma (
    id_turma serial PRIMARY KEY,
    nome_turma varchar(100) NOT NULL CHECK (nome_turma <> ''),
    etapa_ensino varchar(100) NOT NULL CHECK (etapa_ensino <> ''),
    turno varchar(20) NOT NULL CHECK (turno IN ('MANHA', 'TARDE', 'INTEGRAL', 'NOITE')),
    ano_letivo integer NOT NULL CHECK (ano_letivo BETWEEN 2000 AND 2100),
    total_alunos integer NOT NULL DEFAULT 0 CHECK (total_alunos >= 0),
    status_turma varchar(20) NOT NULL DEFAULT 'ATIVA' 
        CHECK (status_turma IN ('ATIVA', 'INATIVA', 'ENCERRADA'))
);


-- ============================================================
-- Tabela: funcionario
-- Descrição: Armazena os usuários do sistema
-- Perfis previstos: diretor, coordenador e professor
-- ============================================================

CREATE TABLE funcionario (
    id_funcionario serial PRIMARY KEY,
    id_escola integer NOT NULL,
    tipo_funcionario varchar(30) NOT NULL 
        CHECK (tipo_funcionario IN ('DIRETOR', 'COORDENADOR', 'PROFESSOR')),
    nome varchar(150) NOT NULL CHECK (nome <> ''),
    email varchar(150) NOT NULL CHECK (email LIKE '%@%'),
    senha varchar(255) NOT NULL CHECK (senha <> ''),
    perfil_acesso varchar(30) NOT NULL 
        CHECK (perfil_acesso IN ('DIRETOR', 'COORDENADOR', 'PROFESSOR')),
    status_usuario varchar(20) NOT NULL DEFAULT 'ATIVO' 
        CHECK (status_usuario IN ('ATIVO', 'INATIVO', 'BLOQUEADO')),
    data_cadastro date NOT NULL DEFAULT CURRENT_DATE,
    ultimo_acesso timestamp,
    registro_funcional varchar(50),

    CONSTRAINT funcionario_escola_fk 
        FOREIGN KEY (id_escola) REFERENCES escola(id_escola)
);


-- ============================================================
-- Tabela: matricula
-- Descrição: Relaciona alunos e turmas em determinado ano letivo
-- ============================================================

CREATE TABLE matricula (
    id_matricula serial PRIMARY KEY,
    id_aluno integer NOT NULL,
    id_turma integer NOT NULL,
    data_matricula date NOT NULL DEFAULT CURRENT_DATE,
    numero_chamada integer CHECK (numero_chamada IS NULL OR numero_chamada > 0),
    ano_letivo integer NOT NULL CHECK (ano_letivo BETWEEN 2000 AND 2100),
    situacao_matricula varchar(30) NOT NULL DEFAULT 'ATIVA'
        CHECK (situacao_matricula IN ('ATIVA', 'TRANSFERIDA', 'CANCELADA', 'ENCERRADA')),
    data_encerramento date,

    CHECK (data_encerramento IS NULL OR data_encerramento >= data_matricula),

    CONSTRAINT matricula_aluno_fk
        FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),

    CONSTRAINT matricula_turma_fk
        FOREIGN KEY (id_turma) REFERENCES turma(id_turma)
);


-- ============================================================
-- Tabela: professor_turma
-- Descrição: Relaciona professores às turmas em que atuam
-- ============================================================

CREATE TABLE professor_turma (
    id_professor_turma serial PRIMARY KEY,
    id_funcionario integer NOT NULL,
    id_turma integer NOT NULL,
    data_vinculo date NOT NULL DEFAULT CURRENT_DATE,
    status_vinculo varchar(20) NOT NULL DEFAULT 'ATIVO'
        CHECK (status_vinculo IN ('ATIVO', 'INATIVO')),

    CONSTRAINT professor_turma_funcionario_fk
        FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario),

    CONSTRAINT professor_turma_turma_fk
        FOREIGN KEY (id_turma) REFERENCES turma(id_turma)
);


-- ============================================================
-- Tabela: eixo_avaliacao
-- Descrição: Armazena os eixos ou campos avaliativos
-- ============================================================

CREATE TABLE eixo_avaliacao (
    id_eixo_avaliacao serial PRIMARY KEY,
    nome_eixo varchar(150) NOT NULL CHECK (nome_eixo <> ''),
    sigla varchar(20),
    descricao varchar(500),
    tipo_eixo varchar(50)
);


-- ============================================================
-- Tabela: item_avaliacao
-- Descrição: Armazena os itens avaliativos
-- ============================================================

CREATE TABLE item_avaliacao (
    id_item_avaliacao serial PRIMARY KEY,
    descricao_item varchar(500) NOT NULL CHECK (descricao_item <> '')
);


-- ============================================================
-- Tabela: modelo_avaliacao
-- Descrição: Armazena os modelos de avaliação criados
-- ============================================================

CREATE TABLE modelo_avaliacao (
    id_modelo_avaliacao serial PRIMARY KEY,
    id_funcionario_criador integer NOT NULL,
    nome_modelo varchar(150) NOT NULL CHECK (nome_modelo <> ''),
    descricao varchar(500),
    etapa_ensino varchar(100) NOT NULL CHECK (etapa_ensino <> ''),
    tipo_avaliacao varchar(50) NOT NULL
        CHECK (tipo_avaliacao IN ('DIAGNOSTICA', 'FORMATIVA', 'SOMATIVA')),
    periodo_referencia varchar(50),
    ano_referencia integer
        CHECK (ano_referencia IS NULL OR ano_referencia BETWEEN 2000 AND 2100),
    status_modelo varchar(20) NOT NULL DEFAULT 'RASCUNHO'
        CHECK (status_modelo IN ('RASCUNHO', 'ATIVO', 'INATIVO')),
    data_criacao date NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT modelo_avaliacao_funcionario_fk
        FOREIGN KEY (id_funcionario_criador) REFERENCES funcionario(id_funcionario)
);


-- ============================================================
-- Tabela: modelo_eixo
-- Descrição: Relaciona modelos de avaliação aos eixos avaliativos
-- ============================================================

CREATE TABLE modelo_eixo (
    id_modelo_eixo serial PRIMARY KEY,
    id_modelo_avaliacao integer NOT NULL,
    id_eixo_avaliacao integer NOT NULL,
    ordem_no_modelo integer NOT NULL CHECK (ordem_no_modelo > 0),
    obrigatorio boolean NOT NULL DEFAULT TRUE,

    CONSTRAINT modelo_eixo_modelo_fk
        FOREIGN KEY (id_modelo_avaliacao) REFERENCES modelo_avaliacao(id_modelo_avaliacao),

    CONSTRAINT modelo_eixo_eixo_fk
        FOREIGN KEY (id_eixo_avaliacao) REFERENCES eixo_avaliacao(id_eixo_avaliacao)
);


-- ============================================================
-- Tabela: eixo_item
-- Descrição: Relaciona eixos avaliativos aos itens de avaliação
-- ============================================================

CREATE TABLE eixo_item (
    id_eixo_item serial PRIMARY KEY,
    id_eixo_avaliacao integer NOT NULL,
    id_item_avaliacao integer NOT NULL,
    ordem_no_eixo integer NOT NULL CHECK (ordem_no_eixo > 0),
    obrigatorio boolean NOT NULL DEFAULT TRUE,

    CONSTRAINT eixo_item_eixo_fk
        FOREIGN KEY (id_eixo_avaliacao) REFERENCES eixo_avaliacao(id_eixo_avaliacao),

    CONSTRAINT eixo_item_item_fk
        FOREIGN KEY (id_item_avaliacao) REFERENCES item_avaliacao(id_item_avaliacao)
);


-- ============================================================
-- Tabela: opcao_resposta
-- Descrição: Armazena as opções de resposta dos modelos avaliativos
-- ============================================================

CREATE TABLE opcao_resposta (
    id_opcao_resposta serial PRIMARY KEY,
    id_modelo_avaliacao integer NOT NULL,
    descricao_opcao varchar(150) NOT NULL CHECK (descricao_opcao <> ''),
    valor_opcao varchar(30) NOT NULL CHECK (valor_opcao <> ''),
    cor_representacao varchar(30),

    CONSTRAINT opcao_resposta_modelo_fk
        FOREIGN KEY (id_modelo_avaliacao) REFERENCES modelo_avaliacao(id_modelo_avaliacao)
);


-- ============================================================
-- Tabela: avaliacao
-- Descrição: Armazena as avaliações realizadas para as turmas
-- ============================================================

CREATE TABLE avaliacao (
    id_avaliacao serial PRIMARY KEY,
    id_funcionario integer NOT NULL,
    id_turma integer NOT NULL,
    id_modelo_avaliacao integer NOT NULL,
    nome_avaliacao varchar(150) NOT NULL CHECK (nome_avaliacao <> ''),
    periodo_avaliacao varchar(50),
    mes_referencia varchar(30),
    ano_letivo integer NOT NULL CHECK (ano_letivo BETWEEN 2000 AND 2100),
    data_inicio date NOT NULL,
    data_fim date,
    data_fechamento date,
    observacao_geral varchar(500),
    total_alunos_avaliados integer NOT NULL DEFAULT 0
        CHECK (total_alunos_avaliados >= 0),
    status_avaliacao varchar(30) NOT NULL DEFAULT 'ABERTA'
        CHECK (status_avaliacao IN ('ABERTA', 'EM_ANDAMENTO', 'FECHADA', 'CANCELADA')),

    CHECK (data_fim IS NULL OR data_fim >= data_inicio),
    CHECK (data_fechamento IS NULL OR data_fechamento >= data_inicio),

    CONSTRAINT avaliacao_funcionario_fk
        FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario),

    CONSTRAINT avaliacao_turma_fk
        FOREIGN KEY (id_turma) REFERENCES turma(id_turma),

    CONSTRAINT avaliacao_modelo_fk
        FOREIGN KEY (id_modelo_avaliacao) REFERENCES modelo_avaliacao(id_modelo_avaliacao)
);


-- ============================================================
-- Tabela: resposta_avaliativa
-- Descrição: Armazena as respostas preenchidas nas avaliações
-- ============================================================

CREATE TABLE resposta_avaliativa (
    id_resposta_avaliativa serial PRIMARY KEY,
    id_avaliacao integer NOT NULL,
    id_matricula integer NOT NULL,
    id_item_avaliacao integer NOT NULL,
    id_opcao_resposta integer NOT NULL,
    data_preenchimento date NOT NULL DEFAULT CURRENT_DATE,
    observacao varchar(500),
    status_preenchimento varchar(30) NOT NULL DEFAULT 'PREENCHIDO'
        CHECK (status_preenchimento IN ('PENDENTE', 'PREENCHIDO', 'REVISADO')),

    CONSTRAINT resposta_avaliativa_avaliacao_fk
        FOREIGN KEY (id_avaliacao) REFERENCES avaliacao(id_avaliacao),

    CONSTRAINT resposta_avaliativa_matricula_fk
        FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula),

    CONSTRAINT resposta_avaliativa_item_fk
        FOREIGN KEY (id_item_avaliacao) REFERENCES item_avaliacao(id_item_avaliacao),

    CONSTRAINT resposta_avaliativa_opcao_fk
        FOREIGN KEY (id_opcao_resposta) REFERENCES opcao_resposta(id_opcao_resposta)
);


-- ============================================================
-- Tabela: documento_gerado
-- Descrição: Armazena os documentos e relatórios gerados pelo sistema
-- ============================================================

CREATE TABLE documento_gerado (
    id_documento serial PRIMARY KEY,
    id_avaliacao integer NOT NULL,
    id_funcionario integer NOT NULL,
    tipo_documento varchar(50) NOT NULL
        CHECK (tipo_documento IN ('PDF', 'PLANILHA', 'RELATORIO', 'OUTRO')),
    nome_arquivo varchar(150) NOT NULL CHECK (nome_arquivo <> ''),
    caminho_arquivo varchar(255),
    data_geracao timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status_documento varchar(30) NOT NULL DEFAULT 'GERADO'
        CHECK (status_documento IN ('GERADO', 'DISPONIVEL', 'ERRO', 'EXCLUIDO')),

    CONSTRAINT documento_gerado_avaliacao_fk
        FOREIGN KEY (id_avaliacao) REFERENCES avaliacao(id_avaliacao),

    CONSTRAINT documento_gerado_funcionario_fk
        FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);