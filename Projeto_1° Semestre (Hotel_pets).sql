DROP DATABASE IF EXISTS HotelPet_Senac_2025;
create database HotelPet_Senac_2025;
USE HotelPet_Senac_2025;
\
CREATE TABLE  hospedagem
(
id_hospedagem int not null PRIMARY KEY,
data_checkin datetime,
data_checkout datetime,
status_hospedagem varchar (100),
capacidade int,
quartos int
);

CREATE TABLE mensalidade
(
id_mensalidade int not null PRIMARY KEY,
pagamento int,
periodicidade int
);

CREATE TABLE funcionarios
(
id_funcionarios int not null PRIMARY KEY,
nomes_funcionarios varchar(999),
cpf_funcionarios varchar(999),
cargo varchar (999),
data_admissao datetime,
salario float,
telefone_funcionario varchar(999),
email_funcionario varchar(999)
);

CREATE TABLE estoque
(
id_estoque int not null PRIMARY KEY,
nome_item varchar(999),
quantidade int
);

CREATE TABLE manutenção
(
id_manutenção int not null PRIMARY KEY,
id_hospedagem int not null,
item_manutenção varchar(999),
data_manutenção datetime,
custo float,
status_manutenção varchar(999),
FOREIGN KEY (id_hospedagem) REFERENCES hospedagem(id_hospedagem)
);

CREATE TABLE site
(
id_site int not null PRIMARY KEY,
id_marketing int not null,
suporte_site varchar(999),
FOREIGN KEY (id_marketing) REFERENCES marketing(id_marketing) 
);

CREATE TABLE marketing
(
id_marketing int not null PRIMARY KEY,
consumer_experience varchar(999),
estratégias varchar(999)
);


CREATE TABLE despesas
(
id_despesas int not null PRIMARY KEY,
id_site int not null,
data_despesas datetime,
descrição varchar (999),
forma_de_pagamento float,
FOREIGN KEY(id_site) REFERENCES site(id_site)
);

CREATE TABLE manutenção_despesas
(
id_manutenção_despesas int not null PRIMARY KEY,
id_manutenção int not null,
id_despesas int not null,
FOREIGN KEY (id_manutenção) REFERENCES manutenção(id_manutenção),
FOREIGN KEY (id_despesas) REFERENCES despesas(id_despesas)
);

CREATE TABLE cadastro
(
id_cadastro int not null PRIMARY KEY,
id_site int not null,
data_cadastro datetime,
status_cadastro varchar(999),
origem_cadastro varchar(999),
FOREIGN KEY (id_site) REFERENCES site(id_site)
);

CREATE TABLE tutor
(
id_tutor int not null PRIMARY KEY,
id_cadastro int not null,
nome_completo varchar(999),
endereço varchar(999),
cpf_cnpj varchar(999),
nome_pet varchar(999),
telefone varchar(999),
email varchar(999),
data_nascimento datetime,
FOREIGN KEY(id_cadastro) REFERENCES cadastro(id_cadastro)
);

CREATE TABLE pets
(
id_pets int not null PRIMARY KEY,
id_tutor int not null,
id_hospedagem int not null,
rga int,
nome varchar(999),
sexo varchar(999),
idade int,
raça varchar(999),
porte varchar(999),
vacinas varchar(999),
comorbidades varchar(999),
peso float,
FOREIGN KEY(id_tutor) REFERENCES tutor(id_tutor),
FOREIGN KEY (id_hospedagem) REFERENCES hospedagem(id_hospedagem)
);

CREATE TABLE serviços
(
id_serviços int not null PRIMARY KEY,
id_mensalidade int not null,
transporte varchar(999),
banho_e_tosa varchar(999),
adestramento varchar(999),
pet_truck varchar(999),
enfermaria varchar(999),
recreação varchar(999),
valor_serviço float,
FOREIGN KEY(id_mensalidade) REFERENCES mensalidade(id_mensalidade)
);

CREATE TABLE pets_serviços
(
id_pets_serviços int not null PRIMARY KEY,
id_pets int not null,
id_serviços int not null,
FOREIGN KEY (id_pets) REFERENCES pets(id_pets),
FOREIGN KEY (id_serviços) REFERENCES serviços(id_serviços)
);

CREATE TABLE serviços_funcionários
(
id_serviços_funcionarios int not null PRIMARY KEY,
id_funcionarios int not null,
id_serviços int not null,
FOREIGN KEY (id_funcionarios) REFERENCES funcionarios (id_funcionarios),
FOREIGN KEY (id_serviços) REFERENCES serviços (id_serviços)
);

CREATE TABLE funcionários_despesas
(
id_funcionários_despesas int not null PRIMARY KEY,
id_funcionarios int not null,
id_despesas int not null,
FOREIGN KEY (id_funcionarios) REFERENCES funcionarios (id_funcionarios),
FOREIGN KEY (id_despesas) REFERENCES despesas (id_despesas)
);

CREATE TABLE entradas
(
id_entradas int not null PRIMARY KEY,
id_mensalidade int not null,
data_entrada datetime,
valor_entrada float,
forma_pagamento varchar(999),
status_pagamento varchar(999),
FOREIGN KEY (id_mensalidade) REFERENCES mensalidade (id_mensalidade)
);

CREATE TABLE fornecedores
(
id_fornecedores int not null PRIMARY KEY,
id_estoque int not null,
nome_fornecedor varchar(999),
cnpj varchar(999),
email varchar(999),
telefone varchar(999),
produto_serviços varchar(999),
FOREIGN KEY (id_estoque) REFERENCES estoque (id_estoque)
);

CREATE TABLE despesas_fornecedores
(
id_despesas_fornecedores int not null PRIMARY KEY,
id_despesas int not null,
id_fornecedores int not null,
FOREIGN KEY (id_despesas) REFERENCES despesas(id_despesas),
FOREIGN KEY (id_fornecedores) REFERENCES fornecedores(id_fornecedores)
);

CREATE TABLE produtos
(
id_produtos int not null PRIMARY KEY,
id_estoque int not null,
brinquedos varchar(999),
higiene varchar(999),
alimentação varchar(999),
aréa_lazer varchar(999),
FOREIGN KEY (id_estoque) REFERENCES estoque(id_estoque)
);





