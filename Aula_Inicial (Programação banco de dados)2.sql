select * from mysql.user;

select * from mysql.tables_priv
where user = 'joaoSilva';

-- aula 02/03/2026

create user joaoSilva identified by'1234';
create user mariaSilva identified by'5678';
create user luisSilva identified by '9012';

-- Atribuindo as permissões 
grant select,  create on northwind.customers to joaoSilva;
grant select,  create on northwind.orders to joaoSilva;
grant insert, update, delete, select on northwind.customers to mariaSilva;
grant insert, update, delete, select on northwind.products to mariaSilva;
grant all privileges on northwind.customers to luisSilva;
grant all privileges on northwind.categories to luisSilva;

-- remoção de permissão

revoke all privileges on northwind.customers from luisSilva;
revoke all privileges on northwind.products from luisSilva;

-- alteração de senha 
alter user joaoSilva identified by '4321';

-- criando a role (grupo de usuario)
create role alunos;



-- antes de dar perimissões a partir da role, removeremos a permissão dado diretamente ao usuario

revoke select,  create on northwind.customers from joaoSilva;
revoke select,  create on northwind.orders from joaoSilva;
revoke insert, update, delete, select on  northwind.customers from mariaSilva;
revoke insert, update, delete, select on northwind.products from mariaSilva;
revoke all privileges on northwind.customers from luisSilva;
revoke all privileges on northwind.categories from luisSilva;

select * from mysql.tables_priv
where user like 'joaoSilva';

-- conceder permissões role alunos 
grant insert, update on northwind.customers to alunos;

select * from mysql.user;

-- concedendo a permissão das roles (grupo de usuarios) para os usuarios 
grant alunos to joaoSilva;
grant alunos to mariaSilva;
grant alunos to luisSilva;

select * from mysql.tables_priv;
select * from mysql.user;

show grants for joaoSilva;
show grants for mariaSilva;
show grants for luisSilva;
show grants for alunos;

-- aplicar as permissão em tempo real (independentemente do usuario ao deslogar do sistema)
flush privileges;

-- retirando o usuario (joaoSilva) do grupo Alunos 
revoke alunos from joaoSilva;

-- listando todos os usuarios de uma role 
select * 
from mysql.roles_mapping 
where role = 'alunos';