CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 alcance VARCHAR(255) NOT NULL
);

CREATE TABLE tb_personagens(
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 nivel INT NOT NULL,
 vida INT NOT NULL,
 ataque INT NOT NULL,
 defesa INT NOT NULL,
 classe_id BIGINT,
 FOREIGN KEY (classe_id) REFERENCES tb_classes (id)
);

INSERT INTO tb_classes (nome, alcance) VALUES
('Guerreiro', 'Corpo a Corpo'),
('Arqueiro', 'Longo Alcance'),
('Mago', 'Médio Alcance'),
('Assassino', 'Corpo a Corpo'),
('Clérigo', 'Médio Alcance');

INSERT INTO tb_personagens (nome, nivel, vida, ataque, defesa, classe_id) VALUES
('Thorin',   10, 1200, 1500, 2000, 1),  
('Legolas',  12, 1000, 1800, 1300, 2),   
('Candalf',  20, 950, 2100, 1000, 3),    
('Altair',   15, 1100, 2000, 1200, 4),  
('Clerond',  18, 1150, 1200, 1900, 5),   
('Boromir',  14, 1300, 1600, 1850, 1),  
('Robin',    11, 980, 1750, 1250, 2),    
('Merlin',   19, 1050, 2050, 1100, 3); 


SELECT *  FROM tb_personagens WHERE ataque > 2000;

SELECT * FROM tb_personagens WHERE defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%c%";

SELECT tb_personagens.nome, tb_personagens.vida, tb_personagens.ataque, tb_personagens.defesa, tb_personagens.nivel, tb_classes.nome AS classe, tb_classes.alcance 
FROM tb_personagens INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id;

SELECT * FROM tb_personagens INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome = "arqueiro";
 