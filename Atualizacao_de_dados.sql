UPDATE conteudos
SET descricao = 'Classes, objetos, herança e polimorfismo (POO).',
    carga_horaria = 80
WHERE id_conteudo = 19;

UPDATE alunos
SET fk_nivel_ensino_nivel = 'Médio'
WHERE fk_nivel_ensino_nivel = 'Fundamental';
