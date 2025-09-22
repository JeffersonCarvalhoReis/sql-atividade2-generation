CREATE DATABASE db_cidade_dos_vegetais;

USE db_cidade_dos_vegetais;

CREATE TABLE tb_categorias(
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 preco DECIMAL(6,2) NOT NULL,
 quantidade INT NOT NULL,
 data_colheita DATE NOT NULL,
 categoria_id BIGINT,
 FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Frutas', 'Produtos naturais doces ou cítricos'),
('Verduras', 'Folhas e vegetais verdes para consumo'),
('Legumes', 'Raízes e partes comestíveis de plantas'),
('Temperos', 'Ervas e condimentos frescos'),
('Orgânicos', 'Produtos cultivados sem agrotóxicos');

INSERT INTO tb_produtos (nome, preco, quantidade, data_colheita, categoria_id) VALUES
('Maçã', 120.50, 50, '2025-09-15', 1), 
('Banana', 80.90, 80, '2025-09-18', 1), 
('Alface', 50.50, 40, '2025-09-20', 2), 
('Couve', 60.00, 35, '2025-09-19', 2),    
('Cenoura', 70.50, 60, '2025-09-17', 3),   
('Beterraba', 90.00, 30, '2025-09-16', 3), 
('Salsinha', 40.50, 25, '2025-09-21', 4),  
('Tomate Orgânico', 155.00, 20, '2025-09-18', 5);


SELECT *  FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%c%";

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "frutas";
 