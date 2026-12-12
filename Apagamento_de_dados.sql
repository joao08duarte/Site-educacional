-- Script 1: um único registro
DELETE FROM alunos
WHERE matricula = 60;

-- Script 2: múltiplos registros
-- gerenciamento referencia conteudos, então os registros dependentes saem primeiro
DELETE FROM gerenciamento
WHERE fk_conteudo_id_conteudo BETWEEN 15 AND 20;

DELETE FROM conteudos
WHERE id_conteudo BETWEEN 15 AND 20;
