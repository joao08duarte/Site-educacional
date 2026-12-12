-- Script 1: um único registro
DELETE FROM alunos
WHERE matricula = 60;

-- Script 2: múltiplos registros
DELETE FROM conteudos
WHERE id_conteudo BETWEEN 15 AND 20;
