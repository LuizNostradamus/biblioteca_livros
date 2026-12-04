CREATE DATABASE biblioteca;
USE biblioteca;

SHOW GRANTS FOR '3fNUW3yv9gq9Kwp.kaua';

CREATE USER '3fNUW3yv9gq9Kwp.luiz'       IDENTIFIED BY 'SenhaForte#1';
CREATE USER '3fNUW3yv9gq9Kwp.kauan'   IDENTIFIED BY 'SenhaForte#2';
CREATE USER '3fNUW3yv9gq9Kwp.kaua'       IDENTIFIED BY 'SenhaForte#3';
CREATE USER '3fNUW3yv9gq9Kwp.adriano'      IDENTIFIED BY 'SenhaForte#4';

GRANT ALL PRIVILEGES ON biblioteca.* TO '3fNUW3yv9gq9Kwp.luiz' WITH GRANT OPTION;

-- 2. Bibliotecário (acervo)
GRANT SELECT, INSERT, UPDATE, DELETE ON biblioteca.Livro       TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT, INSERT, UPDATE, DELETE ON biblioteca.Autor       TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT, INSERT, UPDATE, DELETE ON biblioteca.Editora     TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT, INSERT, UPDATE, DELETE ON biblioteca.Categoria   TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT, INSERT, UPDATE, DELETE ON biblioteca.Livro_Autor TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT, INSERT, UPDATE, DELETE ON biblioteca.Exemplar    TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT ON biblioteca.Leitor          TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT ON biblioteca.Emprestimo      TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT ON biblioteca.Item_Emprestimo TO '3fNUW3yv9gq9Kwp.kauan';
GRANT SELECT ON biblioteca.Reserva         TO '3fNUW3yv9gq9Kwp.kauan';

-- 3. Atendente (balcão)
GRANT SELECT ON biblioteca.Livro       TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT ON biblioteca.Autor       TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT ON biblioteca.Editora     TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT ON biblioteca.Categoria   TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT ON biblioteca.Livro_Autor TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT, UPDATE ON biblioteca.Exemplar TO '3fNUW3yv9gq9Kwp.kaua'; 
GRANT SELECT, INSERT, UPDATE ON biblioteca.Leitor          TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT, INSERT, UPDATE ON biblioteca.Emprestimo      TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT, INSERT, UPDATE ON biblioteca.Item_Emprestimo TO '3fNUW3yv9gq9Kwp.kaua';
GRANT SELECT, INSERT, UPDATE ON biblioteca.Reserva         TO '3fNUW3yv9gq9Kwp.kaua';

-- 4. Financeiro
GRANT SELECT ON biblioteca.* TO '3fNUW3yv9gq9Kwp.adriano';
GRANT INSERT, UPDATE ON biblioteca.Multa TO '3fNUW3yv9gq9Kwp.adriano';

CREATE TABLE Editora (
    id_editora INT PRIMARY KEY AUTO_INCREMENT,
    nome       VARCHAR(100) NOT NULL,
    cidade     VARCHAR(80)  NOT NULL
);

CREATE TABLE Categoria (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome         VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Autor (
    id_autor      INT PRIMARY KEY AUTO_INCREMENT,
    nome          VARCHAR(50) NOT NULL,
    nacionalidade VARCHAR(50) NOT NULL
);

CREATE TABLE Livro (
    id_livro      INT PRIMARY KEY AUTO_INCREMENT,
    titulo        VARCHAR(150) NOT NULL,
    ano_publicado VARCHAR(4)   NOT NULL,
    isbn          VARCHAR(100) NOT NULL UNIQUE,
    id_editora    INT NOT NULL,
    id_categoria  INT NOT NULL,
    FOREIGN KEY (id_editora)   REFERENCES Editora(id_editora),
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Livro_Autor (
    id_livro INT NOT NULL,
    id_autor INT NOT NULL,
    PRIMARY KEY (id_livro, id_autor),
    FOREIGN KEY (id_livro) REFERENCES Livro(id_livro),
    FOREIGN KEY (id_autor) REFERENCES Autor(id_autor)
);

CREATE TABLE Exemplar (
    id_exemplar  INT PRIMARY KEY AUTO_INCREMENT,
    codigo_tombo INT NOT NULL UNIQUE,
    estado       VARCHAR(50) NOT NULL,
    disponivel   VARCHAR(3)  NOT NULL,
    livro_id     INT NOT NULL,
    FOREIGN KEY (livro_id) REFERENCES Livro(id_livro)
);

CREATE TABLE Leitor (
    id_leitor     INT PRIMARY KEY AUTO_INCREMENT,
    cpf           VARCHAR(14)  NOT NULL UNIQUE,
    data_cadastro DATE         NOT NULL,
    telefone      VARCHAR(20)  NOT NULL,
    email         VARCHAR(100) NOT NULL,
    nome          VARCHAR(100) NOT NULL
);

CREATE TABLE Funcionario (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome           VARCHAR(100) NOT NULL,
    cargo          VARCHAR(50)  NOT NULL
);

CREATE TABLE Emprestimo (
    id_emprestimo   INT PRIMARY KEY AUTO_INCREMENT,
    data_prevista   DATE NOT NULL,
    data_emprestimo DATE NOT NULL,
    id_leitor       INT NOT NULL,
    id_funcionario  INT NOT NULL,
    FOREIGN KEY (id_leitor)      REFERENCES Leitor(id_leitor),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario)
);

CREATE TABLE Item_Emprestimo (
    id_emprestimo  INT NOT NULL,
    id_exemplar    INT NOT NULL,
    data_devolucao DATE NULL,
    PRIMARY KEY (id_emprestimo, id_exemplar),
    FOREIGN KEY (id_emprestimo) REFERENCES Emprestimo(id_emprestimo),
    FOREIGN KEY (id_exemplar)   REFERENCES Exemplar(id_exemplar)
);

CREATE TABLE Reserva (
    id_reserva     INT PRIMARY KEY AUTO_INCREMENT,
    data_reserva   DATE NOT NULL,
    status_reserva VARCHAR(20) NOT NULL,
    id_leitor      INT NOT NULL,
    id_livro       INT NOT NULL,
    FOREIGN KEY (id_leitor) REFERENCES Leitor(id_leitor),
    FOREIGN KEY (id_livro)  REFERENCES Livro(id_livro)
);

CREATE TABLE Multa (
    id_multa      INT PRIMARY KEY AUTO_INCREMENT,
    valor         DECIMAL(8,2) NOT NULL,
    pago          VARCHAR(3)   NOT NULL,
    id_emprestimo INT NOT NULL,
    FOREIGN KEY (id_emprestimo) REFERENCES Emprestimo(id_emprestimo)
);

INSERT INTO Editora (nome, cidade) VALUES
    ('Companhia das Letras', 'São Paulo'),
    ('Rocco', 'Rio de Janeiro'),
    ('Intrínseca', 'Rio de Janeiro');

INSERT INTO Categoria (nome) VALUES
    ('Romance'), ('Fantasia'), ('Tecnologia'), ('Biografia');

INSERT INTO Autor (nome, nacionalidade) VALUES
    ('Machado de Assis', 'Brasileira'),
    ('J. K. Rowling', 'Britânica'),
    ('Clarice Lispector', 'Brasileira'),
    ('Robert C. Martin', 'Americana');

INSERT INTO Livro (titulo, ano_publicado, isbn, id_editora, id_categoria) VALUES
    ('Dom Casmurro', '1899', '978-85-0000-001-1', 1, 1),
    ('Harry Potter e a Pedra Filosofal', '1997', '978-85-0000-002-2', 2, 2),
    ('A Hora da Estrela', '1977', '978-85-0000-003-3', 2, 1),
    ('Código Limpo', '2008', '978-85-0000-004-4', 3, 3);

INSERT INTO Livro_Autor (id_livro, id_autor) VALUES
    (1, 1), (2, 2), (3, 3), (4, 4);

INSERT INTO Exemplar (codigo_tombo, estado, disponivel, livro_id) VALUES
    (1001, 'bom', 'sim', 1),
    (1002, 'bom', 'sim', 1),
    (1003, 'regular', 'sim', 2),
    (1004, 'bom', 'sim', 3),
    (1005, 'bom', 'sim', 4);

INSERT INTO Leitor (cpf, data_cadastro, telefone, email, nome) VALUES
    ('111.111.111-11', '2026-10-01', '(61) 90000-0001', 'ana@email.com',   'Ana Souza'),
    ('222.222.222-22', '2026-10-05', '(61) 90000-0002', 'bruno@email.com', 'Bruno Lima'),
    ('333.333.333-33', '2026-10-10', '(61) 90000-0003', 'carla@email.com', 'Carla Dias');

INSERT INTO Funcionario (nome, cargo) VALUES
    ('Integrante 1', 'Administrador'),
    ('Integrante 2', 'Bibliotecário'),
    ('Integrante 3', 'Atendente'),
    ('Integrante 4', 'Financeiro');

-- Empréstimo em atraso, para gerar multa na demonstração
INSERT INTO Emprestimo (data_prevista, data_emprestimo, id_leitor, id_funcionario) VALUES
    ('2026-11-15', '2026-11-01', 1, 3);
INSERT INTO Item_Emprestimo (id_emprestimo, id_exemplar, data_devolucao) VALUES
    (1, 1, NULL);
UPDATE Exemplar SET disponivel = 'não' WHERE id_exemplar = 1;

INSERT INTO Reserva (data_reserva, status_reserva, id_leitor, id_livro) VALUES
    ('2026-11-20', 'ativa', 2, 1);

INSERT INTO Multa (valor, pago, id_emprestimo) VALUES
    (12.50, 'não', 1);