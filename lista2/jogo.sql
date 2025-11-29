CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes (
    id_classe INT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

SELECT * FROM tb_classes;

INSERT INTO tb_classes (nome_classe, descricao) VALUES
("Guerreiro", "Especialista em combate corpo a corpo"),
("Arqueiro", "Especialista em ataques à distância"),
("Mago", "Utiliza magias poderosas"),
("Assassino", "Ataques rápidos e furtivos"),
("Paladino", "Defesa e força equilibradas");

CREATE TABLE tb_personagens (
    id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    nivel INT NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    id_classe INT,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);

SELECT * FROM tb_personagens;

INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, id_classe) VALUES
("Carlos", 25, 2500, 1500, 1),
("Ariana", 18, 1800, 1200, 2),
("Cecilia", 30, 3200, 900, 3),
("Bruno", 22, 2100, 1700, 5),
("Camila", 15, 1400, 1000, 2),
("Diego", 27, 2800, 2000, 1),
("Clara", 19, 1900, 1100, 4),
("Victor", 35, 3500, 2500, 3);

SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%C%";

SELECT 
    tb_personagens.nome,
    tb_personagens.nivel,
    tb_personagens.poder_ataque,
    tb_personagens.poder_defesa,
    tb_classes.nome_classe
FROM tb_personagens
INNER JOIN tb_classes
ON tb_personagens.id_classe = tb_classes.id_classe;

SELECT 
    tb_personagens.nome,
    tb_personagens.nivel,
    tb_personagens.poder_ataque,
    tb_personagens.poder_defesa,
    tb_classes.nome_classe
FROM tb_personagens
INNER JOIN tb_classes
ON tb_personagens.id_classe = tb_classes.id_classe
WHERE tb_classes.nome_classe = "Arqueiro";
