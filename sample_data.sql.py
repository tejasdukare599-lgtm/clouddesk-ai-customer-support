
-- CloudDesk AI Sample Data

-- Sample customers
INSERT INTO customers
(name, email, company_name, subscription_plan, account_status)
VALUES
('Rahul Sharma', 'rahul@techcorp.com', 'TechCorp', 'ENTERPRISE', 'ACTIVE'),
('Priya Mehta', 'priya@startup.io', 'Startup.io', 'PRO', 'ACTIVE'),
('Amit Verma', 'amit@smallbiz.com', 'SmallBiz', 'FREE', 'ACTIVE')
ON CONFLICT (email) DO NOTHING;


-- Knowledge Base Documents
INSERT INTO knowledge_base (title, category, content)
VALUES
(
    'Password Reset',
    'ACCOUNT',
    'Visit the login page, click Forgot Password, enter your registered email, and follow the password reset link.'
),
(
    'Subscription Billing',
    'BILLING',
    'Charges are processed automatically. Customers can view invoices and payment history under Settings > Billing.'
),
(
    'Integration Setup',
    'INTEGRATION',
    'Navigate to Settings > Integrations, select the application you want to connect, and follow the authorization instructions.'
),
(
    'Login Troubleshooting',
    'TECHNICAL',
    'Verify your email and password, clear your browser cache, and try logging in again. Contact support if the problem persists.'
),
(
    'Cancel Subscription',
    'BILLING',
    'Navigate to Settings > Billing > Manage Subscription to cancel your subscription. Enterprise customers should contact their account manager.'
);
