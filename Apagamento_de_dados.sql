-- Script 1: exclui um único aluno, usando a chave estrangeira
-- do usuário (fk_usuario_id_usuario = 19) como referência.
DELETE FROM alunos
WHERE fk_usuario_id_usuario = 19;

-- Script 1: exclui um único aluno, usando a chave estrangeira
-- do usuário (fk_usuario_id_usuario = 19) como referência.
DELETE FROM conteudos
WHERE id_conteudo BETWEEN 15 AND 20;
