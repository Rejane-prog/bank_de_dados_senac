CREATE TABLE professores (
    ID_professor INT PRIMARY KEY AUTO_INCREMENT,
    Nome_completo_professor VARCHAR(200) NOT NULL,
    CPF_professor VARCHAR(11) NOT NULL UNIQUE,
    Email_professor VARCHAR(100) NOT NULL UNIQUE,
    Telefone_professor VARCHAR(20),
    Nivel_academico_professor VARCHAR(45),
    Data_da_contratacao DATE NOT NULL
);
INSERT INTO professores (Nome_completo_professor, CPF_professor, Email_professor, Data_da_contratacao, Nivel_academico_professor) VALUES ('Tereza Cristina de Oliveira','15700685689','terezacoliveira@pe.senac.br','2016-09-06','Doutorado');
INSERT INTO professores (Nome_completo_professor, CPF_professor, Email_professor, Data_da_contratacao, Nivel_academico_professor) VALUES ('Heuryk Wylk','15752685656','Heuryk.Wylk@pe.senac.br','2025-09-06','Doutorado');

CREATE TABLE cursos (
    ID_cursos INT PRIMARY KEY AUTO_INCREMENT,
    Nome_curso VARCHAR(150) NOT NULL UNIQUE,
    Nivel VARCHAR(50) NOT NULL,
    Duracao_semestres INT NOT NULL,
    Coordenador_ID INT,
    Carga_horaria_total INT NOT NULL,
    FOREIGN KEY (Coordenador_ID) REFERENCES professores(ID_professor)
);
INSERT INTO cursos (Nome_curso, Nivel, Duracao_semestres, Coordenador_ID, Carga_horaria_total) VALUES ('Análise e Desenvolvimento de Sistemas', 'Tecnólogo', 5, 1, 2100);

CREATE TABLE disciplina (
    ID_disciplina INT PRIMARY KEY AUTO_INCREMENT,
    Nome_disciplina VARCHAR(150) NOT NULL,
    Ementa VARCHAR(500),
    Carga_horaria INT NOT NULL,
    Creditos INT,
    ID_cursos INT,
    FOREIGN KEY (ID_cursos) REFERENCES cursos(ID_cursos)
);
INSERT INTO disciplina (Nome_disciplina, Carga_horaria, Creditos, ID_cursos) VALUES ('Banco da Dados', 50, 4, 1);

CREATE TABLE alunos (
    ID_aluno INT PRIMARY KEY AUTO_INCREMENT,
    Nome_completo_aluno VARCHAR(200) NOT NULL,
    Data_nascimento DATE,
    CPF_aluno VARCHAR(11) NOT NULL UNIQUE,
    Email_aluno VARCHAR(100) NOT NULL UNIQUE,
    Telefone_aluno VARCHAR(20),
    Endereco VARCHAR(200),
    Cidade VARCHAR(100),
    Estado CHAR(2),
    Data_matricula_aluno DATE NOT NULL,
    ID_cursos INT,
    FOREIGN KEY (ID_cursos) REFERENCES cursos(ID_cursos)
);
INSERT INTO alunos (Nome_completo_aluno, Data_nascimento, CPF_aluno, Email_aluno, Data_matricula_aluno, ID_cursos) VALUES ('Rejane Ferreira De Mendonça', '2006-04-09', '14765432109', 'rejanemendonca88@gmail.com', '2025-07-20', 1);
INSERT INTO alunos (Nome_completo_aluno, Data_nascimento, CPF_aluno, Email_aluno, Data_matricula_aluno, ID_cursos) VALUES ('Adely Silva Braz', '2005-04-09', '98765432109', 'adely.braz5835454@edu.pe.senac.br', '2025-07-20', 1);

CREATE TABLE turma (
    ID_turma INT PRIMARY KEY AUTO_INCREMENT,
    Ano YEAR NOT NULL,
    Semestre INT NOT NULL,
    ID_disciplina INT,
    ID_professor INT,
    Horario VARCHAR(100),
    Limite_alunos INT,
    FOREIGN KEY (ID_disciplina) REFERENCES disciplina(ID_disciplina),
    FOREIGN KEY (ID_professor) REFERENCES professores(ID_professor)
);
INSERT INTO turma (Ano, Semestre, ID_disciplina, ID_professor, Horario) VALUES (2025, 2, 1, 1, 'Terça-Feira , 18h00 até 22:10');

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
INSERT INTO matricula (ID_aluno, ID_turma, Data_matricula) VALUES (1, 1, '2025-07-20');

UPDATE disciplina SET Carga_horaria = 60 WHERE Nome_disciplina = 'Banco da Dados';
UPDATE matricula SET Nota_Final = 10, Frequencia = 100 WHERE ID_aluno = 1 AND ID_turma = 1;
DELETE FROM professores WHERE ID_professor = 2;
DELETE FROM alunos WHERE CPF_aluno = '98765432109';