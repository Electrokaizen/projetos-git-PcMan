create database PcMan;

use PcMan;

create table Pessoa (
	IDPessoa int identity(1,1) primary key,
	PessoaNome varchar(60) not null
);

create table PessoaFisica (
	ID_PF int primary key,
	PF_CPF varchar(11) not null unique,
	constraint FK_PessoaFisica_Pessoa foreign key (ID_PF) references Pessoa(IDPessoa) on delete cascade
);

create table PessoaJuridica (
	ID_PJ int primary key,
	PJ_CNPJ varchar(14) not null unique,
	constraint FK_Pessoajuridica_Pessoa foreign key (ID_PJ) references Pessoa(IDPessoa) on delete cascade
);

/* Populando as tabelas */

/* Ativa a inserção manual em um campo autoincremental da tabela Pessoa */
set identity_insert Pessoa on;

/* Tabela Pessoa */

insert into Pessoa (IDPessoa, PessoaNome) values (1, 'OSCAR');
insert into Pessoa (IDPessoa, PessoaNome) values (2, 'DIEGO');
insert into Pessoa (IDPessoa, PessoaNome) values (3, 'EVIE');
insert into Pessoa (IDPessoa, PessoaNome) values (4, 'ANGELICA');
insert into Pessoa (IDPessoa, PessoaNome) values (5, 'CARLOS');
insert into Pessoa (IDPessoa, PessoaNome) values (6, 'MADONNA');

/* Desativa a inserção manual em um campo autoincremental na tabela Pessoa */
set identity_insert Pessoa off;



/* Ativa a inserção manual em um campo autoincremental da tabela PessoaFisica */
/* set identity_insert PessoaFisica on; */

/* Tabela PessoaFisica */

insert into PessoaFisica (ID_PF, PF_CPF) values (1, '11111111111');
insert into PessoaFisica (ID_PF, PF_CPF) values (2, '22222222222');
insert into PessoaFisica (ID_PF, PF_CPF) values (3, '33333333333');

/* Desativa a inserção manual em um campo autoincremental na tabela Pessoa */
/* set identity_insert PessoaFisica off; */


/* Ativa a inserção manual em um campo autoincremental da tabela PessoaJuridica */
/* set identity_insert PessoaJuridica on; */

/* Tabela PessoaJuridica */

insert into PessoaJuridica (ID_PJ, PJ_CNPJ) values (4, '44444444444444');
insert into PessoaJuridica (ID_PJ, PJ_CNPJ) values (5, '55555555555555');
insert into PessoaJuridica (ID_PJ, PJ_CNPJ) values (6, '66666666666666');

/* Desativa a inserção manual em um campo autoincremental na tabela Pessoa */
/* set identity_insert PessoaJuridica off; */

select * from Pessoa;
select * from PessoaFisica;
select * from PessoaJuridica;

/* Retorna o CPF e o Nome da Pessoa Fisica correspondente ao ID_PF selecionado na linha "where PessoaFisica.ID_PF" */
select
	PF_CPF, PessoaNome
from PessoaFisica
inner join Pessoa on PessoaFisica.ID_PF = Pessoa.IDPessoa
where PessoaFisica.ID_PF = 2;

/* Buscando por ID */
/* Retorna o CNPJ e o Nome da Pessoa Juridica correspondente ao ID_PJ selecionado na linha "where PessoaJuridica.ID_PJ" */
select
	PJ_CNPJ, PessoaNome
from PessoaJuridica
inner join Pessoa on PessoaJuridica.ID_PJ = Pessoa.IDPessoa
where PessoaJuridica.ID_PJ = 4;

/* Buscando por CPF */
select
	PF_CPF, PessoaNome
from PessoaFisica
inner join Pessoa on PessoaFisica.ID_PF = Pessoa.IDPessoa
where PessoaFisica.PF_CPF = '11111111111';

/* Buscando por CNPJ */
select
	PJ_CNPJ, PessoaNome
from PessoaJuridica
inner join Pessoa on PessoaJuridica.ID_PJ = Pessoa.IDPessoa
where PessoaJuridica.PJ_CNPJ = '44444444444444';

/* Buscando todas as pessoas com CPF */
select
	IDPessoa, PessoaNome
from Pessoa
inner join PessoaFisica on Pessoa.IDPessoa = ID_PF;

/* Buscando todas as pessoas com CNPJ */
select
	IDPessoa, PessoaNome
from Pessoa
inner join PessoaJuridica on Pessoa.IDPessoa = ID_PJ;

/* Mostrar todos os registros independentemente de que sejam Pessoa Física ou Jurídica */
SELECT 
    IDPessoa, PessoaNome,
    -- Identifica o tipo de pessoa dinamicamente
    CASE 
        WHEN PessoaFisica.ID_PF IS NOT NULL THEN 'Física'
        WHEN PessoaJuridica.ID_PJ IS NOT NULL THEN 'Jurídica'
        ELSE 'Não Definido'
    END AS TipoPessoa,
    -- Exibe o CPF ou o CNPJ na mesma coluna
    COALESCE(PessoaFisica.PF_CPF, PessoaJuridica.PJ_CNPJ) AS CPF_CNPJ
FROM Pessoa
LEFT JOIN PessoaFisica ON Pessoa.IDPessoa = PessoaFisica.ID_PF
LEFT JOIN PessoaJuridica ON Pessoa.IDPessoa = PessoaJuridica.ID_PJ;