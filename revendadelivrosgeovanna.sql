create database db_revenda_geovanna;

--tabelas
CREATE TABLE cliente(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    data_cadastro DATE DEFAULT CURRENT_DATE
);

CREATE TABLE livro(
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    autor VARCHAR(60) NOT NULL,
    genero VARCHAR(30),
    preco DECIMAL(10,2) CHECK (preco > 0),
    estoque INT DEFAULT 0 CHECK (estoque >= 0),
    isbn CHAR(13) UNIQUE NOT NULL
);

CREATE TABLE fornecedor(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    cnpj CHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    cidade VARCHAR(50)
);

CREATE TABLE funcionario(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    cargo VARCHAR(30) NOT NULL,
    salario DECIMAL(10,2) CHECK (salario >= 1412),
    data_admissao DATE DEFAULT CURRENT_DATE
);

CREATE TABLE pedido(
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES cliente(id),
    funcionario_id INT NOT NULL REFERENCES funcionario(id),
    data_pedido DATE DEFAULT CURRENT_DATE,
    valor_total DECIMAL(10,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'Pendente'
);

CREATE TABLE pedido_livro(
    pedido_id INT NOT NULL REFERENCES pedido(id),
    livro_id INT NOT NULL REFERENCES livro(id),
    quantidade INT NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (pedido_id, livro_id)
);


--view detalhes de pedido
CREATE VIEW vw_detalhes_pedidos AS
SELECT p.id AS pedido_id, c.nome AS cliente, l.titulo AS livro,
       pl.quantidade, l.preco, (pl.quantidade * l.preco) AS subtotal
FROM pedido p
JOIN cliente c ON p.cliente_id = c.id
JOIN pedido_livro pl ON p.id = pl.pedido_id
JOIN livro l ON pl.livro_id = l.id;

--view relatório de vendas por funcionário
CREATE VIEW vw_vendas_funcionario AS
SELECT f.nome AS funcionario, COUNT(p.id) AS total_pedidos, 
       SUM(p.valor_total) AS total_vendido
FROM funcionario f
LEFT JOIN pedido p ON f.id = p.funcionario_id
GROUP BY f.nome;


--inserts clientes
INSERT INTO cliente (nome, cpf, email, telefone) VALUES
('Ana Martins','11111111111','ana@email.com','11999990001'),
('Bruno Souza','22222222222','bruno@email.com','11999990002'),
('Clara Silva','33333333333','clara@email.com','11999990003'),
('Diego Alves','44444444444','diego@email.com','11999990004'),
('Eduarda Rocha','55555555555','edu@email.com','11999990005'),
('Felipe Costa','66666666666','felipe@email.com','11999990006'),
('Gabriela Lima','77777777777','gabi@email.com','11999990007'),
('Henrique Dias','88888888888','henrique@email.com','11999990008'),
('Isabela Torres','99999999999','isabela@email.com','11999990009'),
('João Pedro','10101010101','joao@email.com','11999990010');

--livros
INSERT INTO livro (titulo, autor, genero, preco, estoque, isbn) VALUES
('Dom Casmurro','Machado de Assis','Romance',40.00,20,'9781234567890'),
('O Cortiço','Aluísio Azevedo','Romance',35.00,15,'9781234567891'),
('Capitães da Areia','Jorge Amado','Romance',45.00,10,'9781234567892'),
('Harry Potter e a Pedra Filosofal','J.K. Rowling','Fantasia',60.00,25,'9781234567893'),
('Senhor dos Anéis: A Sociedade do Anel','J.R.R. Tolkien','Fantasia',80.00,12,'9781234567894'),
('O Hobbit','J.R.R. Tolkien','Fantasia',55.00,18,'9781234567895'),
('1984','George Orwell','Distopia',50.00,30,'9781234567896'),
('A Revolução dos Bichos','George Orwell','Sátira',35.00,22,'9781234567897'),
('A Menina que Roubava Livros','Markus Zusak','Drama',45.00,15,'9781234567898'),
('O Pequeno Príncipe','Antoine de Saint-Exupéry','Infantil',30.00,40,'9781234567899');

--fornecedores
INSERT INTO fornecedor (nome, cnpj, telefone, email, cidade) VALUES
('Editora Globo','11111111000101','11333330001','globo@email.com','São Paulo'),
('Companhia das Letras','22222222000102','11333330002','cl@email.com','São Paulo'),
('Rocco','33333333000103','11333330003','rocco@email.com','Rio de Janeiro'),
('Intrínseca','44444444000104','11333330004','intrinseca@email.com','Rio'),
('Record','55555555000105','11333330005','record@email.com','Belo Horizonte'),
('Saraiva','66666666000106','11333330006','saraiva@email.com','Curitiba'),
('HarperCollins','77777777000107','11333330007','harper@email.com','São Paulo'),
('Leya','88888888000108','11333330008','leya@email.com','Porto Alegre'),
('Nova Fronteira','99999999000109','11333330009','nova@email.com','Recife'),
('Panda Books','10101010000110','11333330010','panda@email.com','Campinas');

--funcionários
INSERT INTO funcionario (nome, cpf, cargo, salario) VALUES
('Mariana Santos','11111111112','Vendedor',2000),
('Pedro Henrique','22222222223','Vendedor',2100),
('Luciana Gomes','33333333334','Caixa',1900),
('Rodrigo Vieira','44444444445','Gerente',3500),
('Tatiane Souza','55555555556','Estoquista',1800),
('João Victor','66666666667','Atendente',1600),
('Larissa Carvalho','77777777778','Vendedor',2200),
('Gustavo Moreira','88888888889','Caixa',2000),
('Paula Nogueira','99999999990','Atendente',1700),
('Renato Lima','10101010112','Vendedor',2100);

--pedidos
INSERT INTO pedido (cliente_id, funcionario_id, valor_total, status) VALUES
(1,1,80,'Pago'),
(2,2,60,'Pago'),
(3,3,35,'Pago'),
(4,4,160,'Pago'),
(5,5,45,'Pendente'),
(6,6,60,'Pago'),
(7,7,80,'Pago'),
(8,8,30,'Pago'),
(9,9,35,'Pendente'),
(10,10,120,'Pago');

--pedido_livro
INSERT INTO pedido_livro (pedido_id, livro_id, quantidade) VALUES
(1,1,2),
(2,4,1),
(3,2,1),
(4,5,2),
(5,9,1),
(6,6,1),
(7,7,2),
(8,10,1),
(9,8,1),
(10,3,2);

--consultas
--aparece título, cliente, quantidade, preço e subtotal 
SELECT * FROM vw_detalhes_pedidos;

--aparece total_pedidos e total_vendido
SELECT * FROM vw_vendas_funcionario;


