-- 1. Criação do banco de dados de vestuário
DROP DATABASE IF EXISTS loja_vestuario_seg;
CREATE DATABASE loja_vestuario_seg;
USE loja_vestuario_seg;

-- 2. Tabela de produtos (peças de vestuário)
CREATE TABLE produto (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(60) NOT NULL,
  tamanho VARCHAR(5) NOT NULL,
  cor VARCHAR(20) NOT NULL,
  preco DECIMAL(7,2) NOT NULL,
  estoque INT NOT NULL
);

-- 3. Tabela de clientes (e-mail é dado pessoal sensível/LGPD)
CREATE TABLE cliente (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  cidade VARCHAR(40) NOT NULL
);

-- 4. Tabela de pedidos (relaciona cliente e peça de roupa)
CREATE TABLE pedido (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  produto_id INT NOT NULL,
  quantidade INT NOT NULL,
  status VARCHAR(20) NOT NULL,
  FOREIGN KEY (cliente_id) REFERENCES cliente(id),
  FOREIGN KEY (produto_id) REFERENCES produto(id)
);

USE loja_vestuario_seg;

-- Inserindo peças de vestuário
INSERT INTO produto (nome, tamanho, cor, preco, estoque) VALUES
  ('Camiseta Básica Algodão', 'M', 'Branca', 59.90, 35),
  ('Calça Jeans Slim', '42', 'Azul Escuro', 149.90, 20),
  ('Jaqueta Corta-Vento', 'G', 'Preta', 199.00, 10),
  ('Tênis Casual Urbano', '40', 'Cinza', 249.90, 15);

-- Inserindo clientes
INSERT INTO cliente (nome, email, cidade) VALUES
  ('Larissa Prado', 'larissa.prado@email.com', 'Recife'),
  ('Otávio Cunha', 'otavio.cunha@email.com', 'Curitiba'),
  ('Sabrina Melo', 'sabrina.melo@email.com', 'Belém');

-- Inserindo pedidos
INSERT INTO pedido (cliente_id, produto_id, quantidade, status) VALUES
  (1, 1, 2, 'Entregue'),
  (2, 3, 1, 'Pago'),
  (3, 2, 1, 'Pago'),
  (1, 4, 1, 'Novo');

-- Conferindo os dados inseridos
SELECT * FROM produto;
SELECT * FROM cliente;
SELECT * FROM pedido;

SELECT CURRENT_USER();

CREATE USER 'FPpHwk6B1wqGFtR.site_loja'@'%' IDENTIFIED BY 'Site@Vest2026';
CREATE USER 'FPpHwk6B1wqGFtR.suporte'@'%' IDENTIFIED BY 'Suporte@Vest2026';
CREATE USER 'FPpHwk6B1wqGFtR.financeiro'@'%' IDENTIFIED BY 'Financ@Vest2026';
CREATE USER 'FPpHwk6B1wqGFtR.financeiro1'@'%' IDENTIFIED BY 'Financ1@Vest2026';



USE loja_vestuario_seg;

-- 1. site_loja: vê roupas (SELECT) e registra pedidos (INSERT)
GRANT SELECT ON loja_vestuario_seg.produto TO 'FPpHwk6B1wqGFtR.site_loja'@'%';
GRANT INSERT ON loja_vestuario_seg.pedido TO 'FPpHwk6B1wqGFtR.site_loja'@'%';

-- 2. suporte: vê clientes (SELECT), vê pedidos (SELECT) e atualiza status (UPDATE)
GRANT SELECT ON loja_vestuario_seg.cliente TO 'FPpHwk6B1wqGFtR.suporte'@'%';
GRANT SELECT, UPDATE ON loja_vestuario_seg.pedido TO 'FPpHwk6B1wqGFtR.suporte'@'%';

-- 3. financeiro: apenas leitura (SELECT) em todas as tabelas (*)
GRANT SELECT ON loja_vestuario_seg.* TO 'FPpHwk6B1wqGFtR.financeiro'@'%';

-- Confirma as permissões aplicadas a cada um
SHOW GRANTS FOR 'FPpHwk6B1wqGFtR.site_loja'@'%';
SHOW GRANTS FOR 'FPpHwk6B1wqGFtR.suporte'@'%';
SHOW GRANTS FOR 'FPpHwk6B1wqGFtR.financeiro'@'%';



USE loja_vestuario_seg;
SELECT * FROM produto; -- Deve mostrar as roupas
INSERT INTO pedido (cliente_id, produto_id, quantidade, status) VALUES (2, 1, 1, 'Novo'); -- Deve funcionar

SELECT * FROM cliente; -- Erro: SELECT command denied

GRANT SELECT ON loja_vestuario_seg.* TO 'FPpHwk6B1wqGFtR.financeiro1'@'%';
FLUSH PRIVILEGES;

-- Confirma que você está conectado na conta de administrador
SELECT CURRENT_USER();

-- Mostra que você tem permissão total e administrativa
SHOW GRANTS FOR CURRENT_USER();

-- Mostra as restrições aplicadas aos outros integrantes (auditoria)
SHOW GRANTS FOR 'FPpHwk6B1wqGFtR.suporte'@'%';
SHOW GRANTS FOR 'FPpHwk6B1wqGFtR.financeiro1'@'%';
SHOW GRANTS FOR 'FPpHwk6B1wqGFtR.site_loja'@'%';




