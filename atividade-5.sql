CREATE DATABASE db_construindo_vidas;

USE db_construindo_vidas;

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
 data_fabricacao DATE NOT NULL,
 fornecedor VARCHAR(255) NOT NULL,
 categoria_id BIGINT,
 FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Cimento', 'Cimento para construção civil'),
('Ferramentas', 'Ferramentas manuais e elétricas'),
('Tijolos e Blocos', 'Materiais de alvenaria'),
('Tintas', 'Tintas e acessórios para pintura'),
('Madeira', 'Tábuas, vigas e madeira tratada');

INSERT INTO tb_produtos (nome, preco, quantidade, data_fabricacao, fornecedor, categoria_id) VALUES
('Cimento CP-II 50kg', 38.50, 200, '2025-06-15', 'Cimento Forte', 1),
('Martelo 500g', 25.00, 150, '2024-12-01', 'Ferramentas Brasil', 2), 
('Serra Elétrica', 350.00, 50, '2025-01-10', 'Ferramentas Brasil', 2),
('Tijolo 8x18x38', 1.20, 1000, '2025-07-01', 'Tijolos São José', 3), 
('Bloco de Concreto 39x19x14', 3.50, 800, '2025-07-05', 'Construblock', 3),
('Tinta Látex Branca 18L', 220.00, 60, '2025-03-20', 'Tintas Brasil', 4),
('Viga de Eucalipto 5m', 180.00, 40, '2024-11-15', 'Madeiras SP', 5), 
('Tábuas de Pinus 2m', 35.00, 100, '2025-02-10', 'Madeiras SP', 5); 



SELECT *  FROM tb_produtos WHERE preco > 100.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%c%";

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "madeira";
 