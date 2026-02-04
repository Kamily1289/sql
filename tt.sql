create table produto (
	id serial primary key,
	descricao varchar(20),
	preco int
);

create table cliente(
	id serial primary key,
	nome varchar(20),
	tipo varchar(20),
	telefone varchar(30),
	endereco varchar(30)
);

create table vendedor(
	id serial primary key,
	nome varchar(20),
	telefone varchar(30),
	cpf varchar(30)
);

create table venda(
	id serial primary key,
	valor int,
	desconto int,
	data_venda date,
	id_vendedor int,
	id_cliente int,
	id_produto int,
	foreign key (id_vendedor) references vendedor(id),
	foreign key (id_cliente) references cliente(id),
	foreign key (id_produto) references produto(id)
);

insert into cliente (nome, tipo, telefone, endereco) values
('João Pereira',   'Pessoa Física', '11988880001', 'Rua A, 100'),
('Maria Oliveira', 'Pessoa Física', '11988880002', 'Rua B, 200'),
('Empresa XPTO',   'Pessoa Jurídica','1133334444', 'Av. Central, 500'),
('Lucas Santos',   'Pessoa Física', '11988880003', 'Rua C, 300'),
('Loja ABC',       'Pessoa Jurídica','1144445555', 'Av. Norte, 800');

insert into produto (descricao, preco) values
('Notebook', 3500),
('Mouse', 80),
('Teclado', 150),
('Monitor', 1200),
('Impressora', 900);

insert into vendedor (nome, telefone, cpf) values
('Carlos Silva', '11999990001', '111.111.111-11'),
('Ana Souza',   '11999990002', '222.222.222-22'),
('Pedro Lima',  '11999990003', '333.333.333-33');

insert into venda (valor, desconto, data_venda, id_vendedor, id_cliente, id_produto) values
(3500, 200, '2025-01-10', 1, 1, 1),  -- Notebook vendido pelo vendedor 1 ao cliente 1
(150,  0,   '2025-01-12', 2, 2, 3),  -- Teclado vendido pelo vendedor 2 ao cliente 2
(1200, 100, '2025-01-15', 3, 3, 4);  -- Monitor vendido pelo vendedor 3 ao cliente 3

-- QUESTAO 1 --
select * from produto where preco > 552;

-- QUESTAO 2 --
select distinct tipo from cliente;

-- QUESTAO 3 --
select * from produto where preco > 50 and preco < 80;

-- QUESTAO 4 --
select v.valor from venda v join cliente c on v.id_cliente = c.id where c.nome = 'Carlos Silva';

-- QUESTAO 5 --
select avg(preco) as media_preco from produto;

-- QUESTAO 6 --
select v.desconto from venda v join vendedor vd on v.id_vendedor = vd.id where v.id_produto = 1 and vd.cpf = '12345678901';

-- QUESTAO 7 --
select max(desconto) as maior_desconto from venda where id_cliente = 1;

-- QUESTAO 8 --
select * from cliente where nome like '%José%';

--QUESTAO 9 --
select v.valor, v.data_venda, c.nome as cliente, vd.nome as vendedor from venda v
join cliente c on v.id_cliente = c.id
join vendedor vd on v.id_vendedor = vd.id;
