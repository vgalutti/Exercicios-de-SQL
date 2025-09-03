USE db_instituicao;

-- DQL (CONSULTA DE DADOS):

-- Exercício 1: Liste todos os estudantes cadastrados na tabela estudantes que
-- pertencem ao curso de Ciência de Dados e foram matriculados em 2024.

SELECT E.nome_estud, C.nome_curso, E.data_matricula FROM tb_estudantes as E
INNER JOIN tb_cursos as C
ON E.id_curso = C.id_curso
WHERE C.nome_curso = 'Ciência de Dados' and E.data_matricula BETWEEN '2024-01-01' AND '2024-12-31';

-- Exercício 2: Liste todos os professores que pertencem ao departamento de Ciência
-- da Computação e possuem mais de 5 anos de experiência.

SELECT * FROM tb_professores;
SELECT nome_prof, departamento, ano_admissao FROM tb_professores 
WHERE departamento = 'TI' AND (YEAR(NOW()) - ano_admissao) > 5; 

-- Exercício 3: Liste os nomes dos estudantes e suas notas nas disciplinas, ordenados
-- pela nota em ordem decrescente e, em caso de empate, pelo nome do estudante
-- em ordem alfabética.
SELECT * FROM tb_notas;

SELECT E.nome_estud, N.nota FROM tb_notas as N
INNER JOIN tb_matriculas as M
	ON N.id_matricula = M.id_matricula
INNER JOIN tb_estudantes as E
	ON M.id_estudante = E.id_estudante
ORDER BY N.nota DESC, E.nome_estud ASC;

-- Exercício 4: Encontre a média das notas dos estudantes no curso de 
-- Engenharia de Software.

SELECT C.nome_curso, AVG(N.nota) as 'Media da Nota' FROM tb_notas as N
INNER JOIN tb_matriculas as M
	ON N.id_matricula = M.id_matricula
INNER JOIN tb_estudantes as E
	ON M.id_estudante = E.id_estudante
INNER JOIN tb_cursos as C
	ON E.id_curso = C.id_curso
WHERE C.nome_curso = 'Engenharia de Software';

-- Exercício 5: Liste os cursos que possuem mais de 5 estudantes matriculados.
-- Exiba o nome do curso e o total de estudantes matriculados.

SELECT nome_curso as 'Nome Curso', count(E.id_curso) as 'Total de Estudante' FROM tb_cursos as C
INNER JOIN tb_estudantes as E
ON C.id_curso = E.id_curso
GROUP BY C.id_curso, C.nome_curso
HAVING COUNT(E.id_estudante) > 5;