USE Oficina;

-- 1. Recuperação simples
SELECT Nome, Telefone FROM Cliente;

-- 2. Filtro com WHERE
SELECT * FROM O_S WHERE Status = 'Em andamento';

-- 3. Atributo derivado (valor total da O.S.)
SELECT 
    os.Numero_OS,
    SUM(p.Valor * osp.Quantidade) + SUM(s.Valor * so.Quantidade) AS Valor_Total
FROM O_S os
LEFT JOIN O_S_has_Peca osp ON os.Numero_OS = osp.O_S_Numero_OS
LEFT JOIN Peca p ON osp.Peca_IdPeca = p.IdPeca
LEFT JOIN Servico_has_O_S so ON os.Numero_OS = so.O_S_Numero_OS
LEFT JOIN Servico s ON so.Servico_IdServico = s.IdServico
GROUP BY os.Numero_OS;

-- 4. Ordenação
SELECT Nome, CPF FROM Cliente ORDER BY Nome ASC;

-- 5. Agrupamento com HAVING
SELECT os.Equipe_Id_Equipe, COUNT(*) AS qtd_os
FROM O_S os
GROUP BY os.Equipe_Id_Equipe
HAVING COUNT(*) > 1;

-- 6. Junção mais complexa
SELECT c.Nome AS Cliente, v.Modelo, os.Numero_OS, os.Status
FROM Cliente c
JOIN Veiculo v ON c.CPF = v.Cliente_CPF
JOIN O_S os ON os.Veiculo_Placa = v.Placa;