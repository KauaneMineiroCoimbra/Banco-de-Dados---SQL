-- revisão funcões de usuario
delimiter //
create or replace function fu_concatNome (strNome varchar(40))
returns varchar(60)
deterministic
begin
declare hello varchar(60);
set hello = concat('ola aluno :', strNome , 'seja bem vindo');
return hello;
end;
//

select fu_concatNome ('Kauane Mineiro Coimbra');
select fu_concatNome(concatName)
from customers;

delimiter//
create or replace function fu_ifQtdEstoque(codProd int)
returns varchar (100)
deterministic
begin
declare qtdEstoqueProd int;
declare strMsg varchar (100);
-- select p/pegar a qtd do estoque do produto 
set unitsInstock into qtdEstoqueProd
     from products
where  productid = codProd;
      if QtdEstoqueProd > 50 then 
set strMsg = concat (' o codigo do produto: ', codProd, 'esta em estoque: ');
      else 
if QtdEstoqueProd < 0 then 
      set strMsg = concat (' o codigo do produto: ', codProd, 'esta com estoque zerado: ');
end if;
end if;
return strMsg;
end;
//

select fu_ifQtdEstoque(1)