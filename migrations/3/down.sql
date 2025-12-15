
DELETE FROM waste_timeline WHERE collection_id IN (SELECT id FROM collections WHERE company_id = 1);
DELETE FROM cdfs WHERE company_id = 1;
DELETE FROM mtrs WHERE company_id = 1;
DELETE FROM collections WHERE company_id = 1;
DELETE FROM invoices WHERE company_id = 1;
