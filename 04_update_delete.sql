-- 04_update_delete.sql
UPDATE Livro SET status = 'emprestado' WHERE id_livro = 1;
UPDATE Usuario SET tipo = 'professor' WHERE email = 'ana@gmail.com';
UPDATE Categoria SET descricao = 'Ficção Distópica' WHERE id_categoria = 3;
DELETE FROM Reserva WHERE id_reserva = 1;
DELETE FROM Emprestimo WHERE id_emprestimo = 2;
DELETE FROM Usuario WHERE id_usuario = 3;
