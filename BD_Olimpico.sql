-- Aula Banco de Dados 31/07

create database bdolimpico;

use bdolimpico;

-- Inserindo as tabelas modalidades e provas

create table modalidades( 
codModalidade int primary key auto_increment, 
nomeModalidade varchar(50)); 

create table provas( 
codProva int primary key auto_increment, 
nomeProva varchar(100), 
codModalidade int); 

ALTER TABLE provas 
ADD CONSTRAINT fkModProva  
FOREIGN KEY (codModalidade) 
REFERENCES modalidades(codModalidade);

-- Inserts

INSERT INTO modalidades (nomeModalidade) VALUES ('Atletismo'),('Natação'),('Vôlei de Quadra'),('Vôlei de Praia');

INSERT INTO provas (nomeProva, codModalidade) values('10000m Feminino',1);

insert into provas (nomeProva, codModalidade) values
('10000m Masculino', 1),
('100m Feminino', 1),
('100m Masculino', 1),
('100m com barreiras Feminino', 1),
('110m com Barreiras Masculino', 1),
('1500m Masculino', 1),
('200m Feminino', 1),
('200m Masculino', 1),
('20km Marcha Atlética Feminina', 1),
('20km Marcha Atlética Masculino', 1),
('3000m com Obstáculos Feminino', 1),
('3000m com Obstáculos Masculino', 1),
('400m Feminino', 1),
('400m Feminino Feminino', 1),
('400m Masculino', 1),
('400m com Barreiras Feminina', 1),
('400m com Barreiras Feminino', 1),
('400m com Barreiras Masculino', 1),
('5000m Feminino', 1),
('5000m Masculino', 1),
('50km Marcha Atlética', 1),
('60m Masculino', 1),
('800m Feminino', 1),
('800m Masculino', 1),
('80m com Barreiras Feminino', 1),
('Arremesso de Peso Feminino', 1),
('Arremesso de Peso Masculino', 1),
('Arremesso do Peso Masculino', 1),
('Cross Country Masculino', 1),
('Decatlon', 1),
('Decatlon Masculino', 1),
('Heptatlo Feminino', 1),
('Lançamento de Dardo Feminino', 1),
('Lançamento de Dardo Masculino', 1),
('Lançamento de Disco Feminino', 1),
('Lançamento de Disco Masculino', 1),
('Lançamento do Dardo', 1),
('Lançamento do Dardo Feminino', 1),
('Lançamento do Disco Feminino', 1),
('Lançamento do Disco Masculino', 1),
('Lançamento do Martelo Masculino', 1),
('Maratona Feminina', 1),
('Maratona Masculina', 1),
('Marcha Atletica Masculina 20km', 1),
('Marcha Atlética 20 Km Feminino', 1),
('Marcha Atlética 20 Km Masculino', 1),
('Marcha Atlética 50 Km Masculino', 1),
('Marcha Atlética Feminino 20km', 1),
('Pentatlo Feminino', 1),
('Revezamento 4 x 100m Feminino', 1),
('Revezamento 4 x 100m Masculino', 1),
('Revezamento 4 x 400 Masculino', 1),
('Revezamento 4 x 400m Feminino', 1),
('Revezamento 4 x 400m Masculino', 1),
('Revezamento 4 x 400m Misto', 1),
('Revezamento Marcha Atlética Misto', 1),
('Revezametno 4 x 400m Masculino', 1),
('Salto Triplo Feminino', 1),
('Salto Triplo Masculino', 1),
('Salto com Vara Feminino', 1),
('Salto com Vara Masculino', 1),
('Salto em Altura Feminino', 1),
('Salto em Altura Masculino', 1),
('Salto em Distância Feminino', 1),
('Salto em Distância Masculino', 1);

INSERT INTO provas (nomeProva, codModalidade) VALUES
('100m Borboleta Feminino', 2),
('100m Borboleta Masculino', 2),
('100m Costas Feminino', 2),
('100m Costas Masculino', 2),
('100m Livre Feminino', 2),
('100m Livre Masculino', 2),
('100m Nado Livre Masculino', 2),
('100m Peito Feminino', 2),
('100m Peito Masculino', 2),
('1500m Livre Feminino', 2),
('1500m Livre Masculino', 2),
('1500m Nado Livre', 2),
('200m Borboleta Feminino', 2),
('200m Borboleta Masculino', 2),
('200m Costas Masculino', 2),
('200m Livre Feminino', 2),
('200m Livre Masculino', 2),
('200m Medley Feminino', 2),
('200m Medley Masculino', 2),
('200m Nado Livre', 2),
('200m Nado Livre Masculino', 2),
('200m Peito Feminino', 2),
('200m Peito Masculino', 2),
('400m Livre Feminino', 2),
('400m Livre Masculino', 2),
('400m Medley Feminino', 2),
('400m Medley Masculino', 2),
('400m Nado Livre Feminino', 2),
('400m Nado Livre Masculino', 2),
('50m Livre Feminino', 2),
('50m Livre Masculino', 2),
('800m Livre Feminino', 2),
('800m Livre Masculino', 2),
('800m Nado Livre Feminino', 2),
('800m Nado Livre Natação', 2),
('Mixed 4 x 100m Medley Relay', 2),
('Revezamento 4 x 100m Nado Livre Masculino', 2),
('Revezamento 4 x 200m Nado Livre Masculino', 2),
('Revezamento 4x100m Livre Feminino', 2),
('Revezamento 4x100m Livre Masculino', 2),
('Revezamento 4x100m Medley Feminino', 2),
('Revezamento 4x100m Medley Masculino', 2),
('Revezamento 4x100m Medley Misto', 2),
('Revezamento 4x100m Nado Livre Feminino', 2),
('Revezamento 4x200m Livre Feminino', 2),
('Revezamento 4x200m Livre Masculino', 2),
('Revezamento 4x200m Nado Livre Feminino', 2);

insert into provas(nomeProva, codModalidade)values
('Masculino', 3),('Feminino',3),('Masculino', 4),('Feminino',4);

select * from modalidades;
select * from provas;

-- Selecionando dados de várias tabelas (Sem Inner Join)
select provas.nomeProva, modalidades.nomeModalidade 
from provas, modalidades 
where modalidades.codModalidade = provas.codModalidade;

-- Criando a tabela cidade e estado

CREATE TABLE estados ( 
  codEstado int primary key auto_increment, 
  nomeEstado varchar(255)); 

create table cidades( 
codCidade int primary key auto_increment, 
nomeCidade varchar(255) NOT NULL, 
codEstado int ); 

ALTER TABLE cidades 
ADD CONSTRAINT fkEstCidade 
FOREIGN KEY (codEstado) 
REFERENCES estados(codEstado);

-- Inserts Cidades e Estados
INSERT INTO estados (nomeEstado) VALUES
('Acre'),
('Alagoas'),
('Alemanha'),
('Amapá'),
('Amazonas'),
('Argentina'),
('Armênia'),
('Austrália'),
('Bahia'),
('Bielorussia'),
('Bélgica'),
('Ceará'),
('China'),
('Colômbia'),
('Croácia'),
('Cuba'),
('Distrito Federal'),
('EUA'),
('Espanha'),
('Espírito Santo'),
('França'),
('Goiás'),
('Grã-Bretanha'),
('Holanda'),
('Hungria'),
('Inglaterra'),
('Itália'),
('Japão'),
('Lituânia'),
('Maranhão'),
('Mato Grosso'),
('Mato Grosso do Sul'),
('Minas Gerais'),
('Paraná'),
('Paraíba'),
('Pará'),
('Pernambuco'),
('Piauí'),
('Polônia'),
('Portugal'),
('Rio Grande do Norte'),
('Rio Grande do Sul'),
('Rio de Janeiro'),
('Rondônia'),
('Roraima'),
('Santa Catarina'),
('Sergipe'),
('Suiça'),
('Suécia'),
('São Paulo'),
('Sérvia'),
('Uruguai'),
('nan');

insert into cidades (nomeCidade,codEstado) values
('?', 50),
('Adamantina', 50),
('Aguaí', 50),
('Americana', 50),
('Amparo', 50),
('Andradina', 50),
('Araraquara', 50),
('Araras', 50),
('Araçatuba', 50),
('Artur Nogueira', 50),
('Arujá', 50),
('Atibaia', 50),
('BASTOS', 50),
('Barra Bonita', 50),
('Barueri', 50),
('Bauru', 50),
('Boa Esperança do Sul', 50),
('Botucatu', 50),
('Brasília', 50),
('CAMPINAS', 50),
('Caieiras', 50),
('Campinas', 50),
('Campo Limpo Paulista', 50),
('Campos do Jordão', 50),
('Capivari', 50),
('Capão Bonito', 50),
('Caraguatatuba', 50),
('Carapicuíba', 50),
('Casa Branca', 50),
('Catanduva', 50),
('Colina', 50),
('Conchal', 50),
('Coronel Macedo', 50),
('Cosmopólis', 50),
('Cotia', 50),
('Cruzeiro', 50),
('Cubatão', 50),
('Descalvado', 50),
('Diadema', 50),
('Dracena', 50),
('Ferraz de Vasconcelos', 50),
('Franca', 50),
('Garça', 50),
('Guararapes', 50),
('Guaratinguetá', 50),
('Guarujá', 50),
('Guarulhos', 50),
('Guaíra', 50),
('ITARIRI', 50),
('ITU', 50),
('Ibirá', 50),
('Ibitinga', 50),
('Iguape', 50),
('Ilha Solteira', 50),
('Ilhabela', 50),
('Indiaporã', 50),
('Ipaussu', 50),
('Itanhaém', 50),
('Itapeva', 50),
('Itatiba', 50),
('Itu', 50),
('Ituverava', 50),
('Jacareí', 50),
('Jandira', 50),
('Jaú', 50),
('Jundiaí', 50),
('Juquiá', 50),
('Leme', 50),
('Lençóis Paulista', 50),
('Limeira', 50),
('Lins', 50),
('Lorena', 50),
('Lucélia', 50),
('Marília', 50),
('Matão', 50),
('Mauá', 50),
('Mococa', 50),
('Mogi das Cruzes', 50),
('Morungaba', 50),
('Nova Odessa', 50),
('Orlândia', 50),
('Osasco', 50),
('Osvaldo Cruz', 50),
('Pacaembu', 50),
('Paraguaçu Paulista', 50),
('Parapuã', 50),
('Pariquera-Açu', 50),
('Patrocinio Paulista', 50),
('Pedregulho', 50),
('Pedro de Toledo', 50),
('Penápolis', 50),
('Peruíbe', 50),
('Pindamonhangaba', 50),
('Piracicaba', 50),
('Piraju', 50),
('Pirassununga', 50),
('Porto Ferreira', 50),
('Potirendaba', 50),
('Praia Grande', 50),
('Presidente Prudente', 50),
('Promissão', 50),
('Quintana', 50),
('Registro', 50),
('Ribeirão Preto', 50),
('Rio Claro', 50),
('Rio de Janeiro', 50),
('Rosárial', 50),
('Rubineia', 50),
('Salto', 50),
('Santa Bárbara d Oeste', 50),
('Santa Maria da Serra', 50),
('Santa Rita do Passa Quatro', 50),
('Santo André', 50),
('Santo Antônio de Posse', 50),
('Santos', 50),
('Saudades', 50),
('Sertãozinho', 50),
('Sorocaba', 50),
('Sumaré', 50),
('Suzano', 50),
('São Bernardo do Campo', 50),
('São Caetano do Sul', 50),
('São Carlos', 50),
('São Joaquim da Barra', 50),
('São José do Rio Preto', 50),
('São José dos Campos', 50),
('São João da Boa Vista', 50),
('São Manuel', 50),
('São Paulo', 50),
('São Roque', 50),
('São Sebastião', 50),
('São Vicente', 50),
('Taubaté', 50),
('Tietê', 50),
('Tupi Paulista', 50),
('Tupã', 50),
('Ubatuba', 50),
('Valinhos', 50),
('Vinhedo', 50),
('Vista Alegre do Alto', 50),
('Votorantim', 50),
('Álvares Machado', 50);

-- Criando edição, atletas, resultadosatletas

CREATE TABLE edicao (
  codedicao int primary key auto_increment,
  ano int,
  sede varchar(30));

CREATE TABLE atletas (
  codAtleta int primary key auto_increment,
  nomeAtleta varchar(255),
  dataNascimento varchar(20),
  sexo char(1),
  altura decimal(5,2) DEFAULT NULL,
  peso decimal(5,2) DEFAULT NULL,
  codCidade int);
  
ALTER TABLE atletas 
ADD CONSTRAINT fkatcidades
FOREIGN KEY (codCidade) 
REFERENCES cidades(codCidade);

CREATE TABLE resultadosatletas (
  codAtletaRes int primary key auto_increment,
  codAtleta int,
  codProva int,
  edicao int,
  resultado varchar(255) DEFAULT NULL,
  medalha varchar(255) DEFAULT NULL);

ALTER TABLE resultadosatletas 
ADD CONSTRAINT fkcodAtleta
FOREIGN KEY (codAtleta) 
REFERENCES atletas(codAtleta);

ALTER TABLE resultadosatletas 
ADD CONSTRAINT fkcodProva
FOREIGN KEY (codProva) 
REFERENCES provas (codProva);

ALTER TABLE resultadosatletas 
ADD CONSTRAINT fkedicao
FOREIGN KEY (edicao) 
REFERENCES edicao (codedicao);

-- Inserts das edicao
INSERT INTO edicao (ano, sede) VALUES
(1900, 'Paris'),
(1920, 'Antuérpia'),
(1924, 'Paris'),
(1932, 'Los Angeles'),
(1936, 'Berlim'),
(1948, 'Londres'),
(1952, 'Helsinque'),
(1956, 'Melbourne'),
(1960, 'Roma'),
(1964, 'Tóquio'),
(1968, 'Cidade do México'),
(1972, 'Munique'),
(1976, 'Montreal'),
(1980, 'Moscou'),
(1984, 'Los Angeles'),
(1988, 'Seul'),
(1992, 'Barcelona'),
(1996, 'Atlanta'),
(2000, 'Sydney'),
(2004, 'Atenas'),
(2008, 'Pequim'),
(2012, 'Londres'),
(2016, 'Rio de Janeiro'),
(2020, 'Tóquio'),
(2024, 'Paris'),
(2028, 'Los Angeles'),
(2032, 'Brisbane');

-- insert dos atletas de SP
INSERT INTO `atletas` (`nomeAtleta`, `dataNascimento`, `sexo`, `altura`, `peso`, `codCidade`) VALUES
('Adhemar Ferreira da Silva', '1927-09-29', 'M', NULL, NULL, 129),
('Aderval Luiz Arvani', '1949-01-07', 'M', NULL, NULL, 129),
('Stephanie Balduccini', '2004-09-20', 'F',NULL, NULL, 129),
('Thaissa Barbosa Presti', '1988-04-26', 'F',NULL, NULL, 129),
('Wanda dos Santos', '1932-06-01', 'F', NULL, NULL, 129),
('Manuel dos Santos Filho', '1939-02-22', 'M', NULL, NULL,129),
('Marcelo Teles Negrão', '1972-10-10', 'M', NULL, NULL, 129),
('Fofão', '1970-03-10', 'F', NULL, NULL, 129);

-- Inserindo os dados da fofão
INSERT INTO resultadosatletas (codAtleta, codProva, edicao, resultado, medalha) values 
(8, 115, 17, '4º Lugar', ''), -- Barcelona
(8, 115, 18, '3º Lugar', 'Bronze'), -- Atlanta
(8, 115, 19, '3º Lugar', 'Bronze'), -- Sydney
(8, 115, 20, '4º Lugar', ''), -- Atenas
(8, 115, 21, '1º Lugar', 'Ouro'); -- Pequim

-- Inserindo os dados da Adhemar
INSERT INTO resultadosatletas (codAtleta, codProva, edicao, resultado, medalha) values 
(1, 60, 6, '8º Lugar', ''), -- Londres
(1, 60, 7,  '1º Lugar', 'Ouro'),-- Helsinque
(1, 60, 8, '1º Lugar', 'Ouro'),-- Melbourne
(1, 60, 9,  '14º Lugar', '');-- Roma

-- Inserindo os dados da Stephanie
INSERT INTO resultadosatletas (codAtleta, codProva, edicao, resultado, medalha) values 
(3, 109, 24, 'Eliminada na primeira fase', ''), -- 	Revezamento 4x100m Medley Misto 		Toquio
(3, 105, 24, 'Eliminada na primeira fase', ''), -- Revezamento 4x100m Livre Feminino 		Toquio
(3, 110, 25, '7º Lugar', ''), -- Revezamento 4x200m Nado Livre Feminino 					Paris	
(3, 102, 25, 'Eliminado nas preliminares', ''), -- Mixed 4 x 100m Medley Relay 				Paris
(3, 110, 25, 'Eliminada nas preliminares', ''); -- Revezamento 4x100m Nado Livre Feminino 	Paris

-- Aula Banco de Dados 01/08

-- Insert da Rebeca Andrade
INSERT INTO `atletas` (`nomeAtleta`, `dataNascimento`, `sexo`, `altura`, `peso`, `codCidade`) VALUES
('Rebeca Rodrigues de Andrade', '1999-05-08', 'F', '1.51', '46', 47);

-- Inserindo a Modalidade
INSERT INTO modalidades (nomeModalidade) VALUES ('Ginástica Artística');
select * from modalidades;

-- Inserindo as provas
INSERT INTO provas (nomeProva, codModalidade) values('10000m Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Argolas Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Barra Fixa', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Barra Fixa Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Barras Assimétricas Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Barras Paralelas Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Cavalo com Alças Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Equipes Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Equipes Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Individual All-Around Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Individual All-Around Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Individual Geral Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Individual Geral Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Salto sobre a mesa Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Salto sobre a mesa Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Solo Feminino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Solo Masculino', 5);
INSERT INTO provas (nomeProva, codModalidade) VALUES ('Trave de Equilibrio Feminino', 5);

-- Inserindo os 'resultadosatletas' da rebeca
INSERT INTO resultadosatletas (codAtleta, codProva, edicao, resultado, medalha) values 
(9, 127, 23, '11º Lugar', ''), -- Individual All-Around Feminino ok 
(9, 125, 23, '8º Lugar', ''), -- Equipes Feminino ok
(9, 133, 23, 'Não se classificou para a final', ''), -- Solo Feminino ok
(9, 122, 23, 'Não se classificou para a final', ''), -- Barras Assimétricas Feminino ok
(9, 135, 23, 'Não se classificou para a final', ''), -- Trave de Equilibrio Feminino ok
(9, 122, 24, 'Não se classificou para a final', ''), -- Barras Assimétricas Feminino ok
(9, 131, 24, '1º Lugar', 'Ouro'), -- Salto sobre a mesa Feminino	ok
(9, 127, 24, '2º Lugar', 'Prata'), -- Individual All-Around Feminino	ok
(9, 133, 24, '5º Lugar', ''), -- Solo Feminino ok
(9, 125, 25, '3º Lugar', 'Bronze'), -- Equipes Feminino ok
(9, 129, 25, '2º Lugar', 'Prata'), -- Individual Geral Feminino	
(9, 133, 25, '1º Lugar', 'Ouro'), -- Solo Feminino	ok
(9, 131, 25, '2º Lugar', 'Prata'), -- Salto sobre a mesa Feminino	ok
(9, 135, 25, '4º Lugar', ''); -- Trave de Equilibrio Feminino ok

-- Selecionando todos os dados
SELECT  
    a.nomeAtleta, 
    a.dataNascimento, 
    c.nomeCidade AS cidadeNascimento, 
    e.nomeEstado AS estadoNascimento, 
    m.nomeModalidade, 
    p.nomeProva, 
    ra.resultado, 
    ra.medalha, 
    ed.ano AS anoEdicao, 
    ed.sede 
FROM resultadosatletas ra 
INNER JOIN atletas a ON ra.codAtleta = a.codAtleta 
INNER JOIN cidades c ON a.codCidade = c.codCidade 
INNER JOIN estados e ON c.codEstado = e.codEstado 
INNER JOIN provas p ON ra.codProva = p.codProva 
INNER JOIN modalidades m ON p.codModalidade = m.codModalidade 
INNER JOIN edicao ed ON ra.edicao = ed.codedicao; 

-- Atividade 07/08

use bdolimpico;

-- Atividade
-- Busque aqui: https://chocolate-rat-306098.hostingersite.com/Rovilson/geo/index.php

-- Cadastre mais 3 atletas do vôlei feminino que estiveram em pequim-2008 
INSERT INTO `atletas` (`nomeAtleta`, `dataNascimento`, `sexo`, `altura`, `peso`, `codCidade`) VALUES
('Marianne "Mari" Steinbrecher', '1983-08-23', 'F', NULL, NULL, 129),
('Ana Beatriz Correa', '1992-02-07', 'F', NULL, NULL, 118),
('Fabiana "Fabi" Alvim de Oliveira', '1980-03-07', 'F', NULL, NULL, 106);

-- Cadastre mais 1 atleta do Basquete Feminino que esteve em Pequim 2008
INSERT INTO `atletas` (`nomeAtleta`, `dataNascimento`, `sexo`, `altura`, `peso`, `codCidade`) VALUES
('Adriana "Adrianinha" Moisés Pinto', '1978-12-06', 'F', NULL, NULL, 42),
('Cláudia Maria "Claudinha" das Neves', '1975-02-17', 'F', NULL, NULL, 46),
('Kelly Silva dos Santos', '1979-11-10', 'F', NULL, NULL, 129);
