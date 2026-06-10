insert into  departamentos(nome_departamento,localizacao_departamento)
values
("TI","Sul"),
("feramentaria","norte"),
("robotica","leste"),
("quimica","oeste"),
("administrativo","Sul")

insert into colaborador(nome_colaborador,cpf_colaborador,gmail_colaborador,cargo_colaborador,data_admissao,id_departamento)
values
("Pedro","123456912","pedro@gmail.com","gerente","2020-09-03",1),
("Luiz","1345768678","luiz@gmail.com","diretor","2021-08-18",2),
("Marilia","358684895","marilia@gmail.com","professora","2023-04-15",3),
("Ana","240989764","ana@gmail.com","chefe","2018-06-20",4),
("Giovana","152759809","giovana@gmail.com","colaborador","2010-07-29",5)

insert into categoria(tipo_categoria)
values
("computacao"),
("rede"),
("impressao"),
("mobile"),
("servidores")

insert into fornecedor(cnpj_fornecedor,telefone_fornecedor,cidade_fornecedor)
values
("12345678901234","47988519323","jaragua do sul"),
("09876543213465","47944320467","guaramirim"),
("04957389583956","47998042145","corupa"),
("10947389283749","47922353645","massaranduba"),
("94837582904827","47988946848","sao francisco do sul")

insert into equipamentos(patrimonio_equipamento,descricao_equipamento,fabricante_equipamento,modelo_equipamento,status_equipamento,data_aquisicao,id_categoria,id_colaborador,id_fornecedor)
values
("12345","exclusividade","bugatti","v8 turbo","novo","2021-01-08",1,5,1),
("54321","modelo antigo","brasilia amarela", "antiga","usado","2020-09-08",2,4,2),
("67891","super carro","lamborguini", "aventador","novo","2023-08-08",3,3,3),
("19876","exclusividade","ferrari", "carrera","novo","2022-09-04",4,2,4),
("45678","exclusividade","porche", "911","unico dono","2023-11-14",5,1,5)

insert into chamados(numero_chamados,data_abertura,descricao_problema,prioridade_chamado,status_chamado,id_colaborador,id_equipamento)
values
("1","2020-09-08","encanamento","Alta","atrasado",1,26),
("3","2021-01-08","agua","baixa","finalizado",2,27),
("6","2025-02-08","computador","moderada","andamento",3,28),
("12","2023-08-08","porta","baixa","concluida",4,29),
("45","2024-11-08","maquina","Alta","andamento",5,30)

insert into manutencao(data_manutencao,descricao_manutencao,tempo_gasto,custo_mnutencao,id_chamados)
values
("2020-05-09","Trabalhosa","09:10:15","5000",46),
("2021-06-10","facil","00:30:15","500",47),
("2022-09-04","dificil","5:50:15","1000",48),
("2024-02-09","moderada","02:10:15","2000",49),
("2023-11-14","intensa","18:30:15","10000",50)