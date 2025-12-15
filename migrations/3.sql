
-- Update demo company with correct information
UPDATE companies 
SET company_name = 'Indústria ABC Ltda',
    trade_name = 'ABC Industrial',
    address = 'Av. Industrial, 1500',
    city = 'São Paulo',
    state = 'SP',
    postal_code = '01234-567',
    phone = '(11) 3456-7890',
    email = 'demo@supplyservice.com.br',
    updated_at = datetime('now')
WHERE id = 1;

-- Delete existing demo data to avoid duplicates
DELETE FROM invoices WHERE company_id = 1;
DELETE FROM collections WHERE company_id = 1;
DELETE FROM mtrs WHERE company_id = 1;
DELETE FROM cdfs WHERE company_id = 1;
DELETE FROM waste_timeline WHERE collection_id IN (SELECT id FROM collections WHERE company_id = 1);

-- Insert demo invoices
INSERT INTO invoices (company_id, invoice_number, invoice_date, total_weight, total_value, pdf_url, boleto_url, boleto_second_copy_url, status, created_at, updated_at)
VALUES 
(1, 'NF-2024-12-001', '2024-12-01', 485.0, 1250.50, 'https://example.com/nf-001.pdf', 'https://example.com/boleto-001.pdf', 'https://example.com/boleto-001-2via.pdf', 'paid', datetime('now', '-10 days'), datetime('now', '-10 days')),
(1, 'NF-2024-11-003', '2024-11-25', 825.0, 1980.75, 'https://example.com/nf-003.pdf', 'https://example.com/boleto-003.pdf', 'https://example.com/boleto-003-2via.pdf', 'paid', datetime('now', '-15 days'), datetime('now', '-15 days')),
(1, 'NF-2024-12-002', '2024-12-05', 300.0, 890.00, NULL, 'https://example.com/boleto-002.pdf', 'https://example.com/boleto-002-2via.pdf', 'pending', datetime('now', '-5 days'), datetime('now', '-5 days')),
(1, 'NF-2024-0004', '2024-11-20', 145.0, 2500.00, 'https://example.com/nf-004.pdf', 'https://example.com/boleto-004.pdf', 'https://example.com/boleto-004-2via.pdf', 'paid', datetime('now', '-20 days'), datetime('now', '-20 days')),
(1, 'NF-2024-0005', '2024-11-30', 820.0, 5200.00, 'https://example.com/nf-005.pdf', 'https://example.com/boleto-005.pdf', 'https://example.com/boleto-005-2via.pdf', 'pending', datetime('now', '-8 days'), datetime('now', '-8 days')),
(1, 'NF-2024-0006', '2024-10-15', 650.0, 3800.00, 'https://example.com/nf-006.pdf', 'https://example.com/boleto-006.pdf', 'https://example.com/boleto-006-2via.pdf', 'paid', datetime('now', '-50 days'), datetime('now', '-50 days'));

-- Insert demo collections
INSERT INTO collections (company_id, collection_number, scheduled_date, completed_date, status, waste_type, estimated_weight, actual_weight, driver_name, vehicle_plate, notes, created_at, updated_at)
VALUES 
(1, 'COL-2024-001', '2024-11-20', '2024-11-20', 'completed', 'Resíduos Industriais Classe I', 500.0, 485.0, 'João Silva', 'ABC-1234', 'Coleta realizada sem intercorrências', datetime('now', '-10 days'), datetime('now', '-10 days')),
(1, 'COL-2024-002', '2024-12-07', NULL, 'scheduled', 'Resíduos Perigosos', 350.0, NULL, NULL, NULL, 'Aguardando confirmação do cliente', datetime('now', '-2 days'), datetime('now', '-2 days')),
(1, 'COL-2024-003', '2024-11-15', '2024-11-15', 'completed', 'Resíduos Recicláveis', 800.0, 825.0, 'Maria Santos', 'DEF-5678', 'Coleta realizada com pesagem superior ao estimado', datetime('now', '-15 days'), datetime('now', '-15 days')),
(1, 'COL-2024-004', '2024-12-11', NULL, 'scheduled', 'Óleo Lubrificante Usado', 200.0, NULL, NULL, NULL, NULL, datetime('now', '-1 day'), datetime('now', '-1 day')),
(1, 'COL-2024-005', '2024-11-25', '2024-11-25', 'completed', 'Resíduos Sólidos Urbanos', 280.0, 300.0, 'Pedro Oliveira', 'GHI-9012', NULL, datetime('now', '-5 days'), datetime('now', '-5 days')),
(1, 'COL-2024-006', '2024-11-10', '2024-11-10', 'completed', 'Resíduos Classe II', 150.0, 145.0, 'Ana Costa', 'JKL-3456', 'Coleta emergencial', datetime('now', '-20 days'), datetime('now', '-20 days')),
(1, 'COL-2024-007', '2024-11-22', '2024-11-22', 'completed', 'Resíduos Químicos', 850.0, 820.0, 'Carlos Mendes', 'MNO-7890', NULL, datetime('now', '-8 days'), datetime('now', '-8 days'));

-- Insert demo MTRs
INSERT INTO mtrs (company_id, mtr_number, system, waste_type, destination_status, pdf_url, consultation_url, issue_date, created_at, updated_at)
VALUES 
(1, 'MTR-SP-2024-000001', 'SIGOR', 'Resíduos Industriais Classe I', 'Destinado', 'https://example.com/mtr-001.pdf', 'https://sigor.mma.gov.br/consulta?id=000001', '2024-11-20', datetime('now', '-10 days'), datetime('now', '-10 days')),
(1, 'MTR-BR-2024-000234', 'SINIR', 'Resíduos Perigosos', 'Em Trânsito', 'https://example.com/mtr-002.pdf', 'https://sinir.gov.br/consulta?id=000234', '2024-11-25', datetime('now', '-7 days'), datetime('now', '-7 days')),
(1, 'MTR-SP-2024-000002', 'SIGOR', 'Resíduos Recicláveis', 'Destinado', 'https://example.com/mtr-003.pdf', 'https://sigor.mma.gov.br/consulta?id=000002', '2024-11-15', datetime('now', '-15 days'), datetime('now', '-15 days')),
(1, 'MTR-BR-2024-000235', 'SINIR', 'Óleo Lubrificante Usado', 'Destinado', 'https://example.com/mtr-004.pdf', 'https://sinir.gov.br/consulta?id=000235', '2024-11-28', datetime('now', '-5 days'), datetime('now', '-5 days')),
(1, 'MTR-SP-2024-000003', 'SIGOR', 'Resíduos Químicos', 'Destinado', 'https://example.com/mtr-005.pdf', 'https://sigor.mma.gov.br/consulta?id=000003', '2024-11-30', datetime('now', '-3 days'), datetime('now', '-3 days'));

-- Insert demo CDFs
INSERT INTO cdfs (company_id, certificate_number, waste_type, destination_company, issue_date, pdf_url, created_at, updated_at)
VALUES 
(1, 'CDF-2024-0001', 'Resíduos Industriais Classe I', 'Química Industrial Supply Ltda', '2024-11-22', 'https://example.com/cdf-001.pdf', datetime('now', '-8 days'), datetime('now', '-8 days')),
(1, 'CDF-2024-0002', 'Resíduos Recicláveis', 'EcoRecicla Ambiental S.A.', '2024-11-18', 'https://example.com/cdf-002.pdf', datetime('now', '-12 days'), datetime('now', '-12 days')),
(1, 'CDF-2024-0003', 'Óleo Lubrificante Usado', 'ReÓleo Tratamento Ltda', '2024-12-01', 'https://example.com/cdf-003.pdf', datetime('now', '-2 days'), datetime('now', '-2 days')),
(1, 'CDF-2024-0004', 'Resíduos Classe II', 'Supply Destinação Final Ltda', '2024-11-25', 'https://example.com/cdf-004.pdf', datetime('now', '-6 days'), datetime('now', '-6 days')),
(1, 'CDF-2024-0005', 'Resíduos Químicos', 'Química Industrial Supply Ltda', '2024-12-03', 'https://example.com/cdf-005.pdf', datetime('now', '-1 day'), datetime('now', '-1 day'));

-- Insert demo waste timeline for completed collections
INSERT INTO waste_timeline (collection_id, stage, stage_date, responsible, notes, created_at, updated_at)
VALUES 
(1, 'Coleta Agendada', '2024-11-18 10:00:00', 'Sistema', 'Coleta agendada para o dia 20/11/2024', datetime('now', '-12 days'), datetime('now', '-12 days')),
(1, 'Coleta Realizada', '2024-11-20 14:30:00', 'João Silva', 'Coleta realizada com sucesso - 485kg', datetime('now', '-10 days'), datetime('now', '-10 days')),
(1, 'Entrada no Centro de Triagem', '2024-11-20 16:45:00', 'Supply Service', 'Material recebido e conferido', datetime('now', '-10 days'), datetime('now', '-10 days')),
(1, 'Destinação Final', '2024-11-22 09:00:00', 'Química Industrial Supply', 'Material destinado conforme legislação', datetime('now', '-8 days'), datetime('now', '-8 days'));
