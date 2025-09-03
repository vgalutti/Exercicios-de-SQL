USE db_instituicao;

-- DML (INSERÇÃO DE DADOS):
-- Insira 5 novos registros de professores, cursos, disciplinas, estudantes, matriculas, notas

SELECT * FROM tb_cursos;
INSERT INTO tb_cursos (nome_curso, duracao_anos) VALUES
('Ciência de Dados', 2),
('Engenharia de Software', 4),
('Administração', 3);

DELETE from tb_cursos WHERE id_curso = 10;

SELECT * FROM tb_professores;
INSERT INTO tb_professores (nome_prof, departamento) VALUES 
('Jessica', 'TI'),
('Carlos', 'Adm'),
('Carol', 'Engenharia'),
('Anderson', 'TI'),
('Laura', 'Adm');

UPDATE tb_professores SET ano_admissao = '2019-02-28' WHERE id_professor = '1';


SELECT * FROM tb_disciplinas;
INSERT INTO tb_disciplinas (nome_disci) VALUES 
('SQL'), 
('Contabilidade'),
('Calculo'),
('Python'), 
('Economia');
UPDATE tb_disciplinas SET id_curso = '3' WHERE id_disciplina = '1';

SELECT * FROM tb_estudantes;
INSERT INTO tb_estudantes (nome_estud, data_nascimento, email, id_curso, data_matricula) VALUES 
('vitoria', '2005-01-06', 'vitoria@gmail.com', 2, '2025-01-15'),
('joao', '1998-07-12', 'joaosilva@hotmail.com', 1, '2025-02-03'),
('mariana', '2001-03-25', 'mariana.santos@gmail.com', 4, '2025-01-28'),
('carlos', '1995-11-09', 'carlos.a@gmail.com', 5, '2025-03-10'),
('beatriz', '2003-05-18', 'bia.rocha@yahoo.com', 3, '2025-02-21');

SELECT * FROM tb_matriculas;
INSERT INTO tb_matriculas (id_estudante, id_disciplina, data_matricula) VALUES
(1, 2, '2025-01-15'),
(2, 1, '2025-02-03'),
(3, 4, '2025-01-28'), 
(4, 5, '2025-03-10'),
(5,3, '2025-02-21');

SELECT * FROM tb_notas;
INSERT INTO tb_notas (id_matricula, nota, data_lancamento) VALUES 
(1, 9.0, '2025-06-10'),
(2, 5.0, '2025-06-16'),
(3, 8.5, '2025-06-20'),
(4, 7.0, '2025-06-23'),
(5, 6.5, '2025-06-15');