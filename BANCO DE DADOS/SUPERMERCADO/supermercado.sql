Create Database Supermercado;
 
Use Supermercado;
 
Create table cliente
(
id_cliente int primary key,
nome varchar(60) not null,
cpf varchar(11) not null,
tel varchar(11) not null,
cidade varchar(60)not null
);
 
create table produto
(
id_produto int primary key auto_increment,
nome varchar(60) not null,
fabricante varchar(50) not null,
preco_venda decimal(10,2) not null
);
 
create table venda
( 
id_venda int primary key auto_increment,
id_cliente int not null,
vl_total decimal(10,2) not null,
foreign key(id_cliente) references cliente(id_cliente)
);
 
create table item_venda
(
id_item int primary key auto_increment,
id_venda int not null,
id_produto int not null,
quantidade int not null,
total decimal(10,2) not null,
foreign key(id_venda) references venda(id_venda),
foreign key(id_produto) references produto(id_produto)
);
 
 
insert into cliente values
(1, "Anderson Nogueira", "12345678901", "11952634178", "Franco da Rocha"),
(2, "Milena Telles", "23456789012", "11987652314", "Caieiras"),
(3, "Marcos Toledo", "34567890123", "11996302581", "Francisco Morato"),
(4, "Cecilia Magalhães", "45678901234", "11952416387", "Francisco Morato"),
(5, "Sandra Albuquerque", "56789012345", "11920212223", "Franco da Rocha")
;
 
insert into produto(nome, fabricante, preco_venda) values
("Achocolatoda em pó Toddy 370g", "PepsiCo", 9.99),
("Achocolatoda em pó Toddy 750g", "PepsiCo", 14.99),
("Café Três Corações 500g", "3corações", 22.99 ),
("Café Pilão 500g", "JDE Peet's", 22.94),
("Café Melitta 500g", "Melitta Bentz", 24.90 ),
("Café soluvel Nescafé 500g", "Nestlé", 94.00),
("Café Caboclo 500g", "JDE Peet's", 26.32),
("Arroz Camil", "Camil Alimentos", 29.90),
("Arroz Prato Fino", "Pirahy Alimentos", 19.98),
("Arroz Tio João", "Josapar", 47.95),
("Arroz Tio Urbano", "Urbano Agroindustrial", 33.99),
("Arroz Biju", "Monte Carlo Alimentos", 33.49),
("Açucar União 1kg", "Camil Alimentos", 11.99),
("Açucar Caravelas 1kg", "Companhia Agricola Colombo", 4.99),
("Açucar Guarani 1kg", "Grupo Tereos", 4.79),
("Açucar da Barra 1kg", "Camil Alimentos", 5.05),
("Açucar Alto Alegre 1kg", "Usina Alto Alegre", 4.71),
("Achocolatado Nescau 370g", "Nestlé", 9.98),
("Sardinha em lata Gomes da Costa 84g", "Grupo Calvo", 4.79),
("Sardinha em lata Coqueiro 75g", "Camil Alimentos", 8.85)
;
 
insert into venda(id_cliente, vl_total) values
( 1, 153.62),
( 3, 58.39),
( 4, 22.94),
( 2, 159.98),
( 5,184.77),
( 5, 14.37),
( 1, 26.32),
( 2, 9.99),
( 4, 65.92),
( 3, 132.72),
( 5, 73.86),
( 5, 27.98),
( 4, 103.12),
( 1, 68.90),
( 2, 55.68)
;
 
insert into item_venda(id_venda, id_produto, quantidade, total) values
( 1, 2, 3, 44.97),
( 1, 5, 2, 49.80),
( 1, 11, 1, 33.90),
( 1, 14, 5, 24.95),
( 2, 5, 1, 24.90),
( 2, 12, 1, 33.49),
( 3, 4, 1, 22.94),
( 4, 13, 3, 35.97),
( 4, 18, 2,19.96),
( 4, 20, 5, 44.25),
( 4, 8, 2, 59.80),
( 5, 8, 2, 59.80),
( 5, 13, 8, 95.92),
( 5, 20, 10, 88.85),
( 6, 19, 3, 14.37),
( 7, 7, 1, 26.32),
( 8, 1, 1, 9.99),
( 9, 2, 1, 14.99),
( 9, 4, 2, 45.88),
( 9, 16, 1, 5.05),
( 10, 18, 1, 9.98),
( 10, 6, 1, 94.00),
( 10, 15, 4, 19.16),
( 10, 19, 2, 9.58),
( 11, 13, 2, 23.98),
( 11, 1, 2, 19.98),
( 11, 8, 1, 29.90),
( 12, 3, 1, 22.99),
( 12, 14, 1, 4.99),
( 13, 4, 2, 45.88),
( 13, 9, 1, 19.98),
( 13, 15, 2, 9.58),
( 13, 18, 1, 9.98),
( 13, 20, 2, 17.70),
( 14, 16, 2, 10.10),
( 14, 5, 1, 24.90),
( 14, 11, 1, 33.99),
( 15, 7, 1, 26.32),
( 15, 2, 1, 14.99),
( 15, 19, 3, 14.37)
;

select * from cliente;
select * from venda;
select * from produto;
select * from item_venda;

/* 1- Quais clientes não moram em Francisco Morato?*/
select nome,cidade from cliente
where cidade <> "Francisco Morato";
/* 2 - Quais clientes compraram Nescau?*/

/* 3 - Quais são os produtos que custam menos que 10 reais? */
select nome,preco_venda from produto
where preco_venda < 10.00;
/* 4 - Qual o nome e telefone das pessoas que gastaram mais 

que 100 reais? */
select nome, tel
from cliente
inner join venda
on cliente.id_cliente = venda.id_cliente
where vl_total > 100;
/* 5 - Quais produtos compunham a venda de  R$ 184,77 e 

quem fez essa compra? */
select cliente.nome, produto.nome
from cliente
inner join venda
on cliente.id_cliente = venda.id_cliente
inner join item_venda
on venda.id_venda = item_venda.id_venda
inner join produto
on item_venda.id_produto = produto.id_produto
where vl_total = 184.77;

/* 6 - "Desenhe" o ticket(notinha) de cada venda listando o 

nome do cliente, nº da venda, nome do produto, quantidade, 

preço unitário, total por produto e total da venda ordenando 

o resultado pelo nº da venda*/

select * from
 
/* 7 - Quem comprou quais produtos da Nestle? */
 
/* 8 - "Imprima" a notinha das compras que custaram mais 

de 100,00 reais */
 
/* 9 - "Imprima" a notinha das compras que custaram menos de 

20,00 reais */
 
/* 10 - Qual o nome e telefone das pessoas de Francisco Morato 

que gastaram entre 20 e 80 reais no supermercado? */
 
/* Extra plus - "Imprima" a notinha das compras que tem 

só um produto*/
 