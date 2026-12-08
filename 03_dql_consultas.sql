USE projeto_sistema_educacional;
SELECT id_conteudo, titulo, descricao, fk_nivel_ensino
FROM conteudos
WHERE materia = 'Matemática'
ORDER BY fk_nivel_ensino ASC;

SELECT 
    g.data_acesso,
    u.nome AS administrador,
    c.titulo AS conteudo,
    c.materia,
    g.modificacao
FROM gerenciamento as g
INNER JOIN administrador as  a ON g.fk_administrador = a.cod_adm
INNER JOIN usuarios as u ON a.fk_id_usuario = u.id_usuario
INNER JOIN conteudos as c ON g.fk_id_conteudo = c.id_conteudo
ORDER BY g.data_acesso DESC;

SELECT 
    ne.nivel AS nivel_ensino,
    COUNT(c.id_conteudo) AS total_conteudos
FROM nivel_ensino ne
LEFT JOIN conteudos c ON ne.nivel = c.fk_nivel_ensino
GROUP BY ne.nivel
ORDER BY total_conteudos DESC;

SELECT 
    materia,
    COUNT(id_conteudo) AS quantidade_conteudos
FROM conteudos
GROUP BY materia
HAVING COUNT(id_conteudo) >= 2;