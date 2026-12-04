-- ==========================================
-- PARTE 2 – CONSULTAS E RESPOSTAS
-- ==========================================

-- 1) Mostre todos os dados de cada tabela (uma consulta para cada)
SELECT * FROM alunos;
SELECT * FROM emprestimos;


-- 2) Usando INNER JOIN, mostre o nome do aluno e o livro que ele pegou.
SELECT alunos.nome, emprestimos.livro
FROM alunos
INNER JOIN emprestimos ON alunos.id = emprestimos.id_aluno;
/* Resposta:
   Quais alunos NÃO apareceram? Os alunos de IDs 11 a 15 (Karla, Lucas, Mariana, Nicolas e Beatriz).
   Por quê? Porque o INNER JOIN traz apenas os registros que possuem correspondência exata em ambas as tabelas. Como eles não têm livros emprestados, foram ocultados. */


-- 3) Usando LEFT JOIN, mostre TODOS os alunos e o livro de cada um.
SELECT alunos.nome, emprestimos.livro
FROM alunos
LEFT JOIN emprestimos ON alunos.id = emprestimos.id_aluno;
/* Resposta:
   O que apareceu na coluna livro para quem não pegou nenhum livro?
   Apareceu NULL (valor nulo/vazio), indicando que o aluno existe na tabela da esquerda (alunos), mas não encontrou correspondência na tabela da direita (emprestimos). */


-- 4) A bibliotecária quer saber quem NUNCA pegou livro. Escreva a consulta.
SELECT alunos.nome
FROM alunos
LEFT JOIN emprestimos ON alunos.id = emprestimos.id_aluno
WHERE emprestimos.id_aluno IS NULL;


-- 5) Tente registrar um empréstimo para o aluno 50:
INSERT INTO emprestimos (livro, id_aluno) VALUES ('Turma da Mônica', 50);
/* Resposta:
   O que aconteceu? O registro foi inserido com sucesso na tabela de empréstimos.
   Por quê? Porque não definimos uma restrição de chave estrangeira (FOREIGN KEY) ligando a tabela emprestimos à tabela alunos. Sem ela, o banco aceita qualquer número de ID de aluno, mesmo que ele não exista. */
