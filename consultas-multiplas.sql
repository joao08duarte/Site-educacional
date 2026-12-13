SELECT 
    ne.id_nivel AS nivel_ensino,
    COUNT(c.id_conteudo) AS total_conteudos,
    SUM(c.carga_horaria) AS carga_horaria_total
FROM nivel_ensino ne
INNER JOIN conteudos c ON ne.id_nivel = c.fk_nivel_ensino_nivel
GROUP BY ne.id_nivel
HAVING COUNT(c.id_conteudo) >= 3
ORDER BY total_conteudos DESC;
