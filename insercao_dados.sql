USE Oficina;

-- Clientes
INSERT INTO Cliente VALUES (111, 'João Silva', '81999999999', 'Rua A, Recife');
INSERT INTO Cliente VALUES (222, 'Maria Souza', '81988888888', 'Rua B, Olinda');

-- Veículos
INSERT INTO Veiculo VALUES (1234, 'Fiat Uno', '2010', 111);
INSERT INTO Veiculo VALUES (5678, 'VW Gol', '2015', 222);

-- Equipes
INSERT INTO Equipe VALUES (1);
INSERT INTO Equipe VALUES (2);

-- Mecânicos
INSERT INTO Mecanico (Nome, Endereco, Especialidade) VALUES ('Carlos', 'Rua C', 'Motor');
INSERT INTO Mecanico (Nome, Endereco, Especialidade) VALUES ('Paulo', 'Rua D', 'Elétrica');

-- Vincular mecânicos às equipes
INSERT INTO Equipe_has_Mecanico VALUES (1, 1);
INSERT INTO Equipe_has_Mecanico VALUES (1, 2);

-- Ordens de Serviço
INSERT INTO O_S VALUES (1, '2025-10-01', '2025-10-02', 'Concluída', 500.00, 1234, 111, 1);
INSERT INTO O_S VALUES (2, '2025-10-02', NULL, 'Em andamento', NULL, 5678, 222, 2);

-- Peças
INSERT INTO Peca (Descricao, Valor) VALUES ('Correia dentada', 120.00);
INSERT INTO Peca (Descricao, Valor) VALUES ('Bateria', 350.00);

-- Serviços
INSERT INTO Servico (Descricao, Valor) VALUES ('Troca de óleo', 100.00);
INSERT INTO Servico (Descricao, Valor) VALUES ('Troca de bateria', 150.00);

-- Vincular peças às O.S
INSERT INTO O_S_has_Peca VALUES (1, 1, 1);
INSERT INTO O_S_has_Peca VALUES (1, 2, 1);

-- Vincular serviços às O.S
INSERT INTO Servico_has_O_S VALUES (1, 1, 1);
INSERT INTO Servico_has_O_S VALUES (2, 1, 1);