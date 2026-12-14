-- (1) consulta simples para visualização de conteúdos da tabela.

SELECT titulo, materia, descricao
FROM conteudos
ORDER BY titulo ASC;

-- (2) visualização simples de usuários cadastrados.

SELECT id_usuario, nome, email
FROM usuarios
ORDER BY nome ASC;
