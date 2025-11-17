# Conteúdo Educacional: DDL e DML em SQL

O SQL é dividido em subgrupos para gerenciar tanto a estrutura quanto o conteúdo dos bancos de dados.

## 1. DDL (Data Definition Language) - Definição da Estrutura
O DDL é a Linguagem de Definição de Dados. É usado para **definir a estrutura** do banco de dados e dos objetos que ele contém (tabelas, índices, visualizações, etc.).

| Comando DDL | Definição | Exemplo de Uso no Projeto |
| :--- | :--- | :--- |
| **CREATE** | Cria novos objetos (tabelas, índices, etc.). | `CREATE TABLE alunos (...)` |
| **ALTER** | Modifica a estrutura de um objeto existente (ex: adicionar uma coluna). | *Exemplo:* `ALTER TABLE alunos ADD COLUMN Telefone_novo VARCHAR(20);` |
| **DROP** | Exclui completamente um objeto (tabela, índice, etc.). | *Exemplo:* `DROP TABLE professores;` |

**Exemplo Prático (DDL - `CREATE TABLE`):**
O comando abaixo define a estrutura da tabela de relacionamento, incluindo as chaves estrangeiras:
```sql
CREATE TABLE matricula (
    ID_matricula INT PRIMARY KEY AUTO_INCREMENT,
    ID_aluno INT,
    ID_turma INT,
    Data_matricula DATE NOT NULL,
    Nota_Final FLOAT,
    Frequencia FLOAT,
    FOREIGN KEY (ID_aluno) REFERENCES alunos(ID_aluno),
    FOREIGN KEY (ID_turma) REFERENCES turma(ID_turma)
);
```

## 2. DML (Data Manipulation Language) - Manipulação de Dados
O DML é a Linguagem de Manipulação de Dados. É usado para gerenciar os dados dentro da estrutura definida pelo DDL, realizando operações de leitura, inserção, modificação e remoção.

| Comando DDL | Definição | Exemplo de Uso no Projeto |
| :--- | :--- | :--- |
| **INSERT** | Adiciona novas linhas (registros) a uma tabela. |  *Exemplo:* `INSERT INTO ('Nome_completo_professor') / VALUES ('Tereza Cristina de Oliveira');` |
| **UPDATE** | Modifica dados existentes em linhas específicas. O uso da cláusula WHERE é essencial para especificar quais linhas serão afetadas. | *Exemplo:* `UPDATE matricula / SET Nota_Final = 10, Frequencia = 100 / WHERE ID_aluno = 1 AND ID_turma = 1;` |
| **DELETE** | Remove linhas de dados de uma tabela. A cláusula WHERE especifica as linhas a serem removidas. | *Exemplo:* `DELETE FROM alunos / WHERE CPF_aluno = '98765432109;` |

**Exemplo Prático (DML - `INSERT`):**
O comando abaixo Insere um novo aluno na tabela ``alunos``:


```sql
INSERT INTO alunos (
    Nome_completo_aluno, 
    Data_nascimento, 
    CPF_aluno, 
    Email_aluno, 
    Data_matricula_aluno, 
    ID_cursos
)
VALUES (
    'Lucas Pereira Rocha', 
    '2004-11-20', 
    '55544433322', 
    'lucas.rocha@aluno.br', 
    '2025-07-20', 
    1
);
