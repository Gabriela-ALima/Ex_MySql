CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
("Medicamentos", "Remédios em geral"),
("Higiene", "Produtos de higiene pessoal"),
("Cosméticos", "Produtos de beleza"),
("Vitaminas", "Suplementos e vitaminas"),
("Infantil", "Produtos para bebês e crianças");

SELECT * FROM tb_categorias;

CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    marca VARCHAR(255) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
    estoque INT NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_produtos (nome, marca, valor, estoque, id_categoria) VALUES
("Paracetamol", "Medley", 12.50, 100, 1),
("Dipirona", "EMS", 8.00, 200, 1),
("Shampoo Clear", "Clear", 28.00, 50, 2),
("Creme Dental Colgate", "Colgate", 7.50, 80, 2),
("Vitamina C", "Lavitan", 45.00, 60, 4),
("Protetor Solar", "Nivea", 62.00, 40, 3),
("Colônia Infantil", "Johnson", 55.00, 35, 5),
("Base Facial", "Maybelline", 95.00, 20, 3);

SELECT * FROM tb_produtos;

SELECT * FROM tb_produtos
WHERE valor > 50.00;

SELECT * FROM tb_produtos
WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos
WHERE nome LIKE "%C%";

SELECT *
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.id_categoria = tb_categorias.id_categoria;

SELECT *
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.id_categoria = tb_categorias.id_categoria
WHERE tb_categorias.nome_categoria = "Cosméticos";
