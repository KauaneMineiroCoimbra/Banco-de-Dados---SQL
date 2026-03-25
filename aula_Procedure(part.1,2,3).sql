-- aula 4 basica de procedure
-- part 1. aula 4- procedure

aula básica de stored procedure 

delimiter //
create procedure sp_ListaClientes()
begin
select * from customers;
end;
//

call sp_ListaCliente();


delimiter //
create procedure sp_listaClientes()
begin
select * from customers;
end;
//

call  sp_listaClientes(); 

use northwind; 

delimiter //
create procedure sp_listaProdFiltro (in codProd int)
begin
select productid, productName, Unitprice, unitsInStock
from products
where productid = codProd;
end;

 products//

//

call  sp_listaProdFiltro (1);

delimiter //
create procedure sp_listaProdFiltroStr(in codProd int)
begin
if codProd <> 0 then 
select productid, productName, Unitprice, unitsInStock
from products
where productid = codProd;
 else 
select productid, productName, Unitprice, unitsInStock
from products;
end if; 
end;
//

call sp_listaProdFiltroStr("1,2,10");


-- 2 parte da aula,declaração variavel estoque


delimiter // 
create or replace procedure SP_ListaProdutosEstoque(codProd int )
begin
    declare qtdEstoque int;
    declare msgEstoque varchar(100);
    set qtdEstoque = 0;
    
    select unitsinstock into qtdEstoque
    from products
   where productid = codProd;
 
 if qtdEstoque >= 100 then
 
  set msgEstoque = concat('Estoque alto:  ', qtdEstoque);
 else 
 if qtdEstoque >= 11 and qtdEstoque <= 99 then
 
  set msgEstoque = concat('Estoque OK:  ', qtdEstoque);
 else 
   set msgEstoque = concat('Estoque baixo:  ', qtdEstoque);
end if;
  -- mostra a variavel

 end if;
  select msgEstoque;
end;
//

call SP_ListaProdutosEstoque(40);


-- exemplo com case when 

delimiter // 
create or replace procedure sp_listaProdutosCase(codProd int )
begin
 declare qtdEstoque int;
    declare msgEstoque varchar(100);
    set qtdEstoque = 0;
    
    select unitsinstock into qtdEstoque
    from products
   where productid = codProd;
 
 Case When  qtdEstoque >= 100 then
 
  set msgEstoque = concat('Estoque alto:  ', qtdEstoque);
 When qtdEstoque >= 11 and qtdEstoque <= 99 then
  set msgEstoque = concat('Estoque OK:  ', qtdEstoque);
 else 
   set msgEstoque = concat('Estoque baixo:  ', qtdEstoque);
end case ;
  -- mostra a variavel

  select msgEstoque;
end;

// 

call sp_listaProdutosCase(74);




 aula 4 basica de procedure
-- part 1. aula 4- procedure

delimiter //
create procedure sp_listaClientes()
begin
select * from customers;
end;
//

call  sp_listaClientes(); 

use northwind; 

delimiter //
create procedure sp_listaProdFiltro (in codProd int)
begin
select productid, productName, Unitprice, unitsInStock
from products
where productid = codProd;
end;

 products//

//

call  sp_listaProdFiltro (1);

delimiter //
create procedure sp_listaProdFiltroStr(in codProd int)
begin
if codProd <> 0 then 
select productid, productName, Unitprice, unitsInStock
from products
where productid = codProd;
 else 
select productid, productName, Unitprice, unitsInStock
from products;
end if; 
end;
//

call sp_listaProdFiltroStr("1,2,10");


-- 2 parte da aula,declaração variavel estoque


delimiter // 
create or replace procedure SP_ListaProdutosEstoque(codProd int )
begin
    declare qtdEstoque int;
    declare msgEstoque varchar(100);
    set qtdEstoque = 0;
    
    select unitsinstock into qtdEstoque
    from products
   where productid = codProd;
 
 if qtdEstoque >= 100 then
 
  set msgEstoque = concat('Estoque alto:  ', qtdEstoque);
 else 
 if qtdEstoque >= 11 and qtdEstoque <= 99 then
 
  set msgEstoque = concat('Estoque OK:  ', qtdEstoque);
 else 
   set msgEstoque = concat('Estoque baixo:  ', qtdEstoque);
end if;
  -- mostra a variavel

 end if;
  select msgEstoque;
end;
//

call SP_ListaProdutosEstoque(40);


-- exemplo com case when 

delimiter // 
create or replace procedure sp_listaProdutosCase(codProd int )
begin
 declare qtdEstoque int;
    declare msgEstoque varchar(100);
    set qtdEstoque = 0;
    
    select unitsinstock into qtdEstoque
    from products
   where productid = codProd;
 
 Case When  qtdEstoque >= 100 then
 
  set msgEstoque = concat('Estoque alto:  ', qtdEstoque);
 When qtdEstoque >= 11 and qtdEstoque <= 99 then
  set msgEstoque = concat('Estoque OK:  ', qtdEstoque);
 else 
   set msgEstoque = concat('Estoque baixo:  ', qtdEstoque);
end case ;
  -- mostra a variavel

  select msgEstoque;
end;

// 

call sp_listaProdutosCase(74);