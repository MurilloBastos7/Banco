-- ==========================================
-- PARTE 1 – MONTAR O BANCO E INSERIR DADOS
-- ==========================================

-- Criar a tabela de alunos
CREATE TABLE alunos (
    id INT PRIMARY KEY,
    nome VARCHAR(100)
);

-- Criar a tabela de empréstimos
CREATE TABLE emprestimos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    livro VARCHAR(100),
    id_aluno INT
);

-- Inserir 15 alunos
INSERT INTO alunos (id, nome) VALUES (1, 'Ana Souza');
INSERT INTO alunos (id, nome) VALUES (2, 'Bruno Lima');
INSERT INTO alunos (id, nome) VALUES (3, 'Carla Dias');
INSERT INTO alunos (id, nome) VALUES (4, 'Daniel Alves');
INSERT INTO alunos (id, nome) VALUES (5, 'Elisa Mendes');
INSERT INTO alunos (id, nome) VALUES (6, 'Felipe Rocha');
INSERT INTO alunos (id, nome) VALUES (7, 'Gabriela Santos');
INSERT INTO alunos (id, nome) VALUES (8, 'Henrique Dias');
INSERT INTO alunos (id, nome) VALUES (9, 'Isabela Costa');
INSERT INTO alunos (id, nome) VALUES (10, 'João Pedro');
INSERT INTO alunos (id, nome) VALUES (11, 'Karla Martins');
INSERT INTO alunos (id, nome) VALUES (12, 'Lucas Ribeiro');
INSERT INTO alunos (id, nome) VALUES (13, 'Mariana Silva');
INSERT INTO alunos (id, nome) VALUES (14, 'Nicolas Souza');
INSERT INTO alunos (id, nome) VALUES (15, 'Beatriz Lima');

-- Inserir 10 empréstimos (os alunos 11 a 15 ficarão sem livros)
INSERT INTO emprestimos (livro, id_aluno) VALUES ('O Pequeno Príncipe', 1);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Dom Casmurro', 2);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Harry Potter', 3);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('O Hobbit', 4);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Percy Jackson', 5);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('A Culpa é das Estrelas', 6);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Crepúsculo', 7);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('As Crônicas de Nárnia', 8);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Capitães da Areia', 9);
INSERT INTO emprestimos (livro, id_aluno) VALUES ('O Cortiço', 10);
