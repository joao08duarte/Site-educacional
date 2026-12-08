USE projeto_sistema_educacional;

SELECT c.titulo, c.materia, g.data_acesso, g.modificacao
FROM conteudos c
JOIN gerenciamento g ON c.id_conteudo = g.fk_id_conteudo
WHERE g.data_acesso = (
    SELECT MAX(data_acesso) 
    FROM gerenciamento
);

SELECT id_usuario, nome, email
FROM usuarios
WHERE id_usuario IN (
    SELECT id_usuario 
    FROM alunos
);

SELECT id_conteudo, titulo, materia, fk_nivel_ensino
FROM conteudos
WHERE fk_nivel_ensino NOT IN (
    SELECT nivel 
    FROM nivel_ensino 
    WHERE nivel IN ('Fundamental', 'Técnico')
);

SELECT DISTINCT c.id_conteudo, c.titulo, g.data_acesso
FROM conteudos c
JOIN gerenciamento g ON c.id_conteudo = g.fk_id_conteudo
WHERE g.data_acesso = ANY (
    SELECT data_acesso 
    FROM gerenciamento 
    WHERE fk_administrador = 2
);

SELECT g.data_acesso, c.titulo, g.modificacao
FROM gerenciamento g
JOIN conteudos c ON g.fk_id_conteudo = c.id_conteudo
WHERE g.data_acesso > ALL (
    SELECT g2.data_acesso
    FROM gerenciamento g2
    JOIN conteudos c2 ON g2.fk_id_conteudo = c2.id_conteudo
    WHERE c2.fk_nivel_ensino = 'Fundamental'
);

SELECT a.cod_adm, u.nome, u.email
FROM administrador a
JOIN usuarios u ON a.fk_id_usuario = u.id_usuario
WHERE EXISTS (
    SELECT 1
    FROM gerenciamento g
    WHERE g.fk_administrador = a.cod_adm
);

SELECT c.id_conteudo, c.titulo, c.materia, c.fk_nivel_ensino
FROM conteudos c
WHERE NOT EXISTS (
    SELECT 1
    FROM gerenciamento g
    WHERE g.fk_id_conteudo = c.id_conteudo
);

SELECT 
    a.cod_adm,
    u.nome AS administrador,
    (SELECT COUNT(*) 
     FROM gerenciamento g 
     WHERE g.fk_administrador = a.cod_adm) AS total_modificacoes
FROM administrador as a
JOIN usuarios as u ON a.fk_id_usuario = u.id_usuario;