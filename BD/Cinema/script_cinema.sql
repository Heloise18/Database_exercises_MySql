create database academia;
use academia;

create table tb_estudio( 
	cod_estudio int primary key auto_increment,
    nome_estudio varchar(45) not null,
    proprietario varchar(45) not null,
    faturamentoANOANTERIOR decimal(10,2),
    datafundação date not null
);

create table tb_nacionalidade(
	cod_nacionalidade int primary key auto_increment,
    nacionalidade varchar(45) not null
);

create table tb_filme(
	cod_filme int primary key auto_increment,
    meses int not null,
    nome_filme varchar(45) not null,
    ano_lancamento year not null,
    custo_total decimal(10,2),
    fk_estudio int not null,
    
    constraint fk_estudio
    foreign key(fk_estudio)
    references tb_estudio(cod_estudio)
    on delete restrict 
    on update restrict 
);

create table tb_ator(
	cod_ator int primary key auto_increment,
    nome_ator varchar(45) not null,
    fk_nacionalidade int not null,
	data_nasc int not null,
    sexo varchar(45) not null,
    
    constraint fk_nacionalidade
    foreign key(fk_nacionalidade)
    references tb_nacionalidade(cod_nacionalidade)
    on delete restrict 
    on update restrict 
);

create table elenco(
	cod_atua int primary key auto_increment,
    fk_ator int not null, 
    fk_filme int not null,
    pagamento decimal(10,2),
    personagem varchar(45),
    
    constraint fk_ator 
    foreign key(fk_ator)
    references tb_ator(cod_ator)
    on delete restrict
    on update restrict,

    constraint fk_filme 
    foreign key(fk_filme)
    references tb_filme(cod_filme)
    on delete restrict
    on update restrict
);
 

 
