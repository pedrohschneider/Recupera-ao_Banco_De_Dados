create table departamentos(
    id_departamento int auto_increment primary key,
    nome_departamento varchar(100) not null,
    localizacao_departamento varchar(100) not null
);

create table colaborador(
    id_colaborador int auto_increment primary key,
    nome_colaborador varchar(100) not null,
    cpf_colaborador char(11) unique not null,
    gmail_colaborador varchar(100) not null,
    cargo_colaborador varchar(100) not null,
    data_admissao date not null,
    id_departamento int unique not null,

    foreign key(id_departamento) references departamentos(id_departamento)
);

create table categoria(
    id_categoria int auto_increment primary key,
    tipo_categoria varchar(100)
);

create table fornecedor(
    id_fornecedor int auto_increment primary key,
    cnpj_fornecedor char(14) unique not null,
    telefone_fornecedor char(11) unique not null,
    cidade_fornecedor varchar(100) not null

);

create table equipamentos(
    id_equipamento int auto_increment primary key,
    patrimonio_equipamento varchar(100) not null,
    descricao_equipamento varchar(250) not null,
    fabricante_equipamento varchar(100) not null,
    modelo_equipamento varchar(100) not null,
    data_aquisicao date not null,
    status_equipamento varchar(250) not null,
    id_categoria int not null unique,
    id_colaborador int not null unique,
    id_fornecedor int not null unique,
    foreign key(id_categoria) references categoria(id_categoria),
    foreign key(id_colaborador) references colaborador(id_colaborador),
    foreign key(id_fornecedor) references fornecedor(id_fornecedor)
);

create table chamados(
    id_chamados int auto_increment primary key,
    numero_chamados varchar(15) not null,
    data_abertura date not null,
    descricao_problema varchar(250) not null,
    prioridade_chamado varchar(50) not null,
    status_chamado varchar(100) not null,
    id_colaborador int not null unique,
    id_equipamento int not null unique,

    foreign key(id_colaborador) references colaborador(id_colaborador),
    foreign key(id_equipamento) references equipamentos(id_equipamento)
);

create table manutencao(
    id_menutencao int auto_increment primary key,
    data_manutencao date not null,
    descricao_manutencao varchar(250) not null,
    tempo_gasto time not null,
    custo_mnutencao varchar(50) not null,
    id_chamados int not null,

    foreign key(id_chamados) references chamados(id_chamados)
);