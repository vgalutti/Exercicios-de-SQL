USE db_instituicao;
 
-- Exercício 1: Crie um trigger chamado verifica_nota_maxima que impede a inserção de uma nota superior a 10.

SELECT * FROM tb_notas;
INSERT INTO tb_notas (id_matricula, nota, data_lancamento) VALUES 
(1, 9.0, '2025-06-10'),
(2, 5.0, '2025-06-16'),
(3, 8.5, '2025-06-20'),
(4, 7.0, '2025-06-23'),
(5, 6.5, '2025-06-15'),
(6, 11, '2025-06-25');

-- Exercicio 2. Crie um trigger chamado atualiza_data_matricula que atualiza a data
-- de matrícula para a data atual sempre que uma nova matrícula for inserida.

CREATE DEFINER=`root`@`localhost` TRIGGER `Atualiza_Data_Matricula` BEFORE INSERT ON `tb_matriculas` FOR EACH ROW BEGIN
SET new.data_matricula = CURDATE();
END

-- Exercício 3: Crie um trigger chamado impede_deletar_disciplina que impeça a
-- exclusão de disciplinas que ainda possuem estudantes matriculados.

CREATE DEFINER=`root`@`localhost` TRIGGER `impede_deletar_matricula` BEFORE DELETE ON `tb_matriculas` FOR EACH ROW BEGIN
 IF EXISTS (
        SELECT *
        FROM tb_matriculas
        WHERE id_disciplina = OLD.id_disciplina
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Não é possível deletar: existem estudantes matriculados nessa disciplina.';
    END IF;
END; 