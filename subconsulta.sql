-- (1) Subconsulta envolvendo NOT EXISTS / IN
-- ex: Listar conteúdos que ainda não possuem nenhum registro de gerenciamento.

SELECT 
    c.id_conteudo,
    c.titulo,
    c.materia,
    c.fk_nivel_ensino_nivel
FROM conteudos c
WHERE NOT EXISTS (
    SELECT 1
    FROM gerenciamento g
    WHERE g.fk_conteudo_id_conteudo = c.id_conteudo
)
ORDER BY c.id_conteudo ASC;
