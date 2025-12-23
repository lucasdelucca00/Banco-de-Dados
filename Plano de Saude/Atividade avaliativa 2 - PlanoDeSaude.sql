-- 1
-- Médicos

DROP TABLE IF EXISTS Medico CASCADE;
CREATE TABLE Medico (
  cod_medico INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  nome VARCHAR(100) NOT NULL
);

-- Pacientes

DROP TABLE IF EXISTS Paciente CASCADE;
CREATE TABLE Paciente (
  cod_paciente INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  nome VARCHAR(100) NOT NULL
);

-- Enfermeiros

DROP TABLE IF EXISTS Enfermeiro CASCADE;
CREATE TABLE Enfermeiro (
  cod_enfermeiro INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  nome VARCHAR(100) NOT NULL
);

-- Serviços

DROP TABLE IF EXISTS Servico CASCADE;
CREATE TABLE Servico (
  cod_servico INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  tipo_servico varchar(50) CHECK(tipo_servico IN ('Consulta', 'Procedimento', 'Visita', 'Exame')) NOT NULL,
  cod_medico INT NOT NULL,
  cod_paciente INT NOT NULL,
  data DATE NOT NULL,
  FOREIGN KEY (cod_medico) REFERENCES Medico(cod_medico),
  FOREIGN KEY (cod_paciente) REFERENCES Paciente(cod_paciente)
);

-- Hospitais

DROP TABLE IF EXISTS Hospital CASCADE;
CREATE TABLE Hospital (
    cnpj char(18) NOT NULL PRIMARY KEY,
    razao_social varchar(100) NOT NULL,
    telefone char(20) NOT NULL,
    endereco varchar(200) NOT NULL,
    nome_diretor varchar(100) NOT NULL,
    telefone_diretor char(20) NOT NULL
);

-- Consultas

DROP TABLE IF EXISTS Consulta CASCADE;
CREATE TABLE Consulta (
  cod_servico INT PRIMARY KEY NOT NULL,
  cod_consulta INT NOT NULL,
  local varchar(50) CHECK (local IN ('Hospital', 'Residência', 'Consultório', 'Vídeo-chamada', 'Outros')) NOT NULL,  
  duracao TIME CHECK (duracao > '00:00:00') NOT NULL,
  cnpj_hospital CHAR(18) NOT NULL,
  FOREIGN KEY (cod_servico) REFERENCES Servico(cod_servico),
  FOREIGN KEY (cnpj_hospital) REFERENCES Hospital(cnpj)
);

-- Procedimentos

DROP TABLE IF EXISTS Procedimento CASCADE;
CREATE TABLE Procedimento (
  cod_servico INT PRIMARY KEY,
  cod_procedimento INT NOT NULL,
  tipo_procedimento varchar(50) CHECK(tipo_procedimento IN ('Cirurgia', 'Coleta', 'Engessamento', 'Outros')) NOT NULL,
  FOREIGN KEY (cod_servico) REFERENCES Servico(cod_servico)
);

-- Materiais

DROP TABLE IF EXISTS Material CASCADE;
CREATE TABLE Material (
  cod_material INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  descricao VARCHAR(100) NOT NULL,
  valor_unitario DECIMAL(10,2) CHECK(valor_unitario > 0) NOT NULL
);

-- Relação Procedimento - Material

DROP TABLE IF EXISTS Procedimento_Material CASCADE; -- Entidade associativa (fraca), PK composta, depende de Procedimento e Material
CREATE TABLE Procedimento_Material (
  cod_servico INT,
  cod_material INT NOT NULL,
  quantidade INT CHECK (quantidade > 0) NOT NULL,
  PRIMARY KEY (cod_servico, cod_material),
  FOREIGN KEY (cod_servico) REFERENCES Procedimento(cod_servico),
  FOREIGN KEY (cod_material) REFERENCES Material(cod_material)
);

-- Visitas hospitalares

DROP TABLE IF EXISTS Visita CASCADE;
CREATE TABLE Visita (
  cod_servico INT PRIMARY KEY,
  cod_enfermeiro INT NOT NULL,
  horario TIME NOT NULL,
  cnpj_hospital CHAR(18) NOT NULL,
  FOREIGN KEY (cod_servico) REFERENCES Servico(cod_servico),
  FOREIGN KEY (cod_enfermeiro) REFERENCES Enfermeiro(cod_enfermeiro),
  FOREIGN KEY (cnpj_hospital) REFERENCES Hospital(cnpj)
);

-- Exames solicitados

DROP TABLE IF EXISTS Exame_Solicitado CASCADE;
CREATE TABLE Exame_Solicitado (
  cod_servico INT PRIMARY KEY,
  cod_exame INT NOT NULL,
  data_pedido DATE NOT NULL,
  justificativa TEXT NOT NULL,
  data_retorno DATE NOT NULL,
  FOREIGN KEY (cod_servico) REFERENCES Servico(cod_servico)

);

-- A tabela Serviço é que interliga os serviços prestados com os medicos e pacientes