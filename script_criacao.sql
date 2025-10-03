CREATE DATABASE Oficina;
USE Oficina;

-- Cliente
CREATE TABLE Cliente (
    CPF INT PRIMARY KEY,
    Nome VARCHAR(45),
    Telefone VARCHAR(45),
    Endereco VARCHAR(45)
);

-- Veículo
CREATE TABLE Veiculo (
    Placa INT PRIMARY KEY,
    Modelo VARCHAR(45),
    Ano VARCHAR(45),
    Cliente_CPF INT,
    FOREIGN KEY (Cliente_CPF) REFERENCES Cliente(CPF)
);

-- Equipe
CREATE TABLE Equipe (
    Id_Equipe INT PRIMARY KEY AUTO_INCREMENT
);

-- Mecânico
CREATE TABLE Mecanico (
    IdMecanico INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(45),
    Endereco VARCHAR(45),
    Especialidade VARCHAR(45)
);

-- Relação Equipe-Mecânico
CREATE TABLE Equipe_has_Mecanico (
    Equipe_Id_Equipe INT,
    Mecanico_IdMecanico INT,
    PRIMARY KEY (Equipe_Id_Equipe, Mecanico_IdMecanico),
    FOREIGN KEY (Equipe_Id_Equipe) REFERENCES Equipe(Id_Equipe),
    FOREIGN KEY (Mecanico_IdMecanico) REFERENCES Mecanico(IdMecanico)
);

-- Ordem de Serviço
CREATE TABLE O_S (
    Numero_OS INT PRIMARY KEY,
    Data_Emissao DATETIME,
    Data_Conclusao DATETIME,
    Status VARCHAR(45),
    Valor_Total DECIMAL(10,2),
    Veiculo_Placa INT,
    Veiculo_Cliente_CPF INT,
    Equipe_Id_Equipe INT,
    FOREIGN KEY (Veiculo_Placa) REFERENCES Veiculo(Placa),
    FOREIGN KEY (Veiculo_Cliente_CPF) REFERENCES Cliente(CPF),
    FOREIGN KEY (Equipe_Id_Equipe) REFERENCES Equipe(Id_Equipe)
);

-- Peça
CREATE TABLE Peca (
    IdPeca INT PRIMARY KEY AUTO_INCREMENT,
    Descricao VARCHAR(45),
    Valor DECIMAL(10,2)
);

-- Relação OS-Peça
CREATE TABLE O_S_has_Peca (
    O_S_Numero_OS INT,
    Peca_IdPeca INT,
    Quantidade INT,
    PRIMARY KEY (O_S_Numero_OS, Peca_IdPeca),
    FOREIGN KEY (O_S_Numero_OS) REFERENCES O_S(Numero_OS),
    FOREIGN KEY (Peca_IdPeca) REFERENCES Peca(IdPeca)
);

-- Serviço
CREATE TABLE Servico (
    IdServico INT PRIMARY KEY AUTO_INCREMENT,
    Descricao VARCHAR(45),
    Valor DECIMAL(10,2)
);

-- Relação OS-Serviço
CREATE TABLE Servico_has_O_S (
    Servico_IdServico INT,
    O_S_Numero_OS INT,
    Quantidade INT,
    PRIMARY KEY (Servico_IdServico, O_S_Numero_OS),
    FOREIGN KEY (Servico_IdServico) REFERENCES Servico(IdServico),
    FOREIGN KEY (O_S_Numero_OS) REFERENCES O_S(Numero_OS)
);