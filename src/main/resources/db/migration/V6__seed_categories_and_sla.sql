INSERT INTO categories (id, name, parent_id) VALUES
    ('a0000000-0000-0000-0000-000000000001', 'Hardware', NULL),
    ('a0000000-0000-0000-0000-000000000002', 'Software', NULL),
    ('a0000000-0000-0000-0000-000000000003', 'Network', NULL),
    ('a0000000-0000-0000-0000-000000000004', 'Access and Accounts', NULL),
    ('a0000000-0000-0000-0000-000000000005', 'Other', NULL);

INSERT INTO categories (id, name, parent_id) VALUES
    ('b0000000-0000-0000-0000-000000000001', 'Printer', 'a0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000002', 'Computer', 'a0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000003', 'Installation', 'a0000000-0000-0000-0000-000000000002'),
    ('b0000000-0000-0000-0000-000000000004', 'Office Suite', 'a0000000-0000-0000-0000-000000000002'),
    ('b0000000-0000-0000-0000-000000000005', 'Internet', 'a0000000-0000-0000-0000-000000000003'),
    ('b0000000-0000-0000-0000-000000000006', 'VPN', 'a0000000-0000-0000-0000-000000000003'),
    ('b0000000-0000-0000-0000-000000000007', 'Password Reset', 'a0000000-0000-0000-0000-000000000004'),
    ('b0000000-0000-0000-0000-000000000008', 'New Account', 'a0000000-0000-0000-0000-000000000004');

INSERT INTO sla_configs (id, category_id, priority, first_response_minutes, resolution_minutes)
SELECT gen_random_uuid(), c.id, p.priority, p.first_response_minutes, p.resolution_minutes
FROM categories c
CROSS JOIN (VALUES
    ('CRITICAL', 15, 240),
    ('HIGH', 60, 480),
    ('MEDIUM', 240, 1440),
    ('LOW', 480, 4320)
) AS p (priority, first_response_minutes, resolution_minutes)
WHERE c.parent_id IS NULL;