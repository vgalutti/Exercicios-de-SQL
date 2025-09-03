CREATE DATABASE db_instituicao;
USE db_instituicao; 

-- Você deve criar um sistema de banco de dados para gerenciar uma instituição de ensino
-- superior. Esse banco de dados deve incluir informações sobre estudantes, cursos,
-- professores, disciplinas, matrículas e notas. Cada uma dessas tabelas deve ser criada
-- com atributos e relações conforme descrito abaixo.

-- DDL (CRIAÇÃO DE TABELAS E RELACIONAMENTOS)

CREATE TABLE tb_cursos(
id_curso INT (10) NOT NULL AUTO_INCREMENT,
nome_curso VARCHAR (100),
duracao_anos INT (10),
PRIMARY KEY (id_curso)
);

CREATE TABLE tb_professores(
id_professor INT (10) NOT NULL AUTO_INCREMENT,
nome_prof VARCHAR (100),
departamento VARCHAR (100),
PRIMARY KEY (id_professor)
);

ALTER TABLE tb_professores ADD ano_admissao VARCHAR (100);

CREATE TABLE tb_disciplinas(
id_disciplina INT (10) NOT NULL AUTO_INCREMENT, 
nome_disci VARCHAR (100), 
id_curso INT,
id_professor INT,
PRIMARY KEY (id_disciplina),
FOREIGN KEY (id_curso) REFERENCES tb_cursos(id_curso),
FOREIGN KEY (id_professor) REFERENCES tb_professores(id_professor)
);

CREATE TABLE tb_estudantes(
id_estudante INT(10) NOT NULL AUTO_INCREMENT,
nome_estud VARCHAR(10),
data_nascimento DATE, 
email VARCHAR (100),
id_curso INT, 
data_matricula DATE,
PRIMARY KEY (id_estudante),
FOREIGN KEY (id_curso) REFERENCES tb_cursos (id_curso)
);

CREATE TABLE tb_matriculas(
id_matricula INT(10) NOT NULL AUTO_INCREMENT, 
id_estudante INT,
id_disciplina INT, 
data_matricula DATE,
PRIMARY KEY (id_matricula),
FOREIGN KEY (id_estudante) REFERENCES tb_estudantes (id_estudante),
FOREIGN KEY (id_disciplina) REFERENCES tb_disciplinas (id_disciplina)
);

CREATE TABLE tb_notas(
id_nota INT (10) NOT NULL AUTO_INCREMENT,
id_matricula INT,
nota FLOAT(5, 2),
data_lancamento DATE,
PRIMARY KEY (id_nota),
FOREIGN KEY (id_matricula) REFERENCES tb_matriculas (id_matricula)
);
DROP TABLE tb_notas;