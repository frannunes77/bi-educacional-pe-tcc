create table dimensao_tempo(
	id serial primary key,
	ano integer not null
);
select * from dimensao_tempo;


CREATE TABLE dimensao_dep_administrativa (
    id SERIAL PRIMARY KEY,
    dep_administrativa VARCHAR(50) NOT NULL
);
select * from dimensao_dep_administrativa;


CREATE TABLE dimensao_etapa_ensino (
    id SERIAL PRIMARY KEY,
    etapa_ensino VARCHAR(50) NOT NULL
);
select * from dimensao_etapa_ensino;


create table if not exists dimensao_local(
	id serial primary key,
	estado varchar(5),
	microrregiao varchar(50),
	cidade varchar(50),
	cidade_codigo INTEGER,
	remun_med_doce varchar(20)
);
select * from dimensao_local;



create table if not exists dimensao_escola(
	id serial primary key,
	escola_codigo INTEGER,
	escola VARCHAR(200) NOT NULL,
	zona VARCHAR(15) NOT NULL,

	auditorio VARCHAR(10),
	biblioteca VARCHAR(10),
	laboratorio_ciencias VARCHAR(10),
	laboratorio_informatica VARCHAR(10),
	quadra_esporte_coberta VARCHAR(10),
	banheiro_acessivel VARCHAR(10),
	acess_corrimao VARCHAR(10),
	acess_rampa VARCHAR(10),
	acess_sinal_visual VARCHAR(10),
	quant_salas_utilizadas INTEGER,
	quant_salas_climat INTEGER,
	quant_salas_acessiveis INTEGER,

	ind_regul_docente NUMERIC(5,2),
	adeq_form_doce NUMERIC(5,2),
	media_inse_alunos NUMERIC(5,2)
);
select * from dimensao_escola;



CREATE TABLE fato_educacao (
    id SERIAL PRIMARY KEY,
    id_dim_tempo INTEGER,
    id_dim_local INTEGER,
    id_dim_etapa_ensino INTEGER,
    id_dim_dep_administrativa INTEGER,
	id_dim_escola INTEGER,

	nota_ideb NUMERIC(5,2),
	meta_ideb NUMERIC(5,2),
    nota_saeb NUMERIC(5,2),
    nota_saeb_portugues NUMERIC(5,2),
    nota_saeb_matematica NUMERIC(5,2),

    FOREIGN KEY (id_dim_tempo) REFERENCES dimensao_tempo(id),
    FOREIGN KEY (id_dim_local) REFERENCES dimensao_local(id),
    FOREIGN KEY (id_dim_etapa_ensino) REFERENCES dimensao_etapa_ensino(id),
    FOREIGN KEY (id_dim_dep_administrativa) REFERENCES dimensao_dep_administrativa(id),
	FOREIGN KEY (id_dim_escola) REFERENCES dimensao_escola(id)
);

select * from fato_educacao;


