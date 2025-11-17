CREATE TABLE Cliente (
    Id_Cliente INTEGER PRIMARY KEY,
    Nome VARCHAR(80),
    CPF CHAR(11),
    DT_Nasc DATE,
    Email VARCHAR(80),
    Sexo CHAR(1),
    Telefone VARCHAR(50),
    CEP CHAR(8),
    Endereco VARCHAR(80)
);

CREATE TABLE Atendente (
    Id_Atendente INTEGER PRIMARY KEY,
    Nome VARCHAR(80),
    Matricula CHAR(11),
    CPF CHAR(11),
    RG CHAR(8),
    Pis CHAR(11),
    Telefone VARCHAR(50),
    Email VARCHAR(80),
    Endereco VARCHAR(80),
    CEP CHAR(8)
);

CREATE TABLE Produto (
    Id_Produto INTEGER PRIMARY KEY,
    Marca VARCHAR(20),
    Descricao VARCHAR(300),
    Valor_Unitario NUMERIC(10,2),
    Id_Atendente INTEGER,
    CONSTRAINT fk_produto_atendente FOREIGN KEY (Id_Atendente)
        REFERENCES Atendente(Id_Atendente)
);

CREATE TABLE Compra (
    Id_Compra INTEGER PRIMARY KEY,
    Id_Cliente INTEGER,
    Id_Atendente INTEGER,
    Forma_Pagamento VARCHAR(10),
    Vl_Total NUMERIC(10,2),
    DT_Compra DATE,
    Hora_Pagamento TIMESTAMP,
    CONSTRAINT fk_compra_cliente FOREIGN KEY (Id_Cliente)
        REFERENCES Cliente(Id_Cliente),
    CONSTRAINT fk_compra_atendente FOREIGN KEY (Id_Atendente)
        REFERENCES Atendente(Id_Atendente)
);

CREATE TABLE Compra_Produto (
    Id_Compra INTEGER,
    Id_Produto INTEGER,
    Quantite_Produto NUMERIC(5),
    Vl_Parcial NUMERIC(10,2),
    PRIMARY KEY (Id_Compra, Id_Produto),
    CONSTRAINT fk_cp_compra FOREIGN KEY (Id_Compra)
        REFERENCES Compra(Id_Compra),
    CONSTRAINT fk_cp_produto FOREIGN KEY (Id_Produto)
        REFERENCES Produto(Id_Produto)
);


---- PARTE 2 – Inserção de Dados

-- Tabela Atendente

select * from atendente

INSERT INTO Atendente (
    Id_Atendente, Nome, Matricula, CPF, RG, Pis, Telefone, Email, Endereco, CEP
)  VALUES
(1, 'neymar', '12345678901', '11122233344', '12345678', '00011122233', '(11)90000-0001', 'ana@empresa.com', 'Rua das Flores, 100', '01000000'),
(2, 'ronaldinho', '23456789012', '55566677788', '87654321', '11122233344', '(21)90000-0002', 'bruno@empresa.com', 'Av. Central, 50', '20000000'),
(3, 'rafhael veiga', '34567890123', '99988877766', '56781234', '22233344455', '(31)90000-0003', 'carla@empresa.com', 'Rua Inconfidentes, 20', '30000000');



-- Inserindo vendas adicionais para atingir a contagem 3, 4 e 6

-- Neymar ID 1
INSERT INTO Compra (
    Id_Compra, Id_Cliente, Id_Atendente, Forma_Pagamento, Vl_Total, DT_Compra, Hora_Pagamento
) VALUES
(1013, 101, 1, 'Cartao', 100.00, '2025-11-11', '2025-11-11 11:00:00'),
(1014, 102, 1, 'Pix', 50.00, '2025-11-12', '2025-11-12 12:00:00');

-- Ronaldinho ID 2)
INSERT INTO Compra (
    Id_Compra, Id_Cliente, Id_Atendente, Forma_Pagamento, Vl_Total, DT_Compra, Hora_Pagamento
) VALUES
(1015, 103, 2, 'Boleto', 200.00, '2025-11-13', '2025-11-13 13:00:00'),
(1016, 101, 2, 'Cartao', 75.00, '2025-11-14', '2025-11-14 14:00:00'),
(1017, 102, 2, 'Pix', 150.00, '2025-11-15', '2025-11-15 15:00:00');

-- Rafhael Veiga ID 3
INSERT INTO Compra (
    Id_Compra, Id_Cliente, Id_Atendente, Forma_Pagamento, Vl_Total, DT_Compra, Hora_Pagamento
) VALUES
(1018, 103, 3, 'Pix', 30.00, '2025-11-16', '2025-11-16 16:00:00'),
(1019, 101, 3, 'Cartao', 45.00, '2025-11-17', '2025-11-17 17:00:00'),
(1020, 102, 3, 'Boleto', 60.00, '2025-11-18', '2025-11-18 18:00:00'),
(1021, 103, 3, 'Pix', 90.00, '2025-11-19', '2025-11-19 19:00:00'),
(1022, 101, 3, 'Cartao', 120.00, '2025-11-20', '2025-11-20 20:00:00');


-- Tabela Cliente
select * from cliente

INSERT INTO Cliente  (
    Id_Cliente, Nome, CPF, DT_Nasc, Email, Sexo, Telefone, CEP, Endereco
) VALUES
(101, 'felipão',  '00011122233', '1990-05-15', 'carlos@email.com','M','(11)95555-1111','04000000','Rua da Paz, 30'),
(102, 'abel ferreira',    '11122233344', '1988-09-10', 'maria@email.com','F','(21)94444-2222','21000000','Rua Sete, 250'),
(103, 'dorival',   '22233344455', '1995-03-01', 'eduardo@email.com','M','(31)93333-3333','30100000','Rua Alegria, 10');

-- Tabela Produto
select * from produto

INSERT INTO Produto (
    Id_Produto, Marca, Descricao, Valor_unitario, Id_Atendente
) VALUES
(10, 'ASUS', 'Notebook Gamer X', 4500.00, 1),
(11, 'samsung', 'Smartphone Z',     1200.50, 2),
(12, 'rx', 'Mouse Sem Fio',      59.90, 3);

-- Tabela Compra
select * from compra 

INSERT INTO Compra (
    Id_Compra, Id_Cliente, Id_Atendente, Forma_Pagamento,
    Vl_Total, DT_Compra, Hora_Pagamento
) VALUES
(1000, 101, 1, 'Cartao', 4559.90, '2025-10-25', '2025-10-25 14:30:00'),
(1001, 102, 2, 'Pix',    1200.50, '2025-10-26', '2025-10-26 10:00:00'),
(1002, 103, 3, 'Boleto',   59.90, '2025-10-27', '2025-10-27 16:15:00');

-- Tabela Compra_Produto
select * from compra_produto

INSERT INTO Compra_Produto (
    Id_Compra, Id_Produto, Quantite_Produto, Vl_Parcial
) VALUES
(1000, 10, 1, 4500.00),
(1001, 11, 1, 1200.50),
(1002, 12, 1,   59.90);

--PARTE 3 Consultas SQL

SELECT
    C.Nome AS Nome_Cliente,
    A.Nome AS Nome_Atendente,
    CP.Vl_Total AS Valor_Total_Compra
FROM Compra CP
JOIN Cliente C ON CP.Id_Cliente = C.Id_Cliente
JOIN Atendente A ON CP.Id_Atendente = A.Id_Atendente
ORDER BY CP.Id_Compra;


---- PARTE 3.2 – Produtos vendidos, quantidade e valor parcial

SELECT
    CP.Id_Compra,
    P.Descricao AS Produto,
    CP.Quantite_Produto AS Quantidade,
    CP.Vl_Parcial AS Valor_Parcial
FROM Compra_Produto CP
JOIN Produto P ON CP.Id_Produto = P.Id_Produto
ORDER BY CP.Id_Compra, P.Descricao;


---- PARTE 3.3 – Compras após 01/10/2025

SELECT
    CP.Id_Compra,
    CP.DT_Compra,
    C.Nome AS Nome_Cliente,
    CP.Vl_Total
FROM Compra CP
JOIN Cliente C ON CP.Id_Cliente = C.Id_Cliente
WHERE CP.DT_Compra > '2025-10-01'
ORDER BY CP.DT_Compra;


--PARTE 3.4 – Clientes com mais de uma compra

SELECT
    C.Nome AS Nome_Cliente,
    COUNT(CP.Id_Compra) AS Total_Compras
FROM Cliente C
JOIN Compra CP ON C.Id_Cliente = CP.Id_Cliente
GROUP BY C.Nome
HAVING COUNT(CP.Id_Compra) > 1;


--PARTE 4 – Alterações

-- PARTE 4.1 – Adicionar coluna Estoque
ALTER TABLE Produto ADD COLUMN Estoque INTEGER;


-- PARTE 4.2 – Atualizar estoque para 100
UPDATE Produto SET Estoque = 100;

-- PARTE 4.3 – Atualizar email da Maria Silva
UPDATE Cliente
SET Email = 'maria.silva@novoemail.com'
WHERE Nome = 'Maria Silva';


--PART 5 Consultas
-- PARTE 5.1 Total geral de vendas
SELECT SUM(Vl_Total) AS Total_Geral_Vendas
FROM Compra;

-- PARTE 5.2 – Produto mais caro
SELECT
    Descricao AS Produto,
    Valor_Unitario
FROM Produto
ORDER BY Valor_Unitario DESC
LIMIT 1;


-- PARTE 5.3 – Número de vendas por atendente

-- PARTE 5.3 – Número de vendas por atendente (Corrigido para contar transações)

SELECT
    A.Nome AS Nome_Atendente,
    COUNT(C.Id_Compra) AS Total_Vendas
FROM Atendente A
JOIN Compra C
    ON A.Id_Atendente = C.Id_Atendente
GROUP BY A.Nome
ORDER BY Total_Vendas DESC;







