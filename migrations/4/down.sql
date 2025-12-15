
-- Remover tickets de suporte fictícios
DELETE FROM support_tickets WHERE id IN (1, 2, 3);

-- Remover documentos fictícios
DELETE FROM documents WHERE id IN (1, 2, 3, 4, 5, 6, 7);

-- Não remover a empresa pois pode ter relações com outros dados
