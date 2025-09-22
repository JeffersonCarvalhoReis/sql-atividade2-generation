CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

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
 validade DATE NOT NULL,
 categoria_id BIGINT,
 FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Analgésicos', 'Medicamentos para alívio de dores e febre'),
('Antibióticos', 'Medicamentos para tratamento de infecções bacterianas'),
('Vitaminas', 'Suplementos vitamínicos e minerais'),
('Higiene', 'Produtos de higiene pessoal e cuidados diários'),
('Cosméticos', 'Produtos de beleza e cuidados com a pele');

INSERT INTO tb_produtos (nome, preco, quantidade, validade, categoria_id) VALUES
('Dipirona 500mg', 4.90, 150, '2026-05-10', 1),    
('Paracetamol 750mg', 15.50, 200, '2026-07-15', 1),
('Amoxicilina 500mg', 35.00, 120, '2025-12-01', 2), 
('Azitromicina 500mg', 42.00, 80, '2026-03-20', 2),
('Vitamina C 1g', 28.90, 300, '2027-01-05', 3),
('Shampoo Anticaspa', 22.50, 100, '2027-08-12', 4),
('Sabonete Líquido Neutro', 14.00, 180, '2027-09-30', 4),
('Creme Hidratante Facial', 65.00, 90, '2026-11-25', 5);


SELECT *  FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%c%";

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "higiene";
 