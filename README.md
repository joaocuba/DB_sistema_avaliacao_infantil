# Desenvolvimento DB Sistema de Avaliação Infantil

Este projeto apresenta a modelagem e a criação física de um banco de dados relacional para um Sistema de Avaliação Diagnóstica Infantil. A proposta contempla a estrutura necessária para armazenar informações sobre escola, alunos, turmas, funcionários, matrículas, modelos de avaliação, eixos avaliativos, itens de avaliação, respostas avaliativas e documentos gerados.

O projeto foi desenvolvido como parte de um estudo aplicado de modelagem de banco de dados, com foco na organização das entidades, definição dos relacionamentos, implementação da estrutura em PostgreSQL, inserção de dados fictícios e criação de consultas de validação.

## Contexto do projeto

Este desenvolvimento está relacionado a um projeto real junto a uma instituição de educação infantil, voltado ao apoio do processo de avaliação diagnóstica dos alunos.

Para chegar à estrutura apresentada neste repositório, foi realizado um processo inicial de levantamento de requisitos, envolvendo conversas com a instituição, análise das necessidades do processo avaliativo e compreensão das informações que precisariam ser armazenadas pelo sistema. A partir desse entendimento, foram identificadas as principais entidades do domínio, como escola, alunos, turmas, funcionários, matrículas, modelos de avaliação, eixos avaliativos, itens de avaliação, respostas e documentos gerados.

Com base nesse levantamento, foram desenvolvidos o modelo conceitual, o modelo lógico e, posteriormente, o script físico de criação do banco de dados em PostgreSQL.

A publicação deste repositório possui finalidade exclusivamente acadêmica e de portfólio. A reprodução da modelagem, do script de criação do banco e dos exemplos utilizados foi autorizada, não interfere no desenvolvimento real da solução e não expõe dados reais de alunos, responsáveis, professores, funcionários ou da instituição envolvida.

Todos os elementos apresentados neste repositório representam apenas a estrutura técnica do banco de dados. Os registros utilizados nos scripts de inserção são fictícios e foram criados apenas para testes, validação da estrutura e apresentação do projeto.

## Objetivo do projeto

O objetivo deste projeto é apresentar o desenvolvimento da camada de banco de dados de um sistema voltado à avaliação diagnóstica infantil, contemplando desde a modelagem conceitual e lógica até a criação física das tabelas no PostgreSQL.

O projeto busca demonstrar a aplicação prática de conceitos de banco de dados relacional, como:

* identificação de entidades;
* definição de atributos;
* criação de relacionamentos;
* definição de chaves primárias;
* definição de chaves estrangeiras;
* aplicação de restrições de integridade;
* criação de tabelas em PostgreSQL;
* inserção de dados fictícios para validação;
* criação de consultas SQL para conferência da estrutura.

## Tecnologias e ferramentas utilizadas

* PostgreSQL
* pgAdmin
* SQL
* brModelo
* GitHub

## Estrutura do projeto

```text
desenvolvimento-db-avaliacao-infantil/
│
├── README.md
│
├── database/
│   ├── 01_criacao_banco_tabelas.sql
│   ├── 02_inserts_base.sql
│   └── 03_consultas_validacao.sql
│
└── docs/
    ├── modelo_conceitual.png
    └── modelo_logico.png
```

## Descrição dos arquivos

### database/

A pasta `database` contém os scripts responsáveis pela criação, população fictícia e validação inicial do banco de dados.

| Arquivo                        | Descrição                                                                                                               |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------- |
| `01_criacao_banco_tabelas.sql` | Script SQL com a criação do banco de dados, tabelas, chaves primárias, chaves estrangeiras e restrições de integridade. |
| `02_inserts_base.sql`          | Script SQL com a inserção de dados fictícios para testar a estrutura do banco.                                          |
| `03_consultas_validacao.sql`   | Script SQL com consultas de validação para conferir os dados inseridos e os relacionamentos entre as tabelas.           |

### docs/

A pasta `docs` contém os modelos desenvolvidos no brModelo.

| Arquivo                 | Descrição                                                                                                                      |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| `modelo_conceitual.png` | Modelo conceitual do banco de dados, representando as entidades, atributos e relacionamentos principais.                       |
| `modelo_logico.png`     | Modelo lógico do banco de dados, representando as tabelas, atributos, chaves primárias, chaves estrangeiras e relacionamentos. |

## Modelo conceitual

O modelo conceitual foi desenvolvido no brModelo com o objetivo de representar as principais entidades do sistema e seus relacionamentos em um nível mais abstrato.

Nesse modelo, são representadas entidades como Escola, Aluno, Turma, Funcionário, Professor, Coordenador, Diretor, Avaliação, Modelo de Avaliação, Eixo Avaliativo, Item de Avaliação, Resposta Avaliativa e Documento Gerado.

![Modelo conceitual](docs/modelo_conceitual.png)

## Modelo lógico

O modelo lógico também foi desenvolvido no brModelo e apresenta a estrutura do banco em um formato mais próximo da implementação física. Nele são representadas as tabelas, os campos, as chaves primárias, as chaves estrangeiras e os relacionamentos entre as tabelas.

![Modelo lógico](docs/modelo_logico.png)

## Principais entidades do banco

O banco de dados é composto pelas seguintes tabelas principais:

| Tabela                | Descrição                                                                    |
| --------------------- | ---------------------------------------------------------------------------- |
| `escola`              | Armazena os dados institucionais da escola.                                  |
| `aluno`               | Armazena os dados dos alunos avaliados.                                      |
| `turma`               | Armazena as turmas da instituição.                                           |
| `funcionario`         | Armazena os usuários do sistema, como diretor, coordenador e professor.      |
| `matricula`           | Relaciona alunos e turmas em determinado ano letivo.                         |
| `professor_turma`     | Relaciona professores às turmas em que atuam.                                |
| `eixo_avaliacao`      | Armazena os eixos ou campos avaliativos utilizados nos modelos de avaliação. |
| `item_avaliacao`      | Armazena os itens avaliativos que serão preenchidos nas avaliações.          |
| `modelo_avaliacao`    | Armazena os modelos de avaliação criados para determinada etapa de ensino.   |
| `modelo_eixo`         | Relaciona modelos de avaliação aos eixos avaliativos.                        |
| `eixo_item`           | Relaciona eixos avaliativos aos itens de avaliação.                          |
| `opcao_resposta`      | Armazena as opções de resposta disponíveis para cada modelo de avaliação.    |
| `avaliacao`           | Armazena as avaliações realizadas para as turmas.                            |
| `resposta_avaliativa` | Armazena as respostas preenchidas para cada aluno, item e avaliação.         |
| `documento_gerado`    | Armazena informações sobre documentos e relatórios gerados pelo sistema.     |

## Regras e restrições implementadas

O script de criação do banco inclui restrições para apoiar a integridade dos dados, como:

* campos obrigatórios com `NOT NULL`;
* validações de preenchimento com `CHECK`;
* validação simples de e-mail;
* controle de status por valores permitidos;
* controle de datas de matrícula, avaliação e encerramento;
* definição de chaves primárias;
* definição de chaves estrangeiras entre as tabelas.

Exemplos de restrições aplicadas:

* o status da escola pode ser `ATIVA` ou `INATIVA`;
* o status do aluno pode ser `ATIVO`, `INATIVO` ou `TRANSFERIDO`;
* o turno da turma pode ser `MANHA`, `TARDE`, `INTEGRAL` ou `NOITE`;
* o tipo de funcionário pode ser `DIRETOR`, `COORDENADOR` ou `PROFESSOR`;
* o tipo de avaliação pode ser `DIAGNOSTICA`, `FORMATIVA` ou `SOMATIVA`;
* a data de encerramento da matrícula não pode ser anterior à data da matrícula;
* a data de fechamento da avaliação não pode ser anterior à data de início.

## Dados fictícios utilizados

O arquivo `02_inserts_base.sql` foi criado para popular o banco com uma pequena massa de dados fictícios. Esses dados permitem testar os relacionamentos entre as tabelas e validar o funcionamento básico da estrutura criada.

A massa de dados inclui exemplos fictícios de:

* escola;
* funcionários com perfis de diretor, coordenador e professor;
* turmas;
* alunos;
* matrículas;
* vínculos entre professores e turmas;
* eixos avaliativos;
* itens de avaliação;
* modelo de avaliação;
* opções de resposta;
* avaliações;
* respostas avaliativas;
* documento gerado.

Nenhum dado real foi utilizado.

## Consultas de validação

O arquivo `03_consultas_validacao.sql` contém consultas desenvolvidas para conferir se os dados foram inseridos corretamente e se os relacionamentos entre as tabelas estão funcionando.

Entre as validações realizadas estão:

* listagem das escolas cadastradas;
* contagem de funcionários por tipo;
* conferência de turmas cadastradas;
* listagem de alunos;
* visualização de matrículas com aluno e turma;
* conferência dos professores vinculados às turmas;
* visualização do modelo de avaliação;
* conferência dos eixos e itens avaliativos;
* listagem das opções de resposta;
* visualização das avaliações cadastradas;
* conferência das respostas avaliativas preenchidas;
* totalização de respostas por opção;
* totalização de respostas por aluno;
* conferência dos documentos gerados;
* contagem geral de registros por tabela.

## Como executar o projeto

Para executar o projeto, é necessário ter o PostgreSQL instalado e utilizar uma ferramenta de gerenciamento, como o pgAdmin.

A ordem recomendada de execução dos scripts é:

```text
1. database/01_criacao_banco_tabelas.sql
2. database/02_inserts_base.sql
3. database/03_consultas_validacao.sql
```

### Observação sobre a criação do banco

No PostgreSQL, o comando `CREATE DATABASE` deve ser executado antes da criação das tabelas. Após criar o banco `avaliacao_infantil_db`, conecte-se a ele no pgAdmin e execute o restante do script de criação das tabelas.

Exemplo:

```sql
CREATE DATABASE avaliacao_infantil_db;
```

Depois, selecione o banco `avaliacao_infantil_db` e execute os scripts na ordem indicada.

## Exemplos de consultas de validação

### Matrículas com aluno e turma

Consulta utilizada para verificar se os alunos foram corretamente vinculados às suas respectivas turmas.

```sql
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
```

### Respostas avaliativas preenchidas

Consulta utilizada para visualizar as respostas preenchidas nas avaliações, relacionando avaliação, aluno, item avaliativo e opção de resposta.

```sql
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
```

### Conferência geral de registros

Consulta utilizada para verificar a quantidade de registros cadastrados em cada tabela.

```sql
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
```

## Observação sobre os dados

Todos os dados utilizados nos scripts de inserção são fictícios e foram criados apenas para fins acadêmicos, testes e apresentação em portfólio.

O projeto não utiliza dados reais da instituição envolvida, de alunos, responsáveis, professores ou funcionários.

## Aprendizados praticados

Durante o desenvolvimento deste projeto, foram praticados conceitos como:

* levantamento de requisitos;
* análise de necessidades de uma instituição real;
* identificação de entidades e relacionamentos;
* modelagem conceitual de banco de dados;
* modelagem lógica de banco de dados;
* transformação do modelo lógico em script físico;
* criação de tabelas com `CREATE TABLE`;
* definição de chaves primárias com `PRIMARY KEY`;
* definição de chaves estrangeiras com `FOREIGN KEY`;
* criação de restrições com `CHECK`;
* uso de valores padrão com `DEFAULT`;
* definição de tipos de dados em PostgreSQL;
* inserção de dados com `INSERT INTO`;
* criação de consultas com `SELECT`;
* relacionamento entre tabelas com `INNER JOIN`;
* agrupamento de dados com `GROUP BY`;
* validação de dados por meio de consultas SQL;
* organização de scripts SQL para portfólio.

## Status do projeto

Projeto finalizado como etapa de modelagem, criação física do banco, inserção de dados fictícios e validação inicial para um Sistema de Avaliação Diagnóstica Infantil.
