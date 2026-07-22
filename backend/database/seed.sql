INSERT INTO companies (name)
VALUES
('Ashoka Textiles'),
('Bright Path Consulting');


INSERT INTO employees (name, role, company_id)
VALUES
('Rohan', 'Manager', 1);


INSERT INTO employees (name, role, company_id, manager_id)
VALUES
('Priya', 'Manager', 1, 1),
('Amit', 'Employee', 1, 2),
('Neha', 'Employee', 1, 2),
('Rahul', 'Employee', 1, 2),
('Sneha', 'Employee', 1, 2),
('Vikas', 'Employee', 1, 2),
('Anjali', 'Employee', 1, 2);


INSERT INTO employees (name, role, company_id)
VALUES
('Founder', 'Founder', 2);


INSERT INTO employees (name, role, company_id, manager_id)
VALUES
('Employee 1', 'Employee', 2, 9),
('Employee 2', 'Employee', 2, 9),
('Employee 3', 'Employee', 2, 9),
('Employee 4', 'Employee', 2, 9),
('Employee 5', 'Employee', 2, 9),
('Employee 6', 'Employee', 2, 9),
('Employee 7', 'Employee', 2, 9),
('Employee 8', 'Employee', 2, 9);


INSERT INTO parameters (name)
VALUES
('Ownership'),
('Communication'),
('Quality of Work'),
('Initiative'),
('Teamwork');


INSERT INTO feedback (employee_id, manager_id, month)
VALUES
(3, 2, 'July 2026');


INSERT INTO feedback_items (feedback_id, parameter_id, score, reason)
VALUES
(1, 1, 4, 'Takes responsibility and completes assigned tasks'),
(1, 2, 5, 'Communicates clearly with the team'),
(1, 3, 4, 'Delivers good quality work with few mistakes'),
(1, 4, 3, 'Shows initiative but can improve further'),
(1, 5, 5, 'Works well with teammates');