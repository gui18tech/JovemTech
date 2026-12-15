CREATE TABLE alunos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(70) NOT NULL,
  email VARCHAR(100) UNIQUE
);

INSERT INTO alunos(nome, email)
VALUES
  ('Guilherme Kauã', 'neroto.satoru@gmail.com'),
  ('Davy Alexsandro', 'DAVYSYZNHO@gmail.com'),
  ('Joao Mikael', 'JOAOZINGOJO@gmail.com'),
  ('Kelisson uriel', 'Tetelkekel@gmail.com'),
  ('Kaiky Araujo', 'chrollo.chyper@gmail.com');

-- // Alunos

CREATE TABLE cursos (
  id  INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(70) NOT NULL,
  carga_horaria INT NOT NULL
);

INSERT INTO cursos (nome, carga_horaria)
VALUES
  ('Programação', 70),
  ('Redes', 120),
  ('Informatica', 90);

-- // Cursos

CREATE TABLE matriculas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  data_matriculada DATE NOT NULL,
  alunos_id INT NOT NULL,
  cursos_id INT NOT NULL,

  CONSTRAINT fk_alunos_id
    FOREIGN KEY (alunos_id) REFERENCES alunos(id),
  CONSTRAINT fk_cursos_id
    FOREIGN KEY (cursos_id) REFERENCES cursos(id)
);

INSERT INTO matriculas (data_matriculada, alunos_id, cursos_id)
VALUES
  ('2026-04-04', 1, 1),
  ('2026-05-02', 2, 2),
  ('2026-05-05', 4, 3),
  ('2026-07-05', 5, 2),
  ('2026-10-08', 3, 2),
  ('2026-11-09', 3, 1);

-- // vendo as tabelas criadas
SHOW TABLES;
SELECT * FROM alunos;
-- SELECT * FROM cursos;
-- SELECT * FROM matriculas;
-- // Visualização completa das tabelas

-- // vendo valores especificos de uma tabela com WHERE
-- SELECT * FROM matriculas WHERE cursos_id = 1


-- // Conectando a tabela "matriculas" com alunos e cursos.
-- SELECT
--   alunos.nome AS nome,
--   cursos.nome AS curso
-- FROM matriculas
-- INNER JOIN alunos ON matriculas.alunos_id = alunos.id
-- INNER JOIN cursos ON matriculas.cursos_id = cursos.id;


-- // COUNT (agrupando)
-- SELECT
--   cursos.id AS id,
--   COUNT(matriculas.id) AS cursos_ja_matriculados
-- FROM cursos
-- LEFT JOIN matriculas ON matriculas.cursos_id = cursos.id
-- GROUP BY cursos.id, cursos.nome;

-- // UPDATE

UPDATE alunos
  SET nome = 'Robson Araujo',
   email = 'RobsonAraujo@gmail.com'
  WHERE id = 1;
SELECT * FROM alunos

-- // OBSERVAÇÃO: Utilizei o OneCompiler para criar este codigo, por isso a longa codagem acima.
-- // (ele nao cria a tabela mais de uma vez, nao como nos tradicionais que pode duplicar a tabela.)