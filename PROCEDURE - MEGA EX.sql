use db_instituicao;

-- Exercício 1: Crie uma procedure chamada insere_professor 
-- que insere um professor
-- na tabela professores e retorna o ID gerado.

SELECT * FROM tb_professores;

DELIMITER $$

CREATE PROCEDURE InserirProf(
IN p_nome_prof VARCHAR (100))
BEGIN 
INSERT INTO tb_professores (nome_prof)
VALUES (p_nome_prof);
SELECT LAST_INSERT_ID() as nova_id; -- mostra o antigo id
END $$
DELIMITER ; 
CALL InserirProf('Vanessa');

DROP procedure InserirProf;

-- Exercício 2: Crie uma procedure chamada atualiza_disciplina 
-- que recebe o ID de
-- uma disciplina e atualiza o nome dessa disciplina.

SELECT * FROM tb_disciplinas;

DELIMITER $$
CREATE PROCEDURE atualiza_disciplina(
IN p_id_disciplina INT,
IN p_nome_disci VARCHAR (100)
)
BEGIN 
UPDATE tb_disciplinas SET nome_disci = p_nome_disci WHERE id_disciplina = p_id_disciplina;
END $$
DELIMITER ; 
CALL atualiza_disciplina(3, 'logica');

-- Exercício 3: Crie uma procedure chamada remove_estudante que remove um
-- estudante da tabela estudantes com base no ID passado como parâmetro.

SELECT * FROM tb_estudantes;

DELIMITER $$ 

CREATE PROCEDURE remove_estudante(
IN p_id_estudante INT
)
BEGIN
DELETE FROM tb_estudantes WHERE id_estudante = p_id_estudante;
 SELECT CONCAT('Estudante com ID ', p_id_estudante, ' foi removido.') AS mensagem;
END $$

DELIMITER ;
CALL remove_estudante(1);
DROP PROCEDURE remove_estudante;

-- Exercício 4: Crie uma procedure chamada consulta_professor que retorna o nome e
-- departamento de um professor com base no ID passado.

SELECT * FROM tb_professores;

DELIMITER $$

CREATE PROCEDURE consulta_professor(
IN p_id_professor INT
)
BEGIN 
SELECT nome_prof, departamento FROM tb_professores WHERE id_professor = p_id_professor; 
END $$ 

DELIMITER ; 
CALL consulta_professor(1);
DROP PROCEDURE consulta_professor; 

-- Exercício 5: Crie uma procedure chamada atualiza_nota que atualiza a nota de um
-- estudante para uma disciplina específica, com base no ID da matrícula.

SELECT * FROM tb_notas;

DELIMITER $$ 
CREATE PROCEDURE atualiza_nota(
IN p_id_matricula INT,
IN p_nota FLOAT (5, 2)
)
BEGIN 
UPDATE tb_notas SET nota = p_nota WHERE id_matricula = p_id_matricula;
END $$ 

DELIMITER ;
CALL atualiza_nota(1, 5.8);



