CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_pizzas (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 preco DECIMAL(6,2) NOT NULL,
 tamanho VARCHAR(255) NOT NULL,
 categoria_id BIGINT,
 FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Pizzas clássicas e populares'),
('Especial', 'Sabores diferenciados e elaborados'),
('Doce', 'Pizzas doces para sobremesa'),
('Vegetariana', 'Sem carnes, com vegetais frescos'),
('Premium', 'Ingredientes nobres e gourmet');

INSERT INTO tb_pizzas (nome, preco, tamanho, categoria_id) VALUES
('Calabresa', 45.90, 'Grande', 1),
('Mussarela', 42.50, 'Média', 1),
('Frango com Catupiry', 55.00, 'Grande', 2),
('Quatro Queijos', 52.00, 'Média', 2),
('Chocolate com Morango', 60.00, 'Grande', 3),
('Brócolis com Catupiry', 50.00, 'Média', 4),
('Portuguesa', 48.00, 'Grande', 1), 
('Camarão Gourmet', 115.00, 'Grande', 5);


SELECT *  FROM tb_pizzas WHERE preco > 45.00;

SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE "%m%";

SELECT * FROM tb_pizzas INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizzas INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "doce";
 