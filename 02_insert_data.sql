-- 02_insert_data.sql
INSERT INTO Autor (nome) VALUES ('Machado de Assis'),('J. K. Rowling'),('George Orwell');
INSERT INTO Categoria (descricao) VALUES ('Romance'),('Fantasia'),('Ficção Científica');
INSERT INTO Usuario (nome, email, tipo) VALUES ('Ana Oliveira', 'ana@gmail.com', 'aluno'),('Carlos Mendes', 'carlos@gmail.com', 'professor'),('Fernanda Souza', 'fernanda@gmail.com', 'funcionario');
INSERT INTO Livro (titulo, isbn, id_autor, id_categoria) VALUES ('Dom Casmurro', '123456789', 1, 1),('Harry Potter e a Pedra Filosofal', '987654321', 2, 2),('1984', '111222333', 3, 3);
INSERT INTO Emprestimo (id_usuario, id_livro, data_emprestimo, data_devolucao) VALUES (1, 1, '2025-03-01', NULL),(2, 2, '2025-03-02', '2025-03-10');
INSERT INTO Reserva (id_usuario, id_livro) VALUES (3, 3),(1, 2);
