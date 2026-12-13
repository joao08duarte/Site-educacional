SELECT n."ID_nivel" AS nivel_ensino,
       COUNT(c.id_conteudo) AS total_conteudos,
       SUM(c.carga_horaria) AS carga_total,
       AVG(c.carga_horaria) AS carga_media
FROM nivel_ensino n
INNER JOIN conteudos c ON c.fk_nivel_ensino_nivel = n."ID_nivel"
GROUP BY n."ID_nivel"
HAVING SUM(c.carga_horaria) > 200;


SELECT id_usuario, nome, email
FROM usuarios
ORDER BY nome ASC;
