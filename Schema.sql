
-- CloudDesk AI Support Database Schema

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    company_name VARCHAR(150),
    subscription_plan VARCHAR(30) NOT NULL,
    account_status VARCHAR(30) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE chat_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    registration_status VARCHAR(30) DEFAULT 'PENDING',
    pending_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE knowledge_base (
    document_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    category VARCHAR(50),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    session_id VARCHAR(100) UNIQUE REFERENCES chat_sessions(session_id),
    customer_id INTEGER REFERENCES customers(customer_id),
    subject VARCHAR(200),
    description TEXT NOT NULL,
    category VARCHAR(50),
    sentiment VARCHAR(30),
    intent VARCHAR(50),
    priority VARCHAR(20),
    sla_hours INTEGER,
    status VARCHAR(30) DEFAULT 'NEW',
    ai_response TEXT,
    escalation_notified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP
);
