create database academia;
use academia;

create table tb_professor(
	id_professor int primary key auto_increment,
    nome_professor varchar(45) not null,
    sobrenome_professor varchar(45) not null,
    telefone char(14) 
);

show tables;

create table tb_nivel(
	id_nivel int primary key auto_increment,
    nome_nivel varchar(10) not null
);

create table tb_convenio(
	id_convenio int primary key auto_increment,
    nome_convenio varchar(45) not null
);

create table tb_aluno (
	id_aluno int primary key auto_increment,
    nome_aluno varchar(60) not null,
    data_nascimento date not null,
    sexo char(1) not null,
    telefone char(9) null,
    id_convenio int,
    email varchar(45) not null, 
    
    constraint fk_id_convenio 
    foreign key(id_convenio)
    references tb_convenio(id_convenio)
    on delete restrict
    on update restrict
);

create table tb_aula(
	id_aula int primary key auto_increment,
    nome_modelidade varchar(45) not  null,
    id_nivel int, 
    sala int not null,
    id_professor int,
    
    constraint fk_id_nivel
    foreign key(id_nivel)
    references tb_nivel(id_nivel)
    on delete restrict
    on update restrict,
    
    constraint fk_id_professor
    foreign key (id_professor)
	references tb_professor(id_professor)
    on update restrict
    on delete restrict
);

create table tb_matricula(
	id_matricula int primary key auto_increment,
    id_aluno int,
    id_aula int,
    
    constraint fk_id_aluno
    foreign key (id_aluno)
    references tb_aluno(id_aluno)
	on update restrict
    on delete restrict,
    
	constraint fk_id_aula
    foreign key (id_aula)
    references tb_aula(id_aula)
	on update restrict
    on delete restrict
);

describe tb_aluno;
