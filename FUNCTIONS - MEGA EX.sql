USE db_instituicao;

-- Exercício 1: Crie uma função chamada idade_estudante que receba a data de
-- nascimento de um estudante e retorne à idade.

SELECT * FROM tb_estudantes;
DELIMITER $$

CREATE FUNCTION fn_idadeEstudante (p_data_nascimento DATE)
RETURNS INT DETERMINISTIC
BEGIN 
	DECLARE idade INT; -- USADO PARA DECLARAR VARIAVEL 
    SET idade = TIMESTAMPDIFF(YEAR, p_data_nascimento, CURDATE());
    RETURN idade;
END $$

DELIMITER ; 

SELECT fn_idadeEstudante(data_nascimento) AS idade
FROM tb_estudantes
WHERE id_estudante = 1;

-- Exercício 2: Crie uma função chamada total_estudantes_disciplina que receba o ID
-- de uma disciplina e retorne o número de estudantes matriculados nela.

SELECT * FROM tb_disciplinas;
SELECT * FROM tb_matriculas; -- id_estudante / id_disciplina
DELIMITER $$ 

CREATE FUNCTION total_estudante_disciplina(p_id_disciplina INT)
RETURNS INT DETERMINISTIC 
BEGIN 
	DECLARE total_matriculado INT; 
		 SELECT COUNT(*) INTO total_matriculado -- INTO significa guardar o resultado dentro da variavel (declare)
		FROM tb_matriculas
		WHERE id_disciplina = p_id_disciplina;
        RETURN total_matriculado; 
END $$ 

DELIMITER ;

SELECT nome_disci, total_estudante_disciplina(1) as qtd_estudante FROM tb_disciplinas;

-- Exercício 3: Crie uma função chamada nota_maxima que retorne a maior nota
-- registrada na tabela notas.

SELECT * FROM tb_notas;

DELIMITER $$ 

CREATE FUNCTION nota_maxima() -- NÃO É OBRIGATORIO TER PARAMETRO
RETURNS DECIMAL(5,2) DETERMINISTIC 
BEGIN 
	DECLARE maxima DECIMAL (5,2);
		SELECT max(nota) INTO maxima
        FROM tb_notas; 
        RETURN maxima;
END $$

DELIMITER ; 
SELECT nota_maxima() as maior_nota;

-- Exercício 4: Crie uma função chamada disciplina_do_curso que receba o ID de um
-- curso e retorne o nome da disciplina associada.

SELECT * FROM tb_disciplinas;

SELECT * FROM tb_cursos;

DELIMITER $$

CREATE FUNCTION disciplina_do_curso(id_curso INT)
RETURNS VARCHAR(100) DETERMINISTIC 
BEGIN 
	DECLARE nome_disciplina VARCHAR(100);
	
	SELECT nome_disci INTO nome_disciplina
     FROM tb_disciplinas WHERE id_curso = id_disciplina;
     RETURN nome_disciplina;
     
END $$ 

DELIMITER ;
SELECT disciplina_do_curso(4) as Disciplina;
DROP FUNCTION disciplina_do_curso;

-- Exercício 5: Crie uma função chamada media_notas_curso que receba o ID de um
-- curso e retorne a média das notas dos estudantes matriculados nesse curso.

SELECT * FROM tb_notas;
SELECT * FROM tb_matriculas;

DELIMITER $$ 
CREATE FUNCTION media_nota_curso(p_id_curso INT)
RETURNS DECIMAL (5,2) DETERMINISTIC
BEGIN 
	DECLARE media DECIMAL(5,2);
		SELECT AVG(N.nota) INTO media
    FROM tb_notas as N
    JOIN tb_matriculas as M ON N.id_matricula = M.id_matricula
    JOIN tb_estudantes as E ON M.id_estudante = E.id_estudante
    WHERE E.id_curso = p_id_curso;

    RETURN media;
END $$

DELIMITER ;
SELECT nome_curso, media_nota_curso(id_curso) as media_nota FROM tb_cursos;

