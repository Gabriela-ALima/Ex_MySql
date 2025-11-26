CREATE DATABASE escola;

USE escola;

CREATE TABLE estudantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    turma VARCHAR(20) NOT NULL,
    nota DECIMAL(4,2) NOT NULL
);

INSERT INTO estudantes (nome, idade, turma, nota) VALUES
('Ana Oliveira', 15, '1A', 8.5),
('Bruno Santos', 16, '2B', 6.0),
('Carla Ribeiro', 14, '1B', 9.2),
('Diego Pereira', 17, '3A', 7.5),
('Eduarda Costa', 16, '2A', 5.8),
('Felipe Martins', 15, '1C', 6.9),
('Gabriela Lima', 17, '3B', 9.0),
('Henrique Alves', 16, '2C', 7.2);

SELECT * FROM estudantes;

SELECT * FROM estudantes WHERE nota < 7.0;

SELECT * FROM estudantes WHERE nota > 7.0;

UPDATE estudantes SET nota = 7.8 WHERE id = 2;