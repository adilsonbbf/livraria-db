-- Criação da tabela de produtos
CREATE TABLE produtos (
    id_produto INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    preco REAL NOT NULL,
    estoque INTEGER NOT NULL
);

-- Criação da tabela de pedidos
CREATE TABLE pedidos (
    id_pedido INTEGER PRIMARY KEY AUTOINCREMENT,
    id_produto INTEGER NOT NULL,
    quantidade INTEGER NOT NULL,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- Inserindo dados na tabela produtos
INSERT INTO produtos (nome, preco, estoque) VALUES
('Livro - Python para Iniciantes', 79.90, 10),
('Livro - Banco de Dados SQL', 89.90, 5),
('Livro - Git e Controle de Versão', 59.90, 8);

-- Inserindo dados na tabela pedidos
INSERT INTO pedidos (id_produto, quantidade, data_pedido) VALUES
(1, 2, '2025-08-10'),
(2, 1, '2025-08-11'),
(3, 3, '2025-08-12');
