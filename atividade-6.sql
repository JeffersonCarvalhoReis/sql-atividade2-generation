CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias(
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_cursos (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nome VARCHAR(255) NOT NULL,
 preco DECIMAL(6,2) NOT NULL,
 duracao_horas INT NOT NULL,
 instrutor VARCHAR(255) NOT NULL, 
 categoria_id BIGINT,
 FOREIGN KEY (categoria_id) REFERENCES tb_categorias (id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Primeiros Socorros', 'Cursos sobre atendimento de emergências e primeiros socorros'),
('Saúde Preventiva', 'Cursos sobre prevenção de doenças e promoção da saúde'),
('Suplementação', 'Cursos sobre vitaminas, minerais e suplementação alimentar'),
('Beleza e Estética', 'Cursos relacionados a cuidados com a pele, cabelo e estética'),
('Medicamentos e Farmacologia', 'Cursos sobre uso correto de medicamentos e farmacologia');

INSERT INTO tb_cursos (nome, preco, duracao_horas, instrutor, categoria_id) VALUES
('Noções Básicas de Primeiros Socorros J', 120.00, 8, 'Dr. Ana Silva', 1),
('Suporte Básico de Vida (BLS)', 200.00, 12, 'Dr. Carlos Souza', 1),
('Prevenção de Diabetes', 550.00, 6, 'Dra. Beatriz Lima', 2),
('Alimentação Saudável', 400.00, 4, 'Nutricionista Camila Rocha', 2),
('Introdução à Suplementação', 580.00, 6, 'Prof. Ricardo Alves', 3),
('Vitaminas e Minerais Essenciais', 460.00, 5, 'Prof. Fernanda Costa', 3),
('Cuidados com a Pele', 640.00, 4, 'Esteticista Carla Mendes', 4),
('Farmacologia para Profissionais', 1020.00, 10, 'Dr. Felipe Oliveira', 5);
 

SELECT *  FROM tb_cursos WHERE preco > 500.00;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome LIKE "%j%";

SELECT * FROM tb_cursos INNER JOIN tb_categorias
ON tb_cursos.categoria_id = tb_categorias.id;

SELECT * FROM tb_cursos INNER JOIN tb_categorias
ON tb_cursos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "Primeiros Socorros";
 