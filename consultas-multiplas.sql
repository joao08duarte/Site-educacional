-- (1) consulta com INNER JOIN, GROUP BY, HAVING, COUNT.
-- ex: Exibir os níveis de ensino cujo carga horária de conteúdos ultrapasse 200 horas

SELECT n."ID_nivel" AS nivel_ensino,
       COUNT(c.id_conteudo) AS total_conteudos,
       SUM(c.carga_horaria) AS carga_total,
       AVG(c.carga_horaria) AS carga_media
FROM nivel_ensino n
INNER JOIN conteudos c ON c.fk_nivel_ensino_nivel = n."ID_nivel"
GROUP BY n."ID_nivel"
HAVING SUM(c.carga_horaria) > 200;


-- (2) Consulta com operadores especiais (JOIN, BETWEEN, LIKE)
-- ex: Filtrar logs de 'Cadastro%' realizados entre 01/11/2026 e 10/11/2026.

SELECT 
    g.data_acessos,
    u.nome AS administrador,
    c.titulo AS conteudo,
    g.modificacao
FROM gerenciamento g
INNER JOIN administrador a ON g.fk_administrador_fk_usuario_id_usuario = a.cod_adm
INNER JOIN usuarios u      ON a.fk_usuario_id_usuario = u.id_usuario
INNER JOIN conteudos c     ON g.fk_conteudo_id_conteudo = c.id_conteudo
WHERE g.data_acessos BETWEEN '2026-11-01' AND '2026-11-10'
  AND g.modificacao LIKE 'Cadastro%'
ORDER BY g.data_acessos ASC;


-- (3) Consulta com Agregação, GROUP BY, HAVING
-- ex: Contar conteúdos por nível de ensino que possuem 3 ou mais conteúdos.

select
  ne."ID_nivel" as nivel_ensino,
  COUNT(c.id_conteudo) as total_conteudos,
  SUM(c.carga_horaria) as carga_horaria_total
from
  nivel_ensino ne
  inner join conteudos c on ne."ID_nivel" = c.fk_nivel_ensino_nivel
group by
  ne."ID_nivel"
having
  COUNT(c.id_conteudo) >= 3
order by
  total_conteudos desc;



