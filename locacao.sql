create database locacao;
use locacao;

create table cliente (
codigoCliente_id integer primary key auto_increment,
nome varchar(45),
endereco varchar(45),
bairro varchar(45),
cidade varchar(45),
UF varchar(45),
telefone varchar(45)
);

create table titulo(
codigoTitulo_id integer primary key auto_increment,
nome varchar(45),
tipo varchar(45),
locado integer
);

create table locacoes(
id_locacoes integer primary key auto_increment,
codigoCliente_id integer,
codigoTitulo_id integer,
data_saida date,
data_retorno date,
foreign key (codigoCliente_id) references cliente (codigoCliente_id),
foreign key (codigoTitulo_id) references titulo (codigoTitulo_id)
);
 insert into cliente (nome, endereco, bairro, cidade, UF,telefone)
 value ('José', 'Rua Caracol', 'Nunes', 'São Paulo', 'SP', 991920374);
 
 insert into cliente (nome, endereco, bairro, cidade, UF,telefone)
 value ('Anna Paula', 'Rua Maestro P.', 'Maciel', 'Itapetininga', 'SP', 9919204754);
 
 insert into cliente (nome, endereco, bairro, cidade, UF,telefone)
 value ('Anne', 'Rua Nuestra', 'Amparo', 'Conchas', 'Mg', 9912930485);
 
 insert into cliente (nome, endereco, bairro, cidade, UF,telefone)
 value ('Bruna', 'Rua Nova', 'Piedade', 'Itapetininga', 'SP', 99120293885);
 
 insert into cliente (nome, endereco, bairro, cidade, UF,telefone)
 value ('Bernardo', 'Rua Brotos', 'Bancários', 'Itapetininga', 'SP', 99928374085);
 
 insert into titulo (nome, tipo, locado)
 value ('Codigo da Vinci', 'Suspense', 1);
 
 insert into titulo (nome, tipo, locado)
 value ('Alice no país das maravilhas', 'Fantasia', 1);
 
 insert into titulo (nome, tipo, locado)
 value ('Forrest gump', 'drama', 1);
 
 insert into titulo (nome, tipo, locado)
 value ('Enrolados', 'Animação', 1);
 
 insert into titulo (nome, tipo, locado)
 value ('Tinker bell', 'Animação', 1);
 
 select * from cliente;
 select * from titulo;
 
delete from titulo
where codigoTitulo_id = 4;

delete from titulo
where codigoTitulo_id = 5;

delete from titulo
where codigoTitulo_id = 7;

delete from cliente
where codigoCliente_id = 4;

delete from cliente
where codigoCliente_id = 5;

delete from cliente
where codigoCliente_id = 3; 

update cliente
set cidade = 'Sorocaba'
where codigoCliente_id = 2;
 
update cliente
set cidade = 'Alambari'
where codigoCliente_id = 1;

update titulo
set nome = 'Rei leão'
where codigoTitulo_id = 8;

update titulo
set nome = 'O grito'
where codigoTitulo_id = 1;
 
select * from locacoes;
select * from titulo;
select * from cliente;


