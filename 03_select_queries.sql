-- 03_select_queries.sql
SELECT l.titulo, a.nome AS autor, c.descricao AS categoria
FROM Livro l
JOIN Autor a ON a.id_autor = l.id_autor
LEFT JOIN Categoria c ON c.id_categoria = l.id_categoria;

SELECT id_livro, titulo FROM Livro WHERE status = 'disponivel';

SELECT e.id_emprestimo, u.nome AS usuario, l.titulo AS livro, e.data_emprestimo
FROM Emprestimo e
JOIN Usuario u ON u.id_usuario = e.id_usuario
JOIN Livro l ON l.id_livro = e.id_livro
ORDER BY e.data_emprestimo DESC;

SELECT nome, email FROM Usuario WHERE email LIKE '%gmail%';

SELECT * FROM Livro ORDER BY titulo ASC LIMIT 2;
