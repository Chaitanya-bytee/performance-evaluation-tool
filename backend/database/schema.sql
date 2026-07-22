CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);


CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    role VARCHAR(100) NOT NULL,
    company_id INTEGER REFERENCES companies(id),
    manager_id INTEGER REFERENCES employees(id)
);


CREATE TABLE parameters (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


CREATE TABLE feedback (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    manager_id INTEGER REFERENCES employees(id),
    month VARCHAR(20) NOT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE feedback_items (
    id SERIAL PRIMARY KEY,
    feedback_id INTEGER REFERENCES feedback(id),
    parameter_id INTEGER REFERENCES parameters(id),
    score INTEGER NOT NULL,
    reason TEXT NOT NULL
);