-- ========================================
-- SCRIPT DE EXPORTAÇÃO DO BANCO DE DADOS
-- Data de Geração: 2025-12-09
-- ========================================
-- Este script contém o schema completo e todos os dados
-- do banco de dados da aplicação Supply Service
-- ========================================

-- Remover tabelas existentes se necessário
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS documents;
DROP TABLE IF EXISTS waste_timeline;
DROP TABLE IF EXISTS cdfs;
DROP TABLE IF EXISTS mtrs;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS collections;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users;

-- ========================================
-- CRIAÇÃO DAS TABELAS
-- ========================================

-- Tabela: users
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    full_name TEXT NOT NULL,
    company_id INTEGER,
    role TEXT NOT NULL,
    is_active BOOLEAN DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: companies
CREATE TABLE companies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cnpj TEXT NOT NULL UNIQUE,
    company_name TEXT NOT NULL,
    trade_name TEXT,
    address TEXT,
    city TEXT,
    state TEXT,
    postal_code TEXT,
    phone TEXT,
    email TEXT,
    is_active BOOLEAN DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: collections
CREATE TABLE collections (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    collection_number TEXT NOT NULL,
    scheduled_date DATETIME NOT NULL,
    completed_date DATETIME,
    status TEXT NOT NULL,
    waste_type TEXT NOT NULL,
    estimated_weight REAL,
    actual_weight REAL,
    driver_name TEXT,
    vehicle_plate TEXT,
    notes TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: invoices
CREATE TABLE invoices (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    invoice_number TEXT NOT NULL,
    invoice_date DATE NOT NULL,
    total_weight REAL,
    total_value REAL,
    pdf_url TEXT,
    status TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    boleto_url TEXT,
    boleto_second_copy_url TEXT
);

-- Tabela: mtrs
CREATE TABLE mtrs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    mtr_number TEXT NOT NULL,
    system TEXT NOT NULL,
    waste_type TEXT NOT NULL,
    destination_status TEXT,
    pdf_url TEXT,
    consultation_url TEXT,
    issue_date DATE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: cdfs
CREATE TABLE cdfs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    certificate_number TEXT NOT NULL,
    waste_type TEXT NOT NULL,
    destination_company TEXT NOT NULL,
    issue_date DATE NOT NULL,
    pdf_url TEXT,
    process_id INTEGER,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: waste_timeline
CREATE TABLE waste_timeline (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    collection_id INTEGER NOT NULL,
    stage TEXT NOT NULL,
    stage_date DATETIME NOT NULL,
    responsible TEXT,
    notes TEXT,
    attachments TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: documents
CREATE TABLE documents (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    document_type TEXT NOT NULL,
    document_name TEXT NOT NULL,
    file_url TEXT NOT NULL,
    expiration_date DATE,
    is_active BOOLEAN DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela: support_tickets
CREATE TABLE support_tickets (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    ticket_number TEXT NOT NULL,
    category TEXT NOT NULL,
    subject TEXT NOT NULL,
    message TEXT NOT NULL,
    status TEXT NOT NULL,
    priority TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- INSERÇÃO DE DADOS
-- ========================================

-- Dados: companies
INSERT INTO companies (id, cnpj, company_name, trade_name, address, city, state, postal_code, phone, email, is_active, created_at, updated_at) VALUES
(1, '12.345.678/0001-90', 'Indústria ABC Ltda', 'ABC Industrial', 'Av. Industrial, 1500', 'São Paulo', 'SP', '01234-567', '(11) 3456-7890', 'demo@supplyservice.com.br', 1, '2025-12-03 23:46:53', '2025-12-04 12:43:57');

-- Dados: collections
INSERT INTO collections (id, company_id, collection_number, scheduled_date, completed_date, status, waste_type, estimated_weight, actual_weight, driver_name, vehicle_plate, notes, created_at, updated_at) VALUES
(8, 1, 'COL-2024-001', '2024-11-20', '2024-11-20', 'completed', 'Resíduos Industriais Classe I', 500.0, 485.0, 'João Silva', 'ABC-1234', 'Coleta realizada sem intercorrências', '2025-11-24 12:43:57', '2025-11-24 12:43:57'),
(9, 1, 'COL-2024-002', '2024-12-07', NULL, 'scheduled', 'Resíduos Perigosos', 350.0, NULL, NULL, NULL, 'Aguardando confirmação do cliente', '2025-12-02 12:43:57', '2025-12-02 12:43:57'),
(10, 1, 'COL-2024-003', '2024-11-15', '2024-11-15', 'completed', 'Resíduos Recicláveis', 800.0, 825.0, 'Maria Santos', 'DEF-5678', 'Coleta realizada com pesagem superior ao estimado', '2025-11-19 12:43:57', '2025-11-19 12:43:57'),
(11, 1, 'COL-2024-004', '2024-12-11', NULL, 'scheduled', 'Óleo Lubrificante Usado', 200.0, NULL, NULL, NULL, NULL, '2025-12-03 12:43:57', '2025-12-03 12:43:57'),
(12, 1, 'COL-2024-005', '2024-11-25', '2024-11-25', 'completed', 'Resíduos Sólidos Urbanos', 280.0, 300.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-11-29 12:43:57', '2025-11-29 12:43:57'),
(13, 1, 'COL-2024-006', '2024-11-10', '2024-11-10', 'completed', 'Resíduos Classe II', 150.0, 145.0, 'Ana Costa', 'JKL-3456', 'Coleta emergencial', '2025-11-14 12:43:57', '2025-11-14 12:43:57'),
(14, 1, 'COL-2024-007', '2024-11-22', '2024-11-22', 'completed', 'Resíduos Químicos', 850.0, 820.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-11-26 12:43:57', '2025-11-26 12:43:57'),
(15, 1, 'COL-2025-001', '2025-12-02', '2025-12-02', 'completed', 'Resíduos Industriais Classe I', 450.0, 465.0, 'João Silva', 'ABC-1234', 'Coleta mensal programada', '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(16, 1, 'COL-2025-002', '2025-12-05', '2025-12-05', 'completed', 'Resíduos Recicláveis', 720.0, 735.0, 'Maria Santos', 'DEF-5678', 'Grande volume de papelão', '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(17, 1, 'COL-2025-003', '2025-11-28', '2025-11-28', 'completed', 'Resíduos Perigosos', 320.0, 315.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(18, 1, 'COL-2025-004', '2025-11-22', '2025-11-22', 'completed', 'Óleo Lubrificante Usado', 180.0, 195.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(19, 1, 'COL-2025-005', '2025-11-18', '2025-11-18', 'completed', 'Resíduos Químicos', 890.0, 910.0, 'Ana Costa', 'JKL-3456', 'Coleta especial', '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(20, 1, 'COL-2025-006', '2025-11-15', '2025-11-15', 'completed', 'Resíduos Sólidos Urbanos', 425.0, 440.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(21, 1, 'COL-2025-007', '2025-11-08', '2025-11-08', 'completed', 'Resíduos Classe II', 560.0, 575.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(22, 1, 'COL-2025-008', '2025-11-03', '2025-11-03', 'completed', 'Resíduos Industriais Classe I', 390.0, 405.0, 'Pedro Oliveira', 'GHI-9012', 'Coleta programada', '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(23, 1, 'COL-2025-009', '2025-10-25', '2025-10-25', 'completed', 'Resíduos Recicláveis', 680.0, 695.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(24, 1, 'COL-2025-010', '2025-10-18', '2025-10-18', 'completed', 'Resíduos Perigosos', 275.0, 285.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(25, 1, 'COL-2025-011', '2025-10-12', '2025-10-12', 'completed', 'Óleo Lubrificante Usado', 210.0, 220.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(26, 1, 'COL-2025-012', '2025-10-05', '2025-10-05', 'completed', 'Resíduos Químicos', 850.0, 870.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(27, 1, 'COL-2025-013', '2025-09-28', '2025-09-28', 'completed', 'Resíduos Sólidos Urbanos', 495.0, 510.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(28, 1, 'COL-2025-014', '2025-09-20', '2025-09-20', 'completed', 'Resíduos Classe II', 615.0, 630.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(29, 1, 'COL-2025-015', '2025-09-14', '2025-09-14', 'completed', 'Resíduos Industriais Classe I', 420.0, 435.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:44:40', '2025-12-07 12:44:40'),
(30, 1, 'COL-2025-016', '2025-08-30', '2025-08-30', 'completed', 'Resíduos Recicláveis', 740.0, 755.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(31, 1, 'COL-2025-017', '2025-08-22', '2025-08-22', 'completed', 'Resíduos Perigosos', 305.0, 320.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(32, 1, 'COL-2025-018', '2025-08-15', '2025-08-15', 'completed', 'Óleo Lubrificante Usado', 190.0, 200.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(33, 1, 'COL-2025-019', '2025-08-08', '2025-08-08', 'completed', 'Resíduos Químicos', 920.0, 940.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(34, 1, 'COL-2025-020', '2025-07-28', '2025-07-28', 'completed', 'Resíduos Sólidos Urbanos', 380.0, 395.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(35, 1, 'COL-2025-021', '2025-07-20', '2025-07-20', 'completed', 'Resíduos Classe II', 580.0, 595.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(36, 1, 'COL-2025-022', '2025-07-12', '2025-07-12', 'completed', 'Resíduos Industriais Classe I', 445.0, 460.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(37, 1, 'COL-2025-023', '2025-07-05', '2025-07-05', 'completed', 'Resíduos Recicláveis', 695.0, 710.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(38, 1, 'COL-2025-024', '2025-06-25', '2025-06-25', 'completed', 'Resíduos Perigosos', 290.0, 305.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(39, 1, 'COL-2025-025', '2025-06-18', '2025-06-18', 'completed', 'Óleo Lubrificante Usado', 175.0, 185.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(40, 1, 'COL-2025-026', '2025-06-10', '2025-06-10', 'completed', 'Resíduos Químicos', 875.0, 895.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(41, 1, 'COL-2025-027', '2025-06-03', '2025-06-03', 'completed', 'Resíduos Sólidos Urbanos', 410.0, 425.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(42, 1, 'COL-2025-028', '2025-05-28', '2025-05-28', 'completed', 'Resíduos Classe II', 535.0, 550.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(43, 1, 'COL-2025-029', '2025-05-20', '2025-05-20', 'completed', 'Resíduos Industriais Classe I', 470.0, 485.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(44, 1, 'COL-2025-030', '2025-05-12', '2025-05-12', 'completed', 'Resíduos Recicláveis', 765.0, 780.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:44:51', '2025-12-07 12:44:51'),
(45, 1, 'COL-2025-031', '2025-05-05', '2025-05-05', 'completed', 'Resíduos Perigosos', 325.0, 340.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(46, 1, 'COL-2025-032', '2025-04-28', '2025-04-28', 'completed', 'Óleo Lubrificante Usado', 165.0, 175.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(47, 1, 'COL-2025-033', '2025-04-20', '2025-04-20', 'completed', 'Resíduos Químicos', 805.0, 825.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(48, 1, 'COL-2025-034', '2025-04-12', '2025-04-12', 'completed', 'Resíduos Sólidos Urbanos', 455.0, 470.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(49, 1, 'COL-2025-035', '2025-04-05', '2025-04-05', 'completed', 'Resíduos Classe II', 590.0, 605.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(50, 1, 'COL-2025-036', '2025-03-28', '2025-03-28', 'completed', 'Resíduos Industriais Classe I', 495.0, 510.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(51, 1, 'COL-2025-037', '2025-03-20', '2025-03-20', 'completed', 'Resíduos Recicláveis', 715.0, 730.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(52, 1, 'COL-2025-038', '2025-03-12', '2025-03-12', 'completed', 'Resíduos Perigosos', 295.0, 310.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(53, 1, 'COL-2025-039', '2025-03-05', '2025-03-05', 'completed', 'Óleo Lubrificante Usado', 185.0, 195.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(54, 1, 'COL-2025-040', '2025-02-25', '2025-02-25', 'completed', 'Resíduos Químicos', 845.0, 865.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(55, 1, 'COL-2025-041', '2025-02-18', '2025-02-18', 'completed', 'Resíduos Sólidos Urbanos', 430.0, 445.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(56, 1, 'COL-2025-042', '2025-02-10', '2025-02-10', 'completed', 'Resíduos Classe II', 565.0, 580.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(57, 1, 'COL-2025-043', '2025-02-03', '2025-02-03', 'completed', 'Resíduos Industriais Classe I', 480.0, 495.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(58, 1, 'COL-2025-044', '2025-01-28', '2025-01-28', 'completed', 'Resíduos Recicláveis', 790.0, 805.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(59, 1, 'COL-2025-045', '2025-01-20', '2025-01-20', 'completed', 'Resíduos Perigosos', 310.0, 325.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(60, 1, 'COL-2025-046', '2025-01-12', '2025-01-12', 'completed', 'Óleo Lubrificante Usado', 170.0, 180.0, 'João Silva', 'ABC-1234', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(61, 1, 'COL-2025-047', '2025-01-05', '2025-01-05', 'completed', 'Resíduos Químicos', 825.0, 845.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-07 12:45:03', '2025-12-07 12:45:03'),
(62, 1, 'COL-2025-001', '2025-12-02', '2025-12-02', 'completed', 'Resíduos Recicláveis', 650.0, 665.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(63, 1, 'COL-2025-002', '2025-12-05', '2025-12-05', 'completed', 'Resíduos Recicláveis', 720.0, 735.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(64, 1, 'COL-2025-003', '2025-11-04', '2025-11-04', 'completed', 'Resíduos Industriais Classe I', 450.0, 465.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(65, 1, 'COL-2025-004', '2025-11-12', '2025-11-12', 'completed', 'Resíduos Químicos', 880.0, 895.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(66, 1, 'COL-2025-005', '2025-11-18', '2025-11-18', 'completed', 'Óleo Lubrificante Usado', 220.0, 235.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(67, 1, 'COL-2025-006', '2025-11-25', '2025-11-25', 'completed', 'Resíduos Perigosos', 310.0, 325.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(68, 1, 'COL-2025-007', '2025-10-03', '2025-10-03', 'completed', 'Resíduos Recicláveis', 780.0, 795.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(69, 1, 'COL-2025-008', '2025-10-10', '2025-10-10', 'completed', 'Resíduos Industriais Classe I', 530.0, 545.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(70, 1, 'COL-2025-009', '2025-10-17', '2025-10-17', 'completed', 'Resíduos Químicos', 920.0, 935.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(71, 1, 'COL-2025-010', '2025-10-24', '2025-10-24', 'completed', 'Óleo Lubrificante Usado', 175.0, 190.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(72, 1, 'COL-2025-011', '2025-09-05', '2025-09-05', 'completed', 'Resíduos Recicláveis', 690.0, 705.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(73, 1, 'COL-2025-012', '2025-09-12', '2025-09-12', 'completed', 'Resíduos Perigosos', 380.0, 395.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(74, 1, 'COL-2025-013', '2025-09-19', '2025-09-19', 'completed', 'Resíduos Industriais Classe I', 490.0, 505.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(75, 1, 'COL-2025-014', '2025-09-26', '2025-09-26', 'completed', 'Resíduos Químicos', 850.0, 865.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(76, 1, 'COL-2025-015', '2025-08-06', '2025-08-06', 'completed', 'Resíduos Recicláveis', 750.0, 765.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(77, 1, 'COL-2025-016', '2025-08-13', '2025-08-13', 'completed', 'Óleo Lubrificante Usado', 195.0, 210.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(78, 1, 'COL-2025-017', '2025-08-20', '2025-08-20', 'completed', 'Resíduos Perigosos', 340.0, 355.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(79, 1, 'COL-2025-018', '2025-08-27', '2025-08-27', 'completed', 'Resíduos Industriais Classe I', 560.0, 575.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(80, 1, 'COL-2025-019', '2025-07-02', '2025-07-02', 'completed', 'Resíduos Químicos', 890.0, 905.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(81, 1, 'COL-2025-020', '2025-07-09', '2025-07-09', 'completed', 'Resíduos Recicláveis', 810.0, 825.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(82, 1, 'COL-2025-021', '2025-07-16', '2025-07-16', 'completed', 'Óleo Lubrificante Usado', 160.0, 175.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(83, 1, 'COL-2025-022', '2025-07-23', '2025-07-23', 'completed', 'Resíduos Perigosos', 295.0, 310.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(84, 1, 'COL-2025-023', '2025-07-30', '2025-07-30', 'completed', 'Resíduos Industriais Classe I', 475.0, 490.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(85, 1, 'COL-2025-024', '2025-06-04', '2025-06-04', 'completed', 'Resíduos Recicláveis', 730.0, 745.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(86, 1, 'COL-2025-025', '2025-06-11', '2025-06-11', 'completed', 'Resíduos Químicos', 835.0, 850.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(87, 1, 'COL-2025-026', '2025-06-18', '2025-06-18', 'completed', 'Óleo Lubrificante Usado', 185.0, 200.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(88, 1, 'COL-2025-027', '2025-06-25', '2025-06-25', 'completed', 'Resíduos Perigosos', 355.0, 370.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(89, 1, 'COL-2025-028', '2025-05-07', '2025-05-07', 'completed', 'Resíduos Industriais Classe I', 520.0, 535.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(90, 1, 'COL-2025-029', '2025-05-14', '2025-05-14', 'completed', 'Resíduos Recicláveis', 790.0, 805.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(91, 1, 'COL-2025-030', '2025-05-21', '2025-05-21', 'completed', 'Resíduos Químicos', 865.0, 880.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(92, 1, 'COL-2025-031', '2025-05-28', '2025-05-28', 'completed', 'Óleo Lubrificante Usado', 170.0, 185.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(93, 1, 'COL-2025-032', '2025-04-03', '2025-04-03', 'completed', 'Resíduos Perigosos', 320.0, 335.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(94, 1, 'COL-2025-033', '2025-04-10', '2025-04-10', 'completed', 'Resíduos Industriais Classe I', 465.0, 480.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(95, 1, 'COL-2025-034', '2025-04-17', '2025-04-17', 'completed', 'Resíduos Recicláveis', 705.0, 720.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(96, 1, 'COL-2025-035', '2025-04-24', '2025-04-24', 'completed', 'Resíduos Químicos', 825.0, 840.0, 'Pedro Oliveira', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(97, 1, 'COL-2025-036', '2025-03-06', '2025-03-06', 'completed', 'Óleo Lubrificante Usado', 155.0, 170.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(98, 1, 'COL-2025-037', '2025-03-13', '2025-03-13', 'completed', 'Resíduos Perigosos', 285.0, 300.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(99, 1, 'COL-2025-038', '2025-03-20', '2025-03-20', 'completed', 'Resíduos Industriais Classe I', 435.0, 450.0, 'Carlos Mendes', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(100, 1, 'COL-2025-039', '2025-03-27', '2025-03-27', 'completed', 'Resíduos Recicláveis', 760.0, 775.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(101, 1, 'COL-2025-040', '2025-02-03', '2025-02-03', 'completed', 'Resíduos Industriais Classe I', 480.0, 495.0, 'Pedro Oliveira', 'GHI-9012', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(102, 1, 'COL-2025-041', '2025-02-10', '2025-02-10', 'completed', 'Resíduos Químicos', 810.0, 825.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(103, 1, 'COL-2025-042', '2025-02-17', '2025-02-17', 'completed', 'Óleo Lubrificante Usado', 165.0, 180.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(104, 1, 'COL-2025-043', '2025-02-24', '2025-02-24', 'completed', 'Resíduos Perigosos', 305.0, 320.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(105, 1, 'COL-2025-044', '2025-01-05', '2025-01-05', 'completed', 'Resíduos Recicláveis', 790.0, 805.0, 'Carlos Mendes', 'MNO-7890', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(106, 1, 'COL-2025-045', '2025-01-12', '2025-01-12', 'completed', 'Resíduos Perigosos', 310.0, 325.0, 'João Silva', 'ABC-1234', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(107, 1, 'COL-2025-046', '2025-01-20', '2025-01-20', 'completed', 'Óleo Lubrificante Usado', 170.0, 180.0, 'Maria Santos', 'DEF-5678', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(108, 1, 'COL-2025-047', '2025-01-28', '2025-01-28', 'completed', 'Resíduos Químicos', 825.0, 845.0, 'Ana Costa', 'JKL-3456', NULL, '2025-12-09 10:04:49', '2025-12-09 10:04:49');

-- Dados: invoices
INSERT INTO invoices (id, company_id, invoice_number, invoice_date, total_weight, total_value, pdf_url, status, boleto_url, boleto_second_copy_url, created_at, updated_at) VALUES
(7, 1, 'NF-2024-12-001', '2024-12-01', 485.0, 1250.5, 'https://example.com/nf-001.pdf', 'paid', 'https://example.com/boleto-001.pdf', 'https://example.com/boleto-001-2via.pdf', '2025-11-24 12:43:57', '2025-11-24 12:43:57'),
(8, 1, 'NF-2024-11-003', '2024-11-25', 825.0, 1980.75, 'https://example.com/nf-003.pdf', 'paid', 'https://example.com/boleto-003.pdf', 'https://example.com/boleto-003-2via.pdf', '2025-11-19 12:43:57', '2025-11-19 12:43:57'),
(9, 1, 'NF-2024-12-002', '2024-12-05', 300.0, 890.0, NULL, 'pending', 'https://example.com/boleto-002.pdf', 'https://example.com/boleto-002-2via.pdf', '2025-11-29 12:43:57', '2025-11-29 12:43:57'),
(10, 1, 'NF-2024-0004', '2024-11-20', 145.0, 2500.0, 'https://example.com/nf-004.pdf', 'paid', 'https://example.com/boleto-004.pdf', 'https://example.com/boleto-004-2via.pdf', '2025-11-14 12:43:57', '2025-11-14 12:43:57'),
(11, 1, 'NF-2024-0005', '2024-11-30', 820.0, 5200.0, 'https://example.com/nf-005.pdf', 'pending', 'https://example.com/boleto-005.pdf', 'https://example.com/boleto-005-2via.pdf', '2025-11-26 12:43:57', '2025-11-26 12:43:57'),
(12, 1, 'NF-2024-0006', '2024-10-15', 650.0, 3800.0, 'https://example.com/nf-006.pdf', 'paid', 'https://example.com/boleto-006.pdf', 'https://example.com/boleto-006-2via.pdf', '2025-10-15 12:43:57', '2025-10-15 12:43:57');

-- Dados: mtrs
INSERT INTO mtrs (id, company_id, mtr_number, system, waste_type, destination_status, pdf_url, consultation_url, issue_date, created_at, updated_at) VALUES
(6, 1, 'MTR-SP-2024-000001', 'SIGOR', 'Resíduos Industriais Classe I', 'Destinado', 'https://example.com/mtr-001.pdf', 'https://sigor.mma.gov.br/consulta?id=000001', '2024-11-20', '2025-11-24 12:43:57', '2025-11-24 12:43:57'),
(7, 1, 'MTR-BR-2024-000234', 'SINIR', 'Resíduos Perigosos', 'Em Trânsito', 'https://example.com/mtr-002.pdf', 'https://sinir.gov.br/consulta?id=000234', '2024-11-25', '2025-11-27 12:43:57', '2025-11-27 12:43:57'),
(8, 1, 'MTR-SP-2024-000002', 'SIGOR', 'Resíduos Recicláveis', 'Destinado', 'https://example.com/mtr-003.pdf', 'https://sigor.mma.gov.br/consulta?id=000002', '2024-11-15', '2025-11-19 12:43:57', '2025-11-19 12:43:57'),
(9, 1, 'MTR-BR-2024-000235', 'SINIR', 'Óleo Lubrificante Usado', 'Destinado', 'https://example.com/mtr-004.pdf', 'https://sinir.gov.br/consulta?id=000235', '2024-11-28', '2025-11-29 12:43:57', '2025-11-29 12:43:57'),
(10, 1, 'MTR-SP-2024-000003', 'SIGOR', 'Resíduos Químicos', 'Destinado', 'https://example.com/mtr-005.pdf', 'https://sigor.mma.gov.br/consulta?id=000003', '2024-11-30', '2025-12-01 12:43:57', '2025-12-01 12:43:57');

-- Dados: cdfs
INSERT INTO cdfs (id, company_id, certificate_number, waste_type, destination_company, issue_date, pdf_url, process_id, created_at, updated_at) VALUES
(6, 1, 'CDF-2024-0001', 'Resíduos Industriais Classe I', 'Química Industrial Supply Ltda', '2024-11-22', 'https://example.com/cdf-001.pdf', NULL, '2025-11-26 12:43:57', '2025-11-26 12:43:57'),
(7, 1, 'CDF-2024-0002', 'Resíduos Recicláveis', 'EcoRecicla Ambiental S.A.', '2024-11-18', 'https://example.com/cdf-002.pdf', NULL, '2025-11-22 12:43:57', '2025-11-22 12:43:57'),
(8, 1, 'CDF-2024-0003', 'Óleo Lubrificante Usado', 'ReÓleo Tratamento Ltda', '2024-12-01', 'https://example.com/cdf-003.pdf', NULL, '2025-12-02 12:43:57', '2025-12-02 12:43:57'),
(9, 1, 'CDF-2024-0004', 'Resíduos Classe II', 'Supply Destinação Final Ltda', '2024-11-25', 'https://example.com/cdf-004.pdf', NULL, '2025-11-28 12:43:57', '2025-11-28 12:43:57'),
(10, 1, 'CDF-2024-0005', 'Resíduos Químicos', 'Química Industrial Supply Ltda', '2024-12-03', 'https://example.com/cdf-005.pdf', NULL, '2025-12-03 12:43:57', '2025-12-03 12:43:57');

-- Dados: waste_timeline (amostra - devido ao volume)
INSERT INTO waste_timeline (id, collection_id, stage, stage_date, responsible, notes, attachments, created_at, updated_at) VALUES
(1, 1, 'Coleta Realizada', '2024-12-01 10:30:00', 'João Silva', 'Coleta realizada no horário agendado', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(2, 1, 'Entrada no Pátio', '2024-12-01 11:00:00', 'Sistema Automático', 'Entrada registrada com sucesso', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(3, 1, 'Pesagem 1', '2024-12-01 11:15:00', 'Maria Oliveira', 'Peso bruto: 485kg', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(4, 1, 'Classificação', '2024-12-01 12:00:00', 'Pedro Costa', 'Resíduo classificado como Classe II A', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(5, 1, 'Segregação', '2024-12-01 14:00:00', 'Equipe Operacional', 'Material segregado e preparado', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(6, 1, 'Pesagem 2', '2024-12-01 14:30:00', 'Maria Oliveira', 'Peso líquido: 480kg', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(7, 1, 'Processamento Interno', '2024-12-02 09:00:00', 'Equipe Técnica', 'Processamento concluído', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(8, 1, 'Embarque para Destinador', '2024-12-03 08:00:00', 'Carlos Transportes', 'Material embarcado com destino ao reciclador', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05'),
(9, 1, 'Emissão do CDF', '2024-12-04 10:00:00', 'Setor Ambiental', 'CDF emitido e disponível', NULL, '2025-12-03 23:47:05', '2025-12-03 23:47:05');

-- Dados: documents
INSERT INTO documents (id, document_type, document_name, file_url, expiration_date, is_active, created_at, updated_at) VALUES
(1, 'license', 'Licença Ambiental LA-123456/2024', 'https://supplynet.com.br/supply/licencas/arquivos/LA_123456_2024.pdf', '2025-12-31', 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(2, 'license', 'CADRI - Certificado SP', 'https://supplynet.com.br/supply/licencas/arquivos/CADRI_SP.pdf', '2026-06-30', 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(3, 'certification', 'ISO 14001:2015', 'https://supplynet.com.br/supply/licencas/arquivos/ISO_14001.pdf', '2025-10-15', 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(4, 'certification', 'Certificado IBAMA', 'https://supplynet.com.br/supply/licencas/arquivos/IBAMA_Cert.pdf', '2025-08-20', 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(5, 'safety', 'PPRA - Programa de Prevenção', 'https://supplynet.com.br/supply/licencas/arquivos/PPRA_2024.pdf', '2025-12-31', 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(6, 'policy', 'Política de Qualidade Ambiental', 'https://supplynet.com.br/supply/licencas/arquivos/Politica_Qualidade.pdf', NULL, 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(7, 'manual', 'Manual de Operações', 'https://supplynet.com.br/supply/licencas/arquivos/Manual_Operacoes.pdf', NULL, 1, '2025-12-04 12:53:28', '2025-12-04 12:53:28'),
(12, 'license', 'Alvará Supply', 'https://supplynet.com.br/supply/licencas/arquivos/ALVARA_SUPPLY_8140827.pdf', '2025-08-31', 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(13, 'license', 'ANP Coletor Autorização', 'https://supplynet.com.br/supply/licencas/arquivos/ANP_Coletor_167_2014.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(14, 'license', 'ANP Produtor Autorização', 'https://supplynet.com.br/supply/licencas/arquivos/ANP_Produtor_127_2014.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(15, 'license', 'ANP Rerrefinador Autorização', 'https://supplynet.com.br/supply/licencas/arquivos/ANP_Rerrefinador_58_2014.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(16, 'certification', 'ANTT RNTRC Certificado', 'https://supplynet.com.br/supply/licencas/arquivos/ANTT_RNTRC_Certificado.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(17, 'license', 'ART Supply', 'https://supplynet.com.br/supply/licencas/arquivos/ART_SUPPLY_31_03_2025.pdf', '2025-03-31', 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(18, 'safety', 'AVCB', 'https://supplynet.com.br/supply/licencas/arquivos/AVCB_689590_20_02_2027.pdf', '2027-02-20', 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(19, 'other', 'Cartão CNPJ', 'https://supplynet.com.br/supply/licencas/arquivos/Cartao_CNPJ.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(20, 'certification', 'Certificado ISO 14001', 'https://supplynet.com.br/supply/licencas/arquivos/Certificado_ISO_14001.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(21, 'license', 'IBAMA Supply', 'https://supplynet.com.br/supply/licencas/arquivos/IBAMA_Supply.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(22, 'license', 'IBAMA Supply Interestadual', 'https://supplynet.com.br/supply/licencas/arquivos/IBAMA_Supply_Interestadual.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(23, 'license', 'IBAMA Supply AIDA', 'https://supplynet.com.br/supply/licencas/arquivos/IBAMA_Supply_AIDA_20_01_2025.pdf', '2025-01-20', 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(24, 'license', 'Licença de Operação', 'https://supplynet.com.br/supply/licencas/arquivos/lo.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(25, 'license', 'Certificado de Licença da Polícia Federal', 'https://supplynet.com.br/supply/licencas/arquivos/PQ_DPF_Certificado_Licenca.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(26, 'license', 'Certificado de Licença da Polícia do Exército', 'https://supplynet.com.br/supply/licencas/arquivos/PQ_Exercito_02_07_2026.pdf', '2026-07-02', 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(27, 'license', 'Certificado Polícia Civil - Alvará Produtos Controlados', 'https://supplynet.com.br/supply/licencas/arquivos/PQ_Policia_Civil_Alvara_Produtos_Controlados.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(28, 'license', 'SIGOR', 'https://supplynet.com.br/supply/licencas/arquivos/SIGOR.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(29, 'safety', 'PCMSO', 'https://supplynet.com.br/supply/licencas/arquivos/PCMSO.pdf', NULL, 1, '2025-12-04 11:12:26', '2025-12-04 11:12:26'),
(30, 'license', 'Licença de Operação Ambiental', 'https://supplynet.com.br/supply/licencas/', '2026-06-30', 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(31, 'license', 'Licença de Transporte de Resíduos', 'https://supplynet.com.br/supply/licencas/', '2026-08-15', 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(32, 'certificate', 'Certificado ISO 14001', 'https://supplynet.com.br/supply/licencas/', '2026-12-31', 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(33, 'certificate', 'Certificado de Destinação Final', 'https://supplynet.com.br/supply/licencas/', NULL, 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(34, 'policy', 'Política de Gestão Ambiental', 'https://supplynet.com.br/supply/licencas/', NULL, 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(35, 'policy', 'Política de Saúde e Segurança', 'https://supplynet.com.br/supply/licencas/', NULL, 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(36, 'certificate', 'Alvará de Funcionamento', 'https://supplynet.com.br/supply/licencas/', '2026-03-31', 1, '2025-12-09 10:04:49', '2025-12-09 10:04:49');

-- Dados: support_tickets
INSERT INTO support_tickets (id, company_id, user_id, ticket_number, category, subject, message, status, priority, created_at, updated_at) VALUES
(1, 1, 0, 'TKT-2024-001', 'operational', 'Dúvida sobre agendamento de coleta', 'Gostaria de agendar uma coleta especial para resíduos eletrônicos', 'resolved', 'medium', '2025-11-29 10:52:24', '2025-12-02 10:52:24'),
(2, 1, 0, 'TKT-2024-002', 'financial', 'Solicitação de segunda via de nota fiscal', 'Preciso da segunda via da NF-2024-003', 'closed', 'low', '2025-11-24 10:52:24', '2025-11-26 10:52:24'),
(3, 1, 0, 'TKT-2024-003', 'environmental', 'Dúvida sobre classificação de resíduo', 'Como classificar resíduo de embalagens plásticas contaminadas?', 'in_progress', 'high', '2025-12-02 10:52:24', '2025-12-03 10:52:24'),
(4, 1, 0, 'TKT-001', 'operational', 'Solicitação de coleta emergencial', 'Precisamos agendar uma coleta emergencial de resíduos químicos para amanhã.', 'open', 'high', '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(5, 1, 0, 'TKT-002', 'financial', 'Dúvida sobre fatura do mês anterior', 'Gostaria de entender melhor os valores cobrados na última fatura.', 'in_progress', 'medium', '2025-12-09 10:04:49', '2025-12-09 10:04:49'),
(6, 1, 0, 'TKT-003', 'environmental', 'Informações sobre reciclagem', 'Quais tipos de materiais podemos reciclar através do serviço?', 'resolved', 'low', '2025-12-09 10:04:49', '2025-12-09 10:04:49');

-- ========================================
-- FIM DO SCRIPT
-- ========================================
-- Este script foi gerado automaticamente
-- Para usar: sqlite3 database.db < database_export.sql
-- ========================================
