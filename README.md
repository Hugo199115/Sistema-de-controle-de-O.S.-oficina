# 🚗 Sistema de Controle de Ordem de Serviço - Oficina

📌 Projeto desenvolvido em **SQL (MySQL)** para modelagem e implementação de um banco de dados relacional.  
O sistema permite gerenciar **clientes, veículos, ordens de serviço, equipes, mecânicos, peças e serviços**.

![SQL](https://img.shields.io/badge/SQL-MySQL-blue)
![Status](https://img.shields.io/badge/status-versão%201.0-success)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

---

## 🛠 Estrutura do Banco
- **Cliente** → armazena dados dos clientes.  
- **Veículo** → vinculado a um cliente.  
- **Mecânico** → dados de mecânicos e suas especialidades.  
- **Equipe** → grupo de mecânicos.  
- **Ordem de Serviço (O.S.)** → vincula cliente, veículo e equipe responsável.  
- **Peça** → catálogo de peças utilizadas.  
- **Serviço** → catálogo de serviços prestados.  
- **Tabelas auxiliares** relacionam O.S. com **peças** e **serviços**.  

---

## 📂 Estrutura do Repositório
- `script_criacao.sql` → Criação do banco de dados e tabelas.  
- `insercao_dados.sql` → Dados de exemplo para testes.  
- `consultas.sql` → Consultas SQL exemplificando o uso do banco.  
- `README.md` → Documentação do projeto.  

---

## ▶️ Como executar
1. Clone este repositório:
   ```bash
   git clone https://github.com/Hugo199115/sistema-os-oficina.git
   ```
2. Acesse a pasta:
   ```bash
   cd sistema-os-oficina
   ```
3. No seu SGBD (MySQL/MariaDB):
   - Execute `script_criacao.sql` para criar as tabelas.  
   - Execute `insercao_dados.sql` para popular o banco.  
   - Execute `consultas.sql` para visualizar consultas de exemplo.  

---

## 📖 Exemplos de Consultas SQL

### 1. Recuperar todos os clientes
```sql
SELECT Nome, Telefone FROM Cliente;
```

### 2. Consultar ordens de serviço em andamento
```sql
SELECT * FROM O_S WHERE Status = 'Em andamento';
```

### 3. Calcular o valor total de uma O.S. (peças + serviços)
```sql
SELECT 
    os.Numero_OS,
    SUM(p.Valor * osp.Quantidade) + SUM(s.Valor * so.Quantidade) AS Valor_Total
FROM O_S os
LEFT JOIN O_S_has_Peca osp ON os.Numero_OS = osp.O_S_Numero_OS
LEFT JOIN Peca p ON osp.Peca_IdPeca = p.IdPeca
LEFT JOIN Servico_has_O_S so ON os.Numero_OS = so.O_S_Numero_OS
LEFT JOIN Servico s ON so.Servico_IdServico = s.IdServico
GROUP BY os.Numero_OS;
```

### 4. Listar clientes e veículos com suas ordens de serviço
```sql
SELECT c.Nome AS Cliente, v.Modelo, os.Numero_OS, os.Status
FROM Cliente c
JOIN Veiculo v ON c.CPF = v.Cliente_CPF
JOIN O_S os ON os.Veiculo_Placa = v.Placa;
```

---

## 🔮 Possíveis Extensões Futuras
- Criar **procedures** para automatizar cálculos de valor da O.S.  
- Criar **triggers** para atualizar automaticamente o campo `Valor_Total`.  
- Criar **views** para relatórios (ex.: faturamento por período, peças mais usadas).  
- Criar **API** para integração com um sistema de frontend.  

---

## 👨‍💻 Autor
**Hugo Castro**  
[GitHub](https://github.com/Hugo199115)  
