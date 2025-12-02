-- 01_create_tables.sql
CREATE TABLE Autor (
    id_autor SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
);
CREATE TABLE Categoria (
    id_categoria SERIAL PRIMARY KEY,
    descricao VARCHAR(255) NOT NULL
);
CREATE TABLE Usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    tipo VARCHAR(50) NOT NULL
);
CREATE TABLE Livro (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(500) NOT NULL,
    isbn VARCHAR(20),
    id_autor INTEGER NOT NULL REFERENCES Autor(id_autor) ON DELETE RESTRICT,
    id_categoria INTEGER REFERENCES Categoria(id_categoria) ON DELETE SET NULL,
    status VARCHAR(50) DEFAULT 'disponivel' NOT NULL
);
CREATE TABLE Emprestimo (
    id_emprestimo SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
    id_livro INTEGER NOT NULL REFERENCES Livro(id_livro) ON DELETE CASCADE,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE
);
CREATE TABLE Reserva (
    id_reserva SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL REFERENCES Usuario(id_usuario) ON DELETE CASCADE,
    id_livro INTEGER NOT NULL REFERENCES Livro(id_livro) ON DELETE CASCADE,
    data_reserva TIMESTAMP NOT NULL DEFAULT NOW()
);
