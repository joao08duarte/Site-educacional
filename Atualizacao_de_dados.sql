-- Script 1: atualiza a descrição e a carga horária de um único
-- conteúdo, usando a chave primária (id_conteudo) como referência.
UPDATE conteudos
SET descricao = 'Classes, objetos, herança e polimorfismo (POO).',
    carga_horaria = 80
WHERE id_conteudo = 19;


-- Script 2: atualiza vários alunos de uma vez, mudando o nível
-- de ensino de 'Fundamental' para 'Médio'. Respeita a FK, pois
-- 'Médio' precisa existir na tabela de níveis de ensino.
UPDATE alunos
SET fk_nivel_ensino_nivel = 'Médio'
WHERE fk_nivel_ensino_nivel = 'Fundamental';
