SELECT c.id_conteudo AS codigo,
       c.titulo AS conteudo,
       c.materia AS disciplina,
       c.fk_nivel_ensino_nivel AS nivel_ensino
FROM conteudos c
WHERE NOT EXISTS (
    SELECT *
    FROM gerenciamento g
    WHERE g.fk_conteudo_id_conteudo = c.id_conteudo
);
