USE db_instituicao;

-- Exercício 1: Liste os cursos que possuem mais de  1 disciplinas associadas.
SELECT * FROM tb_cursos;
SELECT * FROM tb_disciplinas;

SELECT nome_curso FROM tb_cursos WHERE id_curso IN 
(SELECT id_curso FROM tb_disciplinas GROUP BY id_curso HAVING COUNT(id_disciplina) > 1);

-- Exercício 2: Liste os estudantes que estão matriculados em mais disciplinas do que a média de disciplinas por estudante.

SELECT nome_estud FROM tb_estudantes 
WHERE id_estudante IN (SELECT id_estudante FROM tb_matriculas GROUP BY id_estudante 
HAVING COUNT(id_disciplina) > (SELECT AVG(total) FROM 
(SELECT COUNT(id_disciplina) AS total FROM tb_matriculas GROUP BY id_estudante) AS T));

-- Exercício 3: Encontre os professores que ministram disciplinas com a maior média de notas.
SELECT P.nome_prof, D.nome_disci, N.nota FROM tb_professores AS P
INNER JOIN tb_disciplinas AS D
ON P.id_professor = D.id_professor
INNER JOIN tb_matriculas AS M
ON D.id_disciplina = m.id_disciplina
INNER JOIN tb_notas AS N
ON M.id_matricula = N.id_matricula WHERE nota > (SELECT AVG(nota) FROM tb_notas);

SELECT * FROM tb_professores; -- id_professor
SELECT * FROM tb_disciplinas; -- id_discplina  / id_professor
SELECT * FROM tb_matriculas; --  id_discplina / id_matricula
SELECT * FROM tb_notas; --  / id_matricula
(SELECT AVG(nota) FROM tb_notas);

-- Exercício 4: Liste os estudantes que possuem pelo menos uma nota abaixo da média geral de notas.

SELECT E.nome_estud, N.nota as 'Nota Abaixo da Média Total de Notas' FROM tb_estudantes as E
INNER JOIN tb_matriculas as M
ON E.id_estudante = M.id_estudante
INNER JOIN tb_notas as N
ON M.id_matricula = N.id_nota WHERE nota < (SELECT AVG(nota) FROM tb_notas);

SELECT * FROM tb_notas; -- id_matricula
SELECT * FROM tb_matriculas; -- id_estudante / id_disciplina

-- Exercício 5: Liste os professores que não possuem nenhuma disciplina com notas abaixo de 7.
SELECT P.nome_prof, D.nome_disci, N.nota FROM tb_professores AS P
INNER JOIN tb_disciplinas AS D
ON P.id_professor = D.id_professor
INNER JOIN tb_matriculas AS M
ON D.id_disciplina = m.id_disciplina
INNER JOIN tb_notas AS N
WHERE M.id_matricula = N.id_matricula 
AND N.nota < 7; 


