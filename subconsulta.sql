SELECT 
    c.id_conteudo,
    c.titulo,
    c.materia,
    c.fk_nivel_ensino_nivel
FROM conteudos c
WHERE NOT EXISTS (
    SELECT *
    FROM gerenciamento g
    WHERE g.fk_conteudo_id_conteudo = c.id_conteudo
)
ORDER BY c.id_conteudo ASC;
