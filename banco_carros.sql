use carros;

create table marcas (
	id int not null auto_increment,
    nome_marca varchar(255) not null,
    primary key (id)
);

create table inventario (
	id int not null auto_increment,
	modelo varchar(255) not null,
    transmissao varchar(255) not null,
    motor varchar(255) not null,
    combustivel varchar(255) not null,
    marcas_id int not null,
    primary key(id),
    foreign key(marcas_id) references marcas(id)
);

create table clientes(
	id int not null auto_increment,
	nome varchar(255) not null,
    sobrenome varchar(255) not null,
    endereco varchar(255) not null,
    primary key(id)
);

insert into clientes (nome, sobrenome, endereco)
values 
	('Kaio', 'Fernandes', 'Rua 1'),
	('Joao', 'Ferreira', 'Rua 2'),
	('Paulo', 'Silva', 'Rua 3'),
	('Andre', 'Costa', 'Rua 4'),
	('Cleber', 'Luz', 'Rua 5');
     

insert into marcas (nome_marca, origem)
values
	('Volks', 'Alemanha'),
    ('Hyundai', 'Franca'),
    ('Honda', 'Alemanha'),
    ('Ferrari', 'Alemanha'),
    ('Pagani', 'Italia');
    

insert into inventario(
	modelo,
    transmissao,
    motor,
    combustivel,
    marcas_id
)
values
	('Jetta', 'Automatico', '2.0', 'Flex', 1),
    ('IX35', 'Automatico', '1.0', 'Flex', 2),
    ('Civic', 'Automatico', '2.0', 'Gasolina', 3),
    ('Puro-sangue', 'Automatico', '4.0', 'Gasolina', 4),
    ('HB20', 'Automatico', '1.0', 'Flex', 5);
