CREATE DATABASE ecommerce;

USE ecommerce;

CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Notebook Dell', 'Informática', 3500.00, 10),
('Mouse Gamer', 'Periféricos', 150.00, 30),
('Teclado Mecânico', 'Periféricos', 480.00, 20),
('Smartphone Samsung', 'Celulares', 2800.00, 15),
('Monitor 24 Polegadas', 'Informática', 950.00, 12),
('Cadeira Gamer', 'Móveis', 1200.00, 8),
('Fone de Ouvido Bluetooth', 'Áudio', 320.00, 25),
('HD Externo 1TB', 'Armazenamento', 550.00, 18);

SELECT * FROM produtos;

SELECT * FROM produtos WHERE preco < 500;

SELECT * FROM produtos WHERE preco > 500;

UPDATE produtos SET preco = 299.99, estoque = 40 WHERE id = 2;