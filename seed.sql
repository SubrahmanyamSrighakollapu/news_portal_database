INSERT INTO roles(role_name, role_code, description)
VALUES
('Admin', 'ADMIN', 'Full platform management'),
('Editor', 'EDITOR', 'News review and approval'),
('Journalist', 'JOURNALIST', 'News content creator'),
('User', 'USER', 'Registered application user');

INSERT INTO permissions(permission_name, permission_code, module_name)
VALUES

-- JOURNALIST MODULE
('Create Journalist', 'CREATE_JOURNALIST', 'JOURNALIST'),
('Edit Journalist', 'EDIT_JOURNALIST', 'JOURNALIST'),
('Delete Journalist', 'DELETE_JOURNALIST', 'JOURNALIST'),
('View Journalist', 'VIEW_JOURNALIST', 'JOURNALIST'),

-- ARTICLE MODULE
('Create Article', 'CREATE_ARTICLE', 'ARTICLE'),
('Edit Article', 'EDIT_ARTICLE', 'ARTICLE'),
('Delete Article', 'DELETE_ARTICLE', 'ARTICLE'),
('Review Article', 'REVIEW_ARTICLE', 'ARTICLE'),
('Approve Article', 'APPROVE_ARTICLE', 'ARTICLE'),
('Publish Article', 'PUBLISH_ARTICLE', 'ARTICLE'),

-- CATEGORY MODULE
('Create Category', 'CREATE_CATEGORY', 'CATEGORY'),
('Edit Category', 'EDIT_CATEGORY', 'CATEGORY'),
('Delete Category', 'DELETE_CATEGORY', 'CATEGORY'),
('View Category', 'VIEW_CATEGORY', 'CATEGORY'),

-- POLL MODULE
('Create Poll', 'CREATE_POLL', 'POLL'),
('Edit Poll', 'EDIT_POLL', 'POLL'),

-- USER MODULE
('View Users', 'VIEW_USERS', 'USER'),
('Block Users', 'BLOCK_USERS', 'USER'),

-- ROLE MODULE
('Manage Roles', 'MANAGE_ROLES', 'RBAC'),
('Manage Permissions', 'MANAGE_PERMISSIONS', 'RBAC');


INSERT INTO role_permissions(role_id, permission_id)
SELECT 1, id FROM permissions;

INSERT INTO role_permissions(role_id, permission_id)
SELECT 2, id
FROM permissions
WHERE permission_code IN (
    'VIEW_JOURNALIST',
    'REVIEW_ARTICLE',
    'APPROVE_ARTICLE',
    'EDIT_ARTICLE',
    'VIEW_CATEGORY'
);