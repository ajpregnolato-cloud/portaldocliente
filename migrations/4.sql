
-- Inserir dados da empresa se ainda não existir
INSERT OR IGNORE INTO companies (id, cnpj, company_name, trade_name, address, city, state, postal_code, phone, email, is_active, created_at, updated_at)
VALUES (1, '12.345.678/0001-90', 'Indústria ABC Ltda', 'ABC Industrial', 'Av. Industrial, 1500', 'São Paulo', 'SP', '01234-567', '(11) 3456-7890', 'demo@supplyservice.com.br', 1, datetime('now'), datetime('now'));

-- Inserir documentos fictícios
INSERT OR IGNORE INTO documents (id, document_type, document_name, file_url, expiration_date, is_active, created_at, updated_at)
VALUES 
(1, 'license', 'Licença Ambiental LA-123456/2024', 'https://supplynet.com.br/supply/licencas/arquivos/LA_123456_2024.pdf', '2025-12-31', 1, datetime('now'), datetime('now')),
(2, 'license', 'CADRI - Certificado SP', 'https://supplynet.com.br/supply/licencas/arquivos/CADRI_SP.pdf', '2026-06-30', 1, datetime('now'), datetime('now')),
(3, 'certification', 'ISO 14001:2015', 'https://supplynet.com.br/supply/licencas/arquivos/ISO_14001.pdf', '2025-10-15', 1, datetime('now'), datetime('now')),
(4, 'certification', 'Certificado IBAMA', 'https://supplynet.com.br/supply/licencas/arquivos/IBAMA_Cert.pdf', '2025-08-20', 1, datetime('now'), datetime('now')),
(5, 'safety', 'PPRA - Programa de Prevenção', 'https://supplynet.com.br/supply/licencas/arquivos/PPRA_2024.pdf', '2025-12-31', 1, datetime('now'), datetime('now')),
(6, 'policy', 'Política de Qualidade Ambiental', 'https://supplynet.com.br/supply/licencas/arquivos/Politica_Qualidade.pdf', NULL, 1, datetime('now'), datetime('now')),
(7, 'manual', 'Manual de Operações', 'https://supplynet.com.br/supply/licencas/arquivos/Manual_Operacoes.pdf', NULL, 1, datetime('now'), datetime('now'));

-- Inserir tickets de suporte fictícios
INSERT OR IGNORE INTO support_tickets (id, company_id, user_id, ticket_number, category, subject, message, status, priority, created_at, updated_at)
VALUES 
(1, 1, 0, 'TKT-2024-001', 'operational', 'Dúvida sobre agendamento de coleta', 'Gostaria de agendar uma coleta especial para resíduos eletrônicos', 'resolved', 'medium', datetime('now', '-6 days'), datetime('now', '-3 days')),
(2, 1, 0, 'TKT-2024-002', 'financial', 'Solicitação de segunda via de nota fiscal', 'Preciso da segunda via da NF-2024-003', 'closed', 'low', datetime('now', '-11 days'), datetime('now', '-9 days')),
(3, 1, 0, 'TKT-2024-003', 'environmental', 'Dúvida sobre classificação de resíduo', 'Como classificar resíduo de embalagens plásticas contaminadas?', 'in_progress', 'high', datetime('now', '-3 days'), datetime('now', '-2 days'));
