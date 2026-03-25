select * from mysql.user;

-- limpando os usuarios sem uso
drop user maria;
drop user jose;
drop user joaquim;
drop user pedro;
drop user ana;
drop user joao;

-- criando novos usuarios
create user joaoSilva identified by '1234';

-- concede permissões para o usuario a determinado objeto
grant select,insert, alter, create on northwind.customers to 'joaoSilva';

-- consulta as permissões dadas ao usuario;

select * from mysql.tables_priv;