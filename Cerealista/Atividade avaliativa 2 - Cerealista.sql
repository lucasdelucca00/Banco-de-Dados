-- 2

--Clientes

DROP TABLE IF EXISTS Cliente CASCADE;
CREATE TABLE Cliente (
  cod_cliente INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  tipo_cliente VARCHAR(20) CHECK (tipo_cliente IN ('Agricultor', 'Empresa')),
  nome VARCHAR(100) NOT NULL,
  cpf CHAR(11),
  cnpj CHAR(14),
  endereco TEXT NOT NULL,
  telefone VARCHAR(20) NOT NULL,
  CHECK (
    (tipo_cliente = 'Agricultor' AND cpf IS NOT NULL AND cnpj IS NULL) OR
	(tipo_cliente = 'Agricultor' AND cnpj IS NOT NULL AND cpf IS NULL) OR
    (tipo_cliente = 'Empresa' AND cnpj IS NOT NULL AND cpf IS NULL) OR
	(tipo_cliente = 'Empresa' AND cnpj IS NULL AND cpf IS NOT NULL) -- ou cnpj ou cpf informado
  )
);

DROP TABLE IF EXISTS Produto CASCADE;
CREATE TABLE Produto (
  cod_produto INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  nome VARCHAR(50) CHECK (nome IN ('Soja', 'Milho', 'Trigo', 'Feijão' , 'Arroz' , 'Outros')) NOT NULL
);

DROP TABLE IF EXISTS Safra CASCADE;
CREATE TABLE Safra (
  cod_safra INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  ano_plantio INT NOT NULL,
  ano_colheita INT NOT NULL
);

DROP TABLE IF EXISTS ContaMovimentacao CASCADE;
CREATE TABLE ContaMovimentacao (
  cod_conta INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  cod_cliente INT NOT NULL,
  cod_produto INT NOT NULL,
  cod_safra INT NOT NULL,
  volume_bruto_kg DECIMAL(10,2) DEFAULT 0,
  volume_liquido_kg DECIMAL(10,2) DEFAULT 0,
  volume_vendido_kg DECIMAL(10,2) DEFAULT 0,
  saldo_vender_kg DECIMAL(10,2) GENERATED ALWAYS AS 
    (volume_liquido_kg - volume_vendido_kg) STORED,
  FOREIGN KEY (cod_cliente) REFERENCES Cliente(cod_cliente),
  FOREIGN KEY (cod_produto) REFERENCES Produto(cod_produto),
  FOREIGN KEY (cod_safra) REFERENCES Safra(cod_safra)
);

DROP TABLE IF EXISTS RomaneioEntrada CASCADE;
CREATE TABLE RomaneioEntrada (
  cod_romaneio INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  cod_conta INT NOT NULL,
  data DATE NOT NULL,
  peso_bruto_kg DECIMAL(10,2) DEFAULT 0,
  tara_kg DECIMAL(10,2) DEFAULT 0,
  perc_impureza DECIMAL(5,2) DEFAULT 0,
  perc_umidade DECIMAL(5,2) DEFAULT 0,
  perc_quebrados DECIMAL(5,2) DEFAULT 0,
  peso_liquido_kg DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (cod_conta) REFERENCES ContaMovimentacao(cod_conta)
);

DROP TABLE IF EXISTS RomaneioAquisicao CASCADE;
CREATE TABLE RomaneioAquisicao (
  cod_romaneio INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  cod_conta INT NOT NULL,
  data DATE NOT NULL,
  peso_liquido_kg DECIMAL(10,2) DEFAULT 0,
  valor_unitario DECIMAL(10,2) DEFAULT 0,
  valor_total DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (cod_conta) REFERENCES ContaMovimentacao(cod_conta)
);

DROP TABLE IF EXISTS NotaFiscal CASCADE;
CREATE TABLE NotaFiscal (
  num_nota INT NOT NULL PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  cod_cliente INT NOT NULL,
  cod_safra INT NOT NULL,
  data_emissao DATE NOT NULL,
  valor_total DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (cod_cliente) REFERENCES Cliente(cod_cliente),
  FOREIGN KEY (cod_safra) REFERENCES Safra(cod_safra)
);

DROP TABLE IF EXISTS ItemNotaFiscal CASCADE; -- Entidade associativa (fraca), PK composta, depende de NotaFiscal e Produto
CREATE TABLE ItemNotaFiscal (
  num_nota INT NOT NULL,
  cod_produto INT NOT NULL,
  peso_liquido_kg DECIMAL(10,2) DEFAULT 0,
  valor_unitario DECIMAL(10,2) DEFAULT 0,
  valor_total_item DECIMAL(10,2) DEFAULT 0,
  PRIMARY KEY (num_nota, cod_produto),
  FOREIGN KEY (num_nota) REFERENCES NotaFiscal(num_nota),
  FOREIGN KEY (cod_produto) REFERENCES Produto(cod_produto)
);


