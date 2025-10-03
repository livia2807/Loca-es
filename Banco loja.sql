create database loja;
use loja;
create table vendedor(
id_vendedor int primary key auto_increment,
nome varchar(100) not null,
salarioFixo double not null,
faixaComissao char(1)
);

create table cliente(
id_cliente int primary key auto_increment,
nome varchar(100) not null,
logradouro varchar(6) not null,
numero varchar(6)not null,
complemento varchar(45) not null,
bairro varchar(50) not null,
cep varchar(15) not null,
cidade varchar(60) not null,
uf varchar(2)
);

create table produto(
id_produto int primary key auto_increment,
descricao varchar(100) not null,
unidade int(11) not null,
valorUnitario double
);

create table pedido(
id_pedido int primary key auto_increment,
id_cliente int not null,
id_vendedor int not null,
constraint pedido_cliente foreign key(id_cliente)
references cliente(id_cliente),
constraint pedido_vendedor foreign key(id_vendedor)
references vendedor(id_vendedor),
prazoEntrega int
);

create table itemPedido(
id_pedido int not null,
id_produto int not null,
constraint itemPedido_pedido foreign key(id_pedido)
references pedido(id_pedido),
constraint itemPedido_produto foreign key(id_produto)
references produto(id_produto),
quantidade int
);
