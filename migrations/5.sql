
-- Insert demo company if not exists
INSERT OR IGNORE INTO companies (id, cnpj, company_name, trade_name, address, city, state, postal_code, phone, email, is_active, created_at, updated_at)
VALUES (1, '12.345.678/0001-90', 'Indústria ABC Ltda', 'ABC Indústria', 'Rua das Indústrias, 1000', 'São Paulo', 'SP', '01234-567', '(11) 3456-7890', 'contato@industriaabc.com.br', 1, datetime('now'), datetime('now'));

-- Insert collections for 2025 (spread throughout the year)
INSERT INTO collections (company_id, collection_number, scheduled_date, completed_date, status, waste_type, estimated_weight, actual_weight, driver_name, vehicle_plate, created_at, updated_at)
VALUES 
-- December 2025
(1, 'COL-2025-001', '2025-12-02', '2025-12-02', 'completed', 'Resíduos Recicláveis', 650, 665, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-002', '2025-12-05', '2025-12-05', 'completed', 'Resíduos Recicláveis', 720, 735, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
-- November 2025
(1, 'COL-2025-003', '2025-11-04', '2025-11-04', 'completed', 'Resíduos Industriais Classe I', 450, 465, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-004', '2025-11-12', '2025-11-12', 'completed', 'Resíduos Químicos', 880, 895, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
(1, 'COL-2025-005', '2025-11-18', '2025-11-18', 'completed', 'Óleo Lubrificante Usado', 220, 235, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
(1, 'COL-2025-006', '2025-11-25', '2025-11-25', 'completed', 'Resíduos Perigosos', 310, 325, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
-- October 2025
(1, 'COL-2025-007', '2025-10-03', '2025-10-03', 'completed', 'Resíduos Recicláveis', 780, 795, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-008', '2025-10-10', '2025-10-10', 'completed', 'Resíduos Industriais Classe I', 530, 545, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-009', '2025-10-17', '2025-10-17', 'completed', 'Resíduos Químicos', 920, 935, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
(1, 'COL-2025-010', '2025-10-24', '2025-10-24', 'completed', 'Óleo Lubrificante Usado', 175, 190, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
-- September 2025
(1, 'COL-2025-011', '2025-09-05', '2025-09-05', 'completed', 'Resíduos Recicláveis', 690, 705, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-012', '2025-09-12', '2025-09-12', 'completed', 'Resíduos Perigosos', 380, 395, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-013', '2025-09-19', '2025-09-19', 'completed', 'Resíduos Industriais Classe I', 490, 505, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-014', '2025-09-26', '2025-09-26', 'completed', 'Resíduos Químicos', 850, 865, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
-- August 2025
(1, 'COL-2025-015', '2025-08-06', '2025-08-06', 'completed', 'Resíduos Recicláveis', 750, 765, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
(1, 'COL-2025-016', '2025-08-13', '2025-08-13', 'completed', 'Óleo Lubrificante Usado', 195, 210, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-017', '2025-08-20', '2025-08-20', 'completed', 'Resíduos Perigosos', 340, 355, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-018', '2025-08-27', '2025-08-27', 'completed', 'Resíduos Industriais Classe I', 560, 575, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
-- July 2025
(1, 'COL-2025-019', '2025-07-02', '2025-07-02', 'completed', 'Resíduos Químicos', 890, 905, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
(1, 'COL-2025-020', '2025-07-09', '2025-07-09', 'completed', 'Resíduos Recicláveis', 810, 825, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
(1, 'COL-2025-021', '2025-07-16', '2025-07-16', 'completed', 'Óleo Lubrificante Usado', 160, 175, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-022', '2025-07-23', '2025-07-23', 'completed', 'Resíduos Perigosos', 295, 310, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-023', '2025-07-30', '2025-07-30', 'completed', 'Resíduos Industriais Classe I', 475, 490, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
-- June 2025
(1, 'COL-2025-024', '2025-06-04', '2025-06-04', 'completed', 'Resíduos Recicláveis', 730, 745, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
(1, 'COL-2025-025', '2025-06-11', '2025-06-11', 'completed', 'Resíduos Químicos', 835, 850, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
(1, 'COL-2025-026', '2025-06-18', '2025-06-18', 'completed', 'Óleo Lubrificante Usado', 185, 200, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-027', '2025-06-25', '2025-06-25', 'completed', 'Resíduos Perigosos', 355, 370, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
-- May 2025
(1, 'COL-2025-028', '2025-05-07', '2025-05-07', 'completed', 'Resíduos Industriais Classe I', 520, 535, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-029', '2025-05-14', '2025-05-14', 'completed', 'Resíduos Recicláveis', 790, 805, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
(1, 'COL-2025-030', '2025-05-21', '2025-05-21', 'completed', 'Resíduos Químicos', 865, 880, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
(1, 'COL-2025-031', '2025-05-28', '2025-05-28', 'completed', 'Óleo Lubrificante Usado', 170, 185, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
-- April 2025
(1, 'COL-2025-032', '2025-04-03', '2025-04-03', 'completed', 'Resíduos Perigosos', 320, 335, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-033', '2025-04-10', '2025-04-10', 'completed', 'Resíduos Industriais Classe I', 465, 480, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-034', '2025-04-17', '2025-04-17', 'completed', 'Resíduos Recicláveis', 705, 720, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
(1, 'COL-2025-035', '2025-04-24', '2025-04-24', 'completed', 'Resíduos Químicos', 825, 840, 'Pedro Oliveira', 'MNO-7890', datetime('now'), datetime('now')),
-- March 2025
(1, 'COL-2025-036', '2025-03-06', '2025-03-06', 'completed', 'Óleo Lubrificante Usado', 155, 170, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-037', '2025-03-13', '2025-03-13', 'completed', 'Resíduos Perigosos', 285, 300, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-038', '2025-03-20', '2025-03-20', 'completed', 'Resíduos Industriais Classe I', 435, 450, 'Carlos Mendes', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-039', '2025-03-27', '2025-03-27', 'completed', 'Resíduos Recicláveis', 760, 775, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
-- February 2025
(1, 'COL-2025-040', '2025-02-03', '2025-02-03', 'completed', 'Resíduos Industriais Classe I', 480, 495, 'Pedro Oliveira', 'GHI-9012', datetime('now'), datetime('now')),
(1, 'COL-2025-041', '2025-02-10', '2025-02-10', 'completed', 'Resíduos Químicos', 810, 825, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-042', '2025-02-17', '2025-02-17', 'completed', 'Óleo Lubrificante Usado', 165, 180, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-043', '2025-02-24', '2025-02-24', 'completed', 'Resíduos Perigosos', 305, 320, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now')),
-- January 2025
(1, 'COL-2025-044', '2025-01-05', '2025-01-05', 'completed', 'Resíduos Recicláveis', 790, 805, 'Carlos Mendes', 'MNO-7890', datetime('now'), datetime('now')),
(1, 'COL-2025-045', '2025-01-12', '2025-01-12', 'completed', 'Resíduos Perigosos', 310, 325, 'João Silva', 'ABC-1234', datetime('now'), datetime('now')),
(1, 'COL-2025-046', '2025-01-20', '2025-01-20', 'completed', 'Óleo Lubrificante Usado', 170, 180, 'Maria Santos', 'DEF-5678', datetime('now'), datetime('now')),
(1, 'COL-2025-047', '2025-01-28', '2025-01-28', 'completed', 'Resíduos Químicos', 825, 845, 'Ana Costa', 'JKL-3456', datetime('now'), datetime('now'));

-- Insert demo documents
INSERT INTO documents (document_type, document_name, file_url, expiration_date, is_active, created_at, updated_at)
VALUES 
('license', 'Licença de Operação Ambiental', 'https://supplynet.com.br/supply/licencas/', '2026-06-30', 1, datetime('now'), datetime('now')),
('license', 'Licença de Transporte de Resíduos', 'https://supplynet.com.br/supply/licencas/', '2026-08-15', 1, datetime('now'), datetime('now')),
('certificate', 'Certificado ISO 14001', 'https://supplynet.com.br/supply/licencas/', '2026-12-31', 1, datetime('now'), datetime('now')),
('certificate', 'Certificado de Destinação Final', 'https://supplynet.com.br/supply/licencas/', null, 1, datetime('now'), datetime('now')),
('policy', 'Política de Gestão Ambiental', 'https://supplynet.com.br/supply/licencas/', null, 1, datetime('now'), datetime('now')),
('policy', 'Política de Saúde e Segurança', 'https://supplynet.com.br/supply/licencas/', null, 1, datetime('now'), datetime('now')),
('certificate', 'Alvará de Funcionamento', 'https://supplynet.com.br/supply/licencas/', '2026-03-31', 1, datetime('now'), datetime('now'));

-- Insert demo support tickets
INSERT INTO support_tickets (company_id, user_id, ticket_number, category, subject, message, status, priority, created_at, updated_at)
VALUES 
(1, 0, 'TKT-001', 'operational', 'Solicitação de coleta emergencial', 'Precisamos agendar uma coleta emergencial de resíduos químicos para amanhã.', 'open', 'high', datetime('now'), datetime('now')),
(1, 0, 'TKT-002', 'financial', 'Dúvida sobre fatura do mês anterior', 'Gostaria de entender melhor os valores cobrados na última fatura.', 'in_progress', 'medium', datetime('now'), datetime('now')),
(1, 0, 'TKT-003', 'environmental', 'Informações sobre reciclagem', 'Quais tipos de materiais podemos reciclar através do serviço?', 'resolved', 'low', datetime('now'), datetime('now'));
