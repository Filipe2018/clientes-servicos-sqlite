-- Criar a tabela de clientes
CREATE TABLE clientes (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    telefone TEXT,
    cidade TEXT
);

-- Criar a tabela de servicos
CREATE TABLE servicos (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    valor REAL NOT NULL
);

-- Criar a tabela de atendimentos, ligada a clientes e a servicos
CREATE TABLE atendimentos (
    id INTEGER PRIMARY KEY,
    cliente_id INTEGER,
    servico_id INTEGER,
    data TEXT,
    status TEXT,
    FOREIGN KEY (cliente_id) REFERENCES clientes (id),
    FOREIGN KEY (servico_id) REFERENCES servicos (id)
);

-- Inserir clientes de exemplo para treino
INSERT INTO clientes (nome, telefone, cidade)
VALUES ('Ana Souza', '(61) 90000-0001', 'Cidade Ocidental');

INSERT INTO clientes (nome, telefone, cidade)
VALUES ('Carlos Lima', '(61) 90000-0002', 'Cidade Ocidental');

INSERT INTO clientes (nome, telefone, cidade)
VALUES ('Beatriz Rocha', '(61) 90000-0003', 'Cidade Ocidental');

-- Inserir servicos de exemplo para treino
INSERT INTO servicos (nome, valor)
VALUES ('Limpeza', 120);

INSERT INTO servicos (nome, valor)
VALUES ('Manutencao', 180);

INSERT INTO servicos (nome, valor)
VALUES ('Instalacao', 250);

-- Inserir atendimentos de exemplo para treino
INSERT INTO atendimentos (cliente_id, servico_id, data, status)
VALUES (1, 1, '2026-12-07', 'concluido');

INSERT INTO atendimentos (cliente_id, servico_id, data, status)
VALUES (1, 2, '2026-12-08', 'agendado');

INSERT INTO atendimentos (cliente_id, servico_id, data, status)
VALUES (2, 1, '2026-12-07', 'concluido');

INSERT INTO atendimentos (cliente_id, servico_id, data, status)
VALUES (3, 3, '2026-12-09', 'agendado');

INSERT INTO atendimentos (cliente_id, servico_id, data, status)
VALUES (2, 3, '2026-12-10', 'concluido');

-- Ver todos os atendimentos com nome do cliente e do servico
SELECT clientes.nome, servicos.nome, atendimentos.data, atendimentos.status
FROM atendimentos
JOIN clientes ON atendimentos.cliente_id = clientes.id
JOIN servicos ON atendimentos.servico_id = servicos.id;

-- Ver o total por cliente
SELECT clientes.nome, SUM(servicos.valor)
FROM atendimentos
JOIN clientes ON atendimentos.cliente_id = clientes.id
JOIN servicos ON atendimentos.servico_id = servicos.id
GROUP BY clientes.nome;

-- Ver o total por servico
SELECT servicos.nome, SUM(servicos.valor)
FROM atendimentos
JOIN servicos ON atendimentos.servico_id = servicos.id
GROUP BY servicos.nome;

-- Ver quantos atendimentos por status
SELECT status, COUNT(*) FROM atendimentos GROUP BY status;
