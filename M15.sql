CREATE DATABASE EscolaM15;
USE EscolaM15;

CREATE TABLE Alunos (
    id_aluno INT PRIMARY KEY,
    nome VARCHAR(50),
    curso VARCHAR(20),
    idade INT
);

INSERT INTO Alunos VALUES
(1,'Ana','PSI',17),
(2,'Bruno','GPSI',18),
(3,'Carla','PSI',16);

CREATE TABLE Disciplinas (
    id_disc INT PRIMARY KEY,
    disciplina VARCHAR(50),
    horas INT
);

INSERT INTO Disciplinas VALUES
(1,'Programação',150),
(2,'Bases de Dados',100);

CREATE TABLE Professores (
    id_professor INT PRIMARY KEY,
    nome VARCHAR(50),
    especialidade VARCHAR(50)
);

CREATE TABLE Salas (
    id_sala INT PRIMARY KEY,
    capacidade INT
);


CREATE TABLE Livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(100),
    autor VARCHAR(100)
);

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(50),
    telefone VARCHAR(20)
);

CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY,
    nome VARCHAR(50),
    preco DECIMAL(10,2)
);

CREATE TABLE Encomendas (
    id_encomenda INT PRIMARY KEY,
    data DATE,
    valor DECIMAL(10,2)
);

CREATE TABLE Funcionarios (
    id INT PRIMARY KEY,
    nome VARCHAR(50),
    salario DECIMAL(10,2),
    departamento VARCHAR(50)
);


ALTER TABLE Alunos
ADD email VARCHAR(100);

ALTER TABLE Alunos
ADD telefone VARCHAR(20);

ALTER TABLE Alunos
ADD morada VARCHAR(100);

ALTER TABLE Alunos
ADD data_nascimento DATE;

ALTER TABLE Alunos
ADD genero VARCHAR(20);

ALTER TABLE Alunos
ADD codigo_postal VARCHAR(10);

ALTER TABLE Alunos
DROP COLUMN morada;

ALTER TABLE Alunos
DROP COLUMN telefone;


CREATE INDEX idx_nome
ON Alunos(nome);

CREATE INDEX idx_curso
ON Alunos(curso);

CREATE INDEX idx_idade
ON Alunos(idade);

CREATE INDEX idx_email
ON Alunos(email);

CREATE INDEX idx_disciplina
ON Disciplinas(disciplina);

CREATE INDEX idx_especialidade
ON Professores(especialidade);

CREATE INDEX idx_capacidade
ON Salas(capacidade);


INSERT INTO Alunos
VALUES (4,'Daniel','GPSI',17);

INSERT INTO Alunos
VALUES (5,'Eva','PSI',18);

INSERT INTO Disciplinas
VALUES (3,'Redes',120);

INSERT INTO Alunos
VALUES (6,'Filipe','PSI',17);

INSERT INTO Alunos
VALUES (7,'Gabriela','GPSI',18);

INSERT INTO Alunos
VALUES (8,'Hugo','PSI',16);

INSERT INTO Disciplinas
VALUES (4,'Sistemas Operativos',100);

INSERT INTO Disciplinas
VALUES (5,'Matemática',90);


UPDATE Alunos
SET idade = 18
WHERE id_aluno = 1;

UPDATE Alunos
SET curso = 'Informática'
WHERE id_aluno = 2;

UPDATE Disciplinas
SET horas = 120
WHERE id_disc = 2;

UPDATE Alunos
SET idade = 17
WHERE nome = 'Carla';

UPDATE Alunos
SET curso = 'GPSI'
WHERE nome = 'Ana';

UPDATE Disciplinas
SET horas = 180
WHERE disciplina = 'Programação';

UPDATE Disciplinas
SET horas = 90;

UPDATE Disciplinas
SET horas = horas + 10;


DELETE FROM Alunos
WHERE id_aluno = 3;

DELETE FROM Disciplinas
WHERE id_disc = 2;

DELETE FROM Alunos
WHERE idade < 17;

DELETE FROM Alunos
WHERE nome = 'Bruno';

DELETE FROM Alunos
WHERE curso = 'PSI';

DELETE FROM Disciplinas
WHERE horas < 100;

DELETE FROM Salas;

-- TRANSAÇÕES

BEGIN;

INSERT INTO Alunos
VALUES (9,'Inês','PSI',17);

COMMIT;

BEGIN;

DELETE FROM Disciplinas
WHERE id_disc = 1;

ROLLBACK;

BEGIN;

UPDATE Alunos
SET idade = 20
WHERE id_aluno = 1;

ROLLBACK;

BEGIN;

INSERT INTO Alunos VALUES (10,'João','GPSI',17);
INSERT INTO Alunos VALUES (11,'Marta','PSI',18);

COMMIT;

-- PERMISSÕES

GRANT SELECT
ON Alunos
TO 'utilizador_aluno';

GRANT SELECT, INSERT, UPDATE
ON Alunos
TO 'secretaria';

REVOKE UPDATE
ON Alunos
FROM 'secretaria';

REVOKE ALL PRIVILEGES
ON Alunos
FROM 'secretaria';