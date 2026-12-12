-- Script 1: um único registro
UPDATE conteudos
SET descricao = 'POO'
WHERE id_conteudo = 19;

-- Script 2: múltiplos registros
UPDATE alunos
SET fk_nivel_ensino_nivel = 'Médio'
WHERE fk_nivel_ensino_nivel = 'Fundamental';
