CREATE DATABASE rh_empresa;

USE rh_empresa;

CREATE TABLE colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    data_admissao DATE NOT NULL
);

SELECT * FROM colaboradores;

INSERT INTO colaboradores (nome, cargo, salario, data_admissao) VALUES
('Ana Silva', 'Assistente Administrativo', 1800.00, '2022-03-15'),
('Bruno Costa', 'Desenvolvedor Júnior', 2500.00, '2021-08-10'),
('Carla Mendes', 'Analista de RH', 3200.00, '2020-05-20'),
('Diego Pereira', 'Auxiliar de Serviços', 1500.00, '2023-02-01'),
('Eduarda Rocha', 'Desenvolvedora Plena', 4200.00, '2019-11-25');

SELECT * FROM colaboradores WHERE salario > 2000;

SELECT * FROM colaboradores WHERE salario < 2000;

UPDATE colaboradores SET salario = 2800.00 WHERE id = 1;