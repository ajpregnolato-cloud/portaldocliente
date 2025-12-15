
-- Remove demo support tickets
DELETE FROM support_tickets WHERE company_id = 1 AND user_id = 0;

-- Remove demo documents
DELETE FROM documents WHERE document_type IN ('license', 'certificate', 'policy');

-- Remove demo collections
DELETE FROM collections WHERE company_id = 1;

-- Remove demo company
DELETE FROM companies WHERE id = 1;
