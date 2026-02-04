create table produto (
   id int primary key,
   descricao varchar(100),
   preco decimal(10,2)
);

create table clientes(
   id int primary key,
   nome varchar (50),
   telefone varchar(20),
   endereco varchar (30),
	tipo_cliente varchar(35)
);

create table vendedor(
   id int primary key,
   nome varchar (50),
   cpf varchar(30),
   telefone varchar(20)
	
);

create table vendas(
    id_venda int primary key,
	valor_venda int,
	valor_descontos int,
	data_vendas date,
	id_cliente int,
	id_produtos int,
	id_vendedor int,

foreign key (id_cliente) references clientes(id),
foreign key (id_produtos) references produto (id),
foreign key (id_vendedor) references vendedor (id)
		
);

select*
from


