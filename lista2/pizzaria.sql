CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
("Tradicional", "Pizzas salgadas tradicionais"),
("Especial", "Pizzas com ingredientes especiais"),
("Doce", "Pizzas doces"),
("Vegetariana", "Pizzas sem carne"),
("Premium", "Pizzas gourmet");

SELECT * FROM tb_categorias;

CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

SELECT * FROM tb_pizzas;

INSERT INTO tb_pizzas (nome, tamanho, valor, borda_recheada, id_categoria) VALUES
("Mussarela", "Grande", 42.00, false, 1),
("Calabresa", "Média", 38.00, true, 1),
("Marguerita", "Grande", 48.00, true, 2),
("Quatro Queijos", "Grande", 55.00, true, 2),
("Chocolate", "Média", 50.00, false, 3),
("Morango com Chocolate", "Grande", 75.00, true, 3),
("Vegetariana Especial", "Grande", 60.00, false, 4),
("Pepperoni Premium", "Grande", 95.00, true, 5);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;

SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE "%M%";

SELECT
    tb_pizzas.nome,
    tb_pizzas.tamanho,
    tb_pizzas.valor,
    tb_pizzas.borda_recheada,
    tb_categorias.nome_categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.id_categoria = tb_categorias.id_categoria;

SELECT
    tb_pizzas.nome,
    tb_pizzas.tamanho,
    tb_pizzas.valor,
    tb_pizzas.borda_recheada,
    tb_categorias.nome_categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.id_categoria = tb_categorias.id_categoria
WHERE tb_categorias.nome_categoria = "Doce";
