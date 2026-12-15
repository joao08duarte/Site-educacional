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


-- (3) Consulta com INNER JOIN
-- ex: Listar os alunos com nome, e-mail, matrícula e nível de ensino.

SELECT u.nome AS aluno, u.email, a.matricula, a.fk_nivel_ensino_nivel AS nivel_ensino
FROM alunos a
INNER JOIN usuarios u ON a.fk_usuario_id_usuario = u.id_usuario
ORDER BY u.nome;


