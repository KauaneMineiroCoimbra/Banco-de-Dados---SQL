-- aula de triggers. introdução

-- exemplo de triggers usada p/auditoria


create table tbl_audit 
(
codAudit int auto_increment primary key,
login varchar(15) not null,
maquina varchar(20) not null,
codProd int not null, 
preçoNovo dec(18,2) not null, 
preçoVelho dec(18,2) not null,
evento varchar(15) not null,
dataEvento timestamp not null
);



delimiter //
create or replace trigger TR_UpdateProductus
after update on northwind.products
for each row 
begin 
insert into tbl_audit (login , maquina, codProd, preçoNovo, preçoVelho, evento, dataEvento)
values (CURRENT_USER(), @@HOSTNAME, new.productId, new.unitprice, old.unitprice, 'Update', NOW());
end;
//

UPDATE products 
SET UnitPrice = 25.000
WHERE  PRODUCTID = 1; 

SELECT * FROM products

SELECT * FROM northwind.tbl_audit;