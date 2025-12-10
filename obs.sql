create database Obs
use Obs
--customerstable
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15),
    address VARCHAR(255),
    date_of_birth DATE
);
INSERT INTO Customers (customer_id, first_name, last_name, email, phone_number, address, date_of_birth) VALUES
(1001, 'Alice', 'Smith', 'alice.smith@example.com', '555-0101', '123 Main St, Anytown', '1985-05-15'),
(1002, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', '45 Oak Ave, Anytown', '1992-11-20'),
(1003, 'Charlie', 'Brown', 'charlie.brown@example.com', '555-0103', '78 Pine Ln, Anytown', '1978-01-30'),
(1004, 'Diana', 'Lee', 'diana.lee@example.com', '555-0104', '10 Elm Rd, Anytown', '1998-07-25'),
(1005, 'Ethan', 'Wong', 'ethan.wong@example.com', '555-0105', '22 Maple Dr, Anytown', '1980-03-10'),
(1006, 'Fiona', 'Chen', 'fiona.chen@example.com', '555-0106', '99 Birch Way, Anytown', '1995-09-01'),
(1007, 'George', 'Davis', 'george.davis@example.com', '555-0107', '55 Cedar Pk, Anytown', '1975-04-18'),
(1008, 'Hannah', 'Miller', 'hannah.miller@example.com', '555-0108', '11 Walnut Cv, Anytown', '2000-12-05'),
(1009, 'Ivan', 'Garcia', 'ivan.garcia@example.com', '555-0109', '33 Aspen Bl, Anytown', '1987-06-22'),
(1010, 'Jasmine', 'Rodriguez', 'jasmine.r@example.com', '555-0110', '66 Poplar Hgts, Anytown', '1993-02-14'),
(1011, 'Kevin', 'Martinez', 'kevin.m@example.com', '555-0111', '88 Willow Ter, Anytown', '1982-10-03'),
(1012, 'Laura', 'Hernandez', 'laura.h@example.com', '555-0112', '14 Larch Ct, Anytown', '1996-08-08'),
(1013, 'Mike', 'Lopez', 'mike.lopez@example.com', '555-0113', '40 Spruce Gr, Anytown', '1972-01-01'),
(1014, 'Nancy', 'Gomez', 'nancy.gomez@example.com', '555-0114', '77 Alder St, Anytown', '1989-11-11'),
(1015, 'Oscar', 'Perez', 'oscar.perez@example.com', '555-0115', '25 Fir Ave, Anytown', '1991-04-28'),
(1016, 'Penelope', 'Sanchez', 'penelope.s@example.com', '555-0116', '30 Hemlock Dr, Anytown', '1984-12-19'),
(1017, 'Quentin', 'Ramirez', 'quentin.r@example.com', '555-0117', '50 Holly Ln, Anytown', '1970-07-07'),
(1018, 'Rachel', 'Torres', 'rachel.t@example.com', '555-0118', '60 Juniper Pl, Anytown', '1994-03-29'),
(1019, 'Samuel', 'Flores', 'samuel.f@example.com', '555-0119', '70 Redwood Wy, Anytown', '1988-09-17'),
(1020, 'Tina', 'Kim', 'tina.kim@example.com', '555-0120', '80 Sycamore Dr, Anytown', '1990-06-04'),
(1021, 'Ulysses', 'Nguyen', 'ulysses.n@example.com', '555-0121', '90 Yew Ct, Anytown', '1979-02-26'),
(1022, 'Veronica', 'Tran', 'veronica.t@example.com', '555-0122', '15 Zinnia Ln, Anytown', '1986-10-12'),
(1023, 'William', 'Pham', 'william.p@example.com', '555-0123', '20 Acacia Cv, Anytown', '1997-05-21'),
(1024, 'Xena', 'Vo', 'xena.vo@example.com', '555-0124', '35 Banyan Ter, Anytown', '1977-08-09'),
(1025, 'Yara', 'Le', 'yara.le@example.com', '555-0125', '40 Cypress Rd, Anytown', '1999-04-16');
select * from customers 
--accountstable
CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_type VARCHAR(20) NOT NULL, -- 'Checking', 'Savings'
    balance DECIMAL(15, 2) NOT NULL,
    opened_date DATE NOT NULL,
    account_status VARCHAR(10) NOT NULL, -- 'Active', 'Closed'
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
); 
INSERT INTO Accounts (account_id, customer_id, account_type, balance, opened_date, account_status) VALUES
(20001, 1001, 'Checking', 5500.50, '2020-01-10', 'Active'),
(20002, 1001, 'Savings', 12300.75, '2020-01-10', 'Active'),
(20003, 1002, 'Checking', 1500.00, '2019-05-20', 'Active'),
(20004, 1003, 'Savings', 45000.22, '2015-11-01', 'Active'),
(20005, 1004, 'Checking', 2100.00, '2021-03-15', 'Active'),
(20006, 1005, 'Savings', 8900.50, '2018-07-01', 'Active'),
(20007, 1006, 'Checking', 350.75, '2022-09-20', 'Active'),
(20008, 1007, 'Savings', 65000.00, '2010-02-05', 'Active'),
(20009, 1008, 'Checking', 100.00, '2023-01-01', 'Active'),
(20010, 1009, 'Savings', 25000.99, '2017-04-12', 'Active'),
(20011, 1010, 'Checking', 700.50, '2021-11-05', 'Active'),
(20012, 1011, 'Savings', 15000.00, '2016-06-30', 'Active'),
(20013, 1012, 'Checking', 4200.30, '2020-08-18', 'Active'),
(20014, 1013, 'Savings', 98000.10, '2005-01-01', 'Active'),
(20015, 1014, 'Checking', 800.55, '2022-02-14', 'Active'),
(20016, 1015, 'Savings', 3000.00, '2023-05-01', 'Active'),
(20017, 1016, 'Checking', 15000.99, '2019-10-25', 'Active'),
(20018, 1017, 'Savings', 1500.00, '2012-12-12', 'Active'),
(20019, 1018, 'Checking', 200.00, '2024-01-20', 'Active'),
(20020, 1019, 'Savings', 10000.00, '2017-03-03', 'Active'),
(20021, 1020, 'Checking', 500.50, '2022-07-07', 'Active'),
(20022, 1021, 'Savings', 5000.00, '2014-04-04', 'Active'),
(20023, 1022, 'Checking', 1200.00, '2023-11-15', 'Active'),
(20024, 1023, 'Savings', 7500.25, '2021-09-10', 'Active'),
(20025, 1024, 'Checking', 600.00, '2024-02-01', 'Active'); 
select * from accounts
--transactiontable
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_date TIMESTAMP NOT NULL,
    transaction_type VARCHAR(20) NOT NULL, -- 'Deposit', 'Withdrawal', 'Transfer', 'Payment'
    amount DECIMAL(10, 2) NOT NULL,
    description VARCHAR(255),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);
INSERT INTO Transactions (transaction_id, account_id, transaction_date, transaction_type, amount, description) VALUES
(30001, 20001, '2025-11-28 10:00:00', 'Deposit', 500.00, 'Salary Deposit'),
(30002, 20003, '2025-11-28 10:15:00', 'Withdrawal', 50.00, 'ATM Withdrawal'),
(30003, 20001, '2025-11-28 11:30:00', 'Payment', 120.50, 'Utility Bill'),
(30004, 20005, '2025-11-28 12:00:00', 'Deposit', 100.00, 'Cash Deposit'),
(30005, 20002, '2025-11-28 14:45:00', 'Transfer', 500.00, 'Transfer to Checking'),
(30006, 20006, '2025-11-28 15:00:00', 'Payment', 35.00, 'Subscription Service'),
(30007, 20008, '2025-11-28 16:10:00', 'Deposit', 2000.00, 'Investment Income'),
(30008, 20004, '2025-11-28 17:00:00', 'Withdrawal', 100.00, 'Groceries'),
(30009, 20010, '2025-11-28 18:30:00', 'Transfer', 1000.00, 'Monthly Savings'),
(30010, 20012, '2025-11-28 19:00:00', 'Deposit', 750.00, 'Freelance Pay'),
(30011, 20014, '2025-11-29 08:00:00', 'Payment', 5000.00, 'Mortgage Payment'),
(30012, 20016, '2025-11-29 09:15:00', 'Withdrawal', 200.00, 'Shopping'),
(30013, 20018, '2025-11-29 10:00:00', 'Deposit', 300.00, 'Gift Money'),
(30014, 20020, '2025-11-29 11:00:00', 'Transfer', 500.00, 'Transfer to other bank'),
(30015, 20022, '2025-11-29 12:00:00', 'Payment', 450.00, 'Car Insurance'),
(30016, 20024, '2025-11-29 13:00:00', 'Deposit', 150.00, 'Reimbursement'),
(30017, 20009, '2025-11-29 14:00:00', 'Withdrawal', 20.00, 'Coffee Purchase'),
(30018, 20007, '2025-11-29 15:30:00', 'Payment', 50.00, 'Phone Bill'),
(30019, 20011, '2025-11-29 16:00:00', 'Deposit', 1000.00, 'Bonus Payment'),
(30020, 20013, '2025-11-29 17:00:00', 'Transfer', 200.00, 'Internal Transfer'),
(30021, 20015, '2025-11-29 18:00:00', 'Withdrawal', 8.50, 'Online Purchase'),
(30022, 20017, '2025-11-29 19:00:00', 'Deposit', 600.00, 'Rental Income'),
(30023, 20019, '2025-11-29 20:00:00', 'Payment', 15.00, 'App Subscription'),
(30024, 20021, '2025-11-29 21:00:00', 'Transfer', 50.00, 'Pocket Money'),
(30025, 20023, '2025-11-29 22:00:00', 'Deposit', 400.00, 'Misc Income');
select * from Transactions
--loanstable
CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    loan_type VARCHAR(50) NOT NULL, -- 'Mortgage', 'Personal', 'Car', 'Student'
    principal_amount DECIMAL(15, 2) NOT NULL,
    interest_rate DECIMAL(5, 4) NOT NULL,
    start_date DATE NOT NULL,
    status VARCHAR(15) NOT NULL, -- 'Active', 'Paid Off', 'Default'
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Loans (loan_id, customer_id, loan_type, principal_amount, interest_rate, start_date, status) VALUES
(4001, 1001, 'Personal', 10000.00, 0.0800, '2024-06-01', 'Active'),
(4002, 1003, 'Mortgage', 250000.00, 0.0450, '2018-03-15', 'Active'),
(4003, 1005, 'Car', 30000.00, 0.0650, '2023-01-20', 'Active'),
(4004, 1007, 'Personal', 5000.00, 0.0900, '2024-10-10', 'Active'),
(4005, 1009, 'Student', 15000.00, 0.0550, '2019-08-01', 'Active'),
(4006, 1011, 'Mortgage', 350000.00, 0.0400, '2015-05-01', 'Active'),
(4007, 1013, 'Personal', 2000.00, 0.1000, '2025-01-01', 'Active'),
(4008, 1015, 'Car', 15000.00, 0.0700, '2024-04-15', 'Active'),
(4009, 1017, 'Mortgage', 180000.00, 0.0480, '2010-11-11', 'Active'),
(4010, 1019, 'Personal', 8000.00, 0.0850, '2023-07-07', 'Active'),
(4011, 1021, 'Student', 5000.00, 0.0600, '2020-09-01', 'Active'),
(4012, 1023, 'Car', 45000.00, 0.0620, '2022-12-01', 'Active'),
(4013, 1002, 'Personal', 3000.00, 0.0950, '2025-03-01', 'Active'),
(4014, 1004, 'Student', 25000.00, 0.0500, '2021-02-01', 'Active'),
(4015, 1006, 'Personal', 1000.00, 0.1100, '2025-06-01', 'Active'),
(4016, 1008, 'Car', 10000.00, 0.0750, '2024-08-01', 'Active'),
(4017, 1010, 'Personal', 4000.00, 0.0900, '2023-11-01', 'Active'),
(4018, 1012, 'Mortgage', 500000.00, 0.0380, '2020-01-01', 'Active'),
(4019, 1014, 'Student', 8000.00, 0.0650, '2022-04-01', 'Active'),
(4020, 1016, 'Car', 20000.00, 0.0680, '2023-09-01', 'Active'),
(4021, 1018, 'Personal', 7000.00, 0.0700, '2024-02-01', 'Active'),
(4022, 1020, 'Mortgage', 150000.00, 0.0520, '2017-07-01', 'Active'),
(4023, 1022, 'Student', 12000.00, 0.0580, '2020-11-01', 'Active'),
(4024, 1024, 'Car', 5000.00, 0.0850, '2025-04-01', 'Active'),
(4025, 1025, 'Personal', 6000.00, 0.0800, '2024-05-01', 'Active');
select * from loans
-- online users 
CREATE TABLE Online_Users (
    user_id INT PRIMARY KEY,
    customer_id INT UNIQUE NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL, -- Stored as a hash for security
    last_login TIMESTAMP,
    is_locked BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Online_Users (user_id, customer_id, username, password_hash, last_login, is_locked) VALUES
(5001, 1001, 'asmith', 'hash_a', '2025-11-29 11:40:00', FALSE),
(5002, 1002, 'bjohnson', 'hash_b', '2025-11-28 09:30:00', FALSE),
(5003, 1003, 'cbrown', 'hash_c', '2025-11-27 15:00:00', FALSE),
(5004, 1004, 'dianalee', 'hash_d', '2025-11-29 08:00:00', FALSE),
(5005, 1005, 'ewong', 'hash_e', '2025-11-26 12:00:00', FALSE),
(5006, 1006, 'fchen', 'hash_f', '2025-11-29 10:15:00', FALSE),
(5007, 1007, 'gdavis', 'hash_g', '2025-11-28 17:00:00', FALSE),
(5008, 1008, 'hmiller', 'hash_h', '2025-11-29 09:45:00', FALSE),
(5009, 1009, 'igarcia', 'hash_i', '2025-11-27 10:30:00', FALSE),
(5010, 1010, 'jrodriguez', 'hash_j', '2025-11-28 11:10:00', FALSE),
(5011, 1011, 'kmartinez', 'hash_k', '2025-11-29 11:00:00', FALSE),
(5012, 1012, 'lhernandez', 'hash_l', '2025-11-28 14:00:00', FALSE),
(5013, 1013, 'mlopez', 'hash_m', '2025-11-27 09:00:00', FALSE),
(5014, 1014, 'ngomez', 'hash_n', '2025-11-29 10:00:00', FALSE),
(5015, 1015, 'operez', 'hash_o', '2025-11-28 18:00:00', FALSE),
(5016, 1016, 'psanchez', 'hash_p', '2025-11-27 16:30:00', FALSE),
(5017, 1017, 'qramirez', 'hash_q', '2025-11-29 07:30:00', FALSE),
(5018, 1018, 'rtorres', 'hash_r', '2025-11-28 13:45:00', FALSE),
(5019, 1019, 'sflores', 'hash_s', '2025-11-27 11:20:00', FALSE),
(5020, 1020, 'tkim', 'hash_t', '2025-11-29 09:15:00', FALSE),
(5021, 1021, 'unguyen', 'hash_u', '2025-11-28 15:00:00', FALSE),
(5022, 1022, 'vtran', 'hash_v', '2025-11-27 14:10:00', FALSE),
(5023, 1023, 'wpham', 'hash_w', '2025-11-29 11:30:00', FALSE),
(5024, 1024, 'xvo', 'hash_x', '2025-11-28 08:45:00', FALSE),
(5025, 1025, 'yle', 'hash_y', '2025-11-29 06:00:00', FALSE);
-- beneficiaries
CREATE TABLE Beneficiaries (
    beneficiary_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    beneficiary_name VARCHAR(100) NOT NULL,
    beneficiary_account_number VARCHAR(20) NOT NULL,
    bank_name VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Beneficiaries (beneficiary_id, customer_id, beneficiary_name, beneficiary_account_number, bank_name) VALUES
(6001, 1001, 'Electricity Co.', '9876543210', 'Utility Bank'),
(6002, 1001, 'Bob Johnson', '20003', 'Our Bank'),
(6003, 1003, 'Mortgage Lender', '555121212', 'MegaBank'),
(6004, 1004, 'Internet Provider', '1234567890', 'Telecom Bank'),
(6005, 1005, 'Ethan’s Mom', '999888777', 'Savings First'),
(6006, 1006, 'Credit Card Co.', '444333222', 'Finance Corp'),
(6007, 1007, 'Investment Fund', '101010101', 'Global Invest'),
(6008, 1008, 'Car Dealer', '5678901234', 'Auto Loans'),
(6009, 1009, 'Travel Agency', '1122334455', 'Vacation Bank'),
(6010, 1010, 'University', '2233445566', 'Edu Finance'),
(6011, 1011, 'Furniture Store', '3344556677', 'Home Bank'),
(6012, 1012, 'Medical Clinic', '4455667788', 'Health Services'),
(6013, 1013, 'Tax Authority', '5566778899', 'Government Bank'),
(6014, 1014, 'Friend Account', '6677889900', 'Local Bank'),
(6015, 1015, 'Gym Membership', '7788990011', 'Fitness Bank'),
(6016, 1016, 'Rental Agent', '8899001122', 'Property Mgmt'),
(6017, 1017, 'Childs School', '9900112233', 'Education Bank'),
(6018, 1018, 'Pet Vet', '0011223344', 'Animal Bank'),
(6019, 1019, 'Charity Donation', '1122334455', 'Giving Bank'),
(6020, 1020, 'Maintenance Fee', '2233445566', 'HOA Bank'),
(6021, 1021, 'Book Club', '3344556677', 'Literary Bank'),
(6022, 1022, 'Streaming Service', '4455667788', 'Entertainment Co.'),
(6023, 1023, 'Gardening Supply', '5566778899', 'Outdoor Bank'),
(6024, 1024, 'Tutor Fees', '6677889900', 'Tutoring Center'),
(6025, 1025, 'Coffee Shop', '7788990011', 'Small Business');
select * from Beneficiaries
-- loanpayments
CREATE TABLE Loan_Payments (
    payment_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL,
    principal_paid DECIMAL(10, 2) NOT NULL,
    interest_paid DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);
INSERT INTO Loan_Payments (payment_id, loan_id, payment_date, amount_paid, principal_paid, interest_paid) VALUES
(7001, 4001, '2025-11-01', 500.00, 433.33, 66.67),
(7002, 4002, '2025-11-01', 1500.00, 687.50, 812.50),
(7003, 4003, '2025-11-01', 650.00, 506.25, 143.75),
(7004, 4004, '2025-11-01', 150.00, 108.33, 41.67),
(7005, 4005, '2025-11-01', 200.00, 125.00, 75.00),
(7006, 4006, '2025-11-01', 2500.00, 1375.00, 1125.00),
(7007, 4007, '2025-11-01', 100.00, 83.33, 16.67),
(7008, 4008, '2025-11-01', 350.00, 262.50, 87.50),
(7009, 4009, '2025-11-01', 1000.00, 550.00, 450.00),
(7010, 4010, '2025-11-01', 400.00, 316.67, 83.33),
(7011, 4011, '2025-11-01', 150.00, 100.00, 50.00),
(7012, 4012, '2025-11-01', 800.00, 612.50, 187.50),
(7013, 4013, '2025-11-01', 120.00, 95.00, 25.00),
(7014, 4014, '2025-11-01', 300.00, 150.00, 150.00),
(7015, 4015, '2025-11-01', 80.00, 60.00, 20.00),
(7016, 4016, '2025-11-01', 250.00, 187.50, 62.50),
(7017, 4017, '2025-11-01', 200.00, 150.00, 50.00),
(7018, 4018, '2025-11-01', 3500.00, 1800.00, 1700.00),
(7019, 4019, '2025-11-01', 180.00, 120.00, 60.00),
(7020, 4020, '2025-11-01', 450.00, 318.75, 131.25),
(7021, 4021, '2025-11-01', 300.00, 233.33, 66.67),
(7022, 4022, '2025-11-01', 900.00, 562.50, 337.50),
(7023, 4023, '2025-11-01', 220.00, 146.67, 73.33),
(7024, 4024, '2025-11-01', 100.00, 83.33, 16.67),
(7025, 4025, '2025-11-01', 250.00, 191.67, 58.33);
select * from loan_payments
--- Service request
CREATE TABLE Service_Requests (
    request_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    request_type VARCHAR(50) NOT NULL, -- 'Lost Card', 'Dispute Transaction', 'Update Address'
    request_date TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL, -- 'Open', 'In Progress', 'Closed'
    resolution_details TEXT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Service_Requests (request_id, customer_id, request_type, request_date, status, resolution_details) VALUES
(8001, 1001, 'Dispute Transaction', '2025-11-20 10:00:00', 'Open', NULL),
(8002, 1003, 'Update Address', '2025-11-21 15:30:00', 'Closed', 'Address updated in system.'),
(8003, 1005, 'Lost Card', '2025-11-22 09:00:00', 'In Progress', 'New card ordered.'),
(8004, 1007, 'Transfer Limit Increase', '2025-11-23 11:45:00', 'Closed', 'Limit increased to $10,000.'),
(8005, 1009, 'Technical Issue - Login', '2025-11-24 14:00:00', 'Closed', 'User cache cleared.'),
(8006, 1011, 'Request Statement', '2025-11-25 10:30:00', 'Closed', 'Statement emailed.'),
(8007, 1013, 'Account Closure Inquiry', '2025-11-26 08:00:00', 'Open', NULL),
(8008, 1015, 'Direct Debit Setup', '2025-11-27 12:00:00', 'In Progress', 'Awaiting authorization.'),
(8009, 1017, 'Report Fraudulent Email', '2025-11-28 16:00:00', 'Closed', 'Phishing email confirmed and blocked.'),
(8010, 1019, 'Update Phone Number', '2025-11-29 09:30:00', 'Open', NULL),
(8011, 1002, 'Dispute Transaction', '2025-11-19 11:00:00', 'Closed', 'Transaction validated.'),
(8012, 1004, 'Lost Card', '2025-11-20 13:00:00', 'Closed', 'Card canceled and reissued.'),
(8013, 1006, 'Password Reset Help', '2025-11-21 10:00:00', 'Closed', 'Password successfully reset.'),
(8014, 1008, 'Loan Application Status', '2025-11-22 16:00:00', 'Closed', 'Application in final review.'),
(8015, 1010, 'Fee Inquiry', '2025-11-23 09:00:00', 'Open', NULL),
(8016, 1012, 'Update Email Address', '2025-11-24 12:30:00', 'Closed', 'Email address updated.'),
(8017, 1014, 'Technical Issue - Transfer', '2025-11-25 15:00:00', 'Closed', 'System backlog cleared.'),
(8018, 1016, 'Request New Checkbook', '2025-11-26 11:00:00', 'In Progress', 'Checkbook printing.'),
(8019, 1018, 'Close Savings Account', '2025-11-27 13:00:00', 'Open', NULL),
(8020, 1020, 'ATM Withdrawal Issue', '2025-11-28 17:00:00', 'Closed', 'Funds reimbursed.'),
(8021, 1022, 'Deposit Verification Delay', '2025-11-18 14:00:00', 'Closed', 'Deposit verified.'),
(8022, 1024, 'Change Account Type', '2025-11-17 09:30:00', 'Open', NULL),
(8023, 1025, 'Mobile App Bug Report', '2025-11-16 10:00:00', 'In Progress', 'Issue forwarded to dev team.'),
(8024, 1001, 'Loan Pre-Approval Inquiry', '2025-11-15 11:00:00', 'Closed', 'Pre-approval status provided.'),
(8025, 1003, 'Update Name', '2025-11-14 12:00:00', 'Closed', 'Name updated due to marriage.');
select * from Service_Requests
--- cards
CREATE TABLE Cards (			
    card_id INT PRIMARY KEY,			
    account_id INT NOT NULL,			
    card_number VARCHAR(16) UNIQUE NOT NULL,			
    card_type VARCHAR(20) NOT NULL, -- 'Debit', 'Credit'			
    expiration_date DATE NOT NULL,			
    cvv_hash VARCHAR(60),			
    status VARCHAR(15) NOT NULL, -- 'Active', 'Blocked', 'Expired'			
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)			
);	
INSERT INTO Cards (card_id, account_id, card_number, card_type, expiration_date, cvv_hash, status) VALUES
(9001, 20001, '4000111122223331', 'Debit', '2028-09-30', 'hash_cvv1', 'Active'),
(9002, 20002, '4000111122223332', 'Credit', '2026-05-31', 'hash_cvv2', 'Active'),
(9003, 20003, '4000111122223333', 'Debit', '2027-10-31', 'hash_cvv3', 'Active'),
(9004, 20004, '4000111122223334', 'Credit', '2025-01-31', 'hash_cvv4', 'Expired'),
(9005, 20005, '4000111122223335', 'Debit', '2029-03-31', 'hash_cvv5', 'Active'),
(9006, 20006, '4000111122223336', 'Debit', '2027-07-31', 'hash_cvv6', 'Active'),
(9007, 20007, '4000111122223337', 'Credit', '2026-11-30', 'hash_cvv7', 'Active'),
(9008, 20008, '4000111122223338', 'Debit', '2028-01-31', 'hash_cvv8', 'Active'),
(9009, 20009, '4000111122223339', 'Credit', '2029-05-31', 'hash_cvv9', 'Active'),
(9010, 20010, '4000111122223340', 'Debit', '2027-04-30', 'hash_cvv10', 'Blocked'),
(9011, 20011, '4000111122223341', 'Debit', '2028-02-28', 'hash_cvv11', 'Active'),
(9012, 20012, '4000111122223342', 'Credit', '2026-10-31', 'hash_cvv12', 'Active'),
(9013, 20013, '4000111122223343', 'Debit', '2027-08-31', 'hash_cvv13', 'Active'),
(9014, 20014, '4000111122223344', 'Debit', '2029-11-30', 'hash_cvv14', 'Active'),
(9015, 20015, '4000111122223345', 'Credit', '2028-04-30', 'hash_cvv15', 'Active'),
(9016, 20016, '4000111122223346', 'Debit', '2026-06-30', 'hash_cvv16', 'Active'),
(9017, 20017, '4000111122223347', 'Debit', '2027-12-31', 'hash_cvv17', 'Active'),
(9018, 20018, '4000111122223348', 'Credit', '2025-02-28', 'hash_cvv18', 'Active'),
(9019, 20019, '4000111122223349', 'Debit', '2029-01-31', 'hash_cvv19', 'Active'),
(9020, 20020, '4000111122223350', 'Debit', '2027-09-30', 'hash_cvv20', 'Active'),
(9021, 20021, '4000111122223351', 'Credit', '2028-07-31', 'hash_cvv21', 'Active'),
(9022, 20022, '4000111122223352', 'Debit', '2026-04-30', 'hash_cvv22', 'Active'),
(9023, 20023, '4000111122223353', 'Credit', '2027-05-31', 'hash_cvv23', 'Active'),
(9024, 20024, '4000111122223354', 'Debit', '2028-03-31', 'hash_cvv24', 'Active'),
(9025, 20025, '4000111122223355', 'Debit', '2026-08-31', 'hash_cvv25', 'Active');
select * from cards

# 1.Display allaccounts that have a balance greaterthan ₹50,000,sortedbybalancein descendingorder#
select  * from accounts where balance>=50000
select  * from customers
order by balance Desc;

#2.List all customers sorted by their account opening date#
select  a.customer_id,a.first_name,b.customer_id,b.account_id,b.opened_date
 from customers as a
 inner join accounts as b on a.customer_id=b.customer_id;
 #3.drop column last name#
alter table customers drop column last_name
#4.display all loan interest rate between 10% and 15%#
select * from loans where interest_rate between 10 and 15;
#5.identify how any car loans and personal loans#
SELECT loan_type, COUNT(*) AS total
FROM loans
WHERE loan_type IN ('car', 'personal')
GROUP BY loan_type;
#6.Retrieve customers whose names start with the letter ‘S’, sorted alphabetically#
select * from customers where first_name like "s%"
order by first_name asc;
#7.Show the last 10 recent transactions done across all accounts#
select * from transactions order by transaction_date desc limit 10;
#8.Show all transactions for a specific account number filtered by transaction type = 'deposit'#
select * from transactions where account_id and transaction_type="deposit";
#9.identify how many debit annd credit card active status#
Select card_type, 
count(*)  as status
from cards
where status="active" 
and card_type in ("debit", "credit")
group by 
card_type;
#10.find out min and max principal paid in loan payments#
select min(principal_paid) and max(principal_paid)
from loan_payments;
#11.identify loan payment smaller than 450 and interest greater than 150#
select * from loan_payments where amount_paid<450 and interest_paid>=150;
#12.count how many beneficiary each sub categories#
Select beneficiary_name, 
count(*) beneficiary_account_number
from beneficiaries
group by 
beneficiary_name; 
#13.Display loan details and show “Overdue” if due_date < CURRENT_DATE#
SELECT
    loan_id,
    customer_id,
    loan_type,
    principal_amount,
    interest_rate,
    start_date,
    status,
    DATE_ADD(start_date, 
        INTERVAL TIMESTAMPDIFF(MONTH, start_date, CURRENT_DATE) MONTH
    ) AS due_date,
    CASE 
        WHEN DATE_ADD(start_date,
            INTERVAL TIMESTAMPDIFF(MONTH, start_date, CURRENT_DATE) MONTH
        ) < CURRENT_DATE
        THEN 'Overdue'
        ELSE 'Not Overdue'
    END AS loan_status
FROM Loans;
#14.List all transactions with customer names and account types#
SELECT
    t.transaction_id,
    t.transaction_date,
    t.amount,
    c.customer_id,
    CONCAT(c.first_name, ' ') AS customer_name,
    a.account_type
FROM transactions AS t
JOIN accounts AS a
    ON t.account_id = a.account_id
JOIN customers AS c
    ON a.customer_id = c.customer_id;
#15.Show total loan amount taken by each customer with customer name (JOIN + GROUP BY)#
    SELECT
    c.customer_id,
    c.first_name AS customer_name,
    SUM(lp.amount_paid) AS total_loan_paid
FROM customers AS c
JOIN loans AS l
    ON c.customer_id = l.customer_id
JOIN loan_payments AS lp
    ON l.loan_id = lp.loan_id
GROUP BY
    c.customer_id,
    c.first_name;
    #16.“Medium Balance” if balance between 50,000 and 1,00,000#
    SELECT
    account_id,
    customer_id,
    balance,
    CASE
        WHEN balance BETWEEN 50000 AND 100000 THEN 'Medium Balance'
        ELSE 'Other Balance'
    END AS balance_category
FROM accounts;
#17“High Balance” if balance > 1,00,000.#
SELECT
    account_id,
    customer_id,
    balance,
    CASE
        WHEN balance > 100000 THEN 'High Balance'
        WHEN balance BETWEEN 50000 AND 100000 THEN 'Medium Balance'
        ELSE 'Low Balance'
    END AS balance_category
FROM accounts;
#18.Show number of transactions done per day.#
SELECT
    DATE(transaction_date) AS transaction_day,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY DATE(transaction_date)
ORDER BY transaction_day;
#19.List all customers who have open service requests along with the type of request and request date#
SELECT
    c.customer_id,
    c.first_name AS customer_name,
    sr.request_type,
    sr.request_date
FROM customers AS c
JOIN service_requests AS sr
    ON c.customer_id = sr.customer_id
WHERE sr.status = 'Open'
ORDER BY sr.request_date;
#20.Find the top 5 customers with the highest total deposit amounts in their accounts.#
SELECT
    c.customer_id,
    c.first_name AS customer_name,
    SUM(t.amount) AS total_deposit
FROM customers AS c
JOIN accounts AS a
    ON c.customer_id = a.customer_id
JOIN transactions AS t
    ON a.account_id = t.account_id
WHERE t.transaction_type = 'Deposit'
GROUP BY c.customer_id, c.first_name
ORDER BY total_deposit DESC
LIMIT 5;
#21.Show each customer’s card count grouped by status (Active, Blocked, Expired).#
SELECT
    c.customer_id,
    c.first_name AS customer_name,
    ca.status AS card_status,
    COUNT(ca.card_id) AS card_count
FROM customers AS c
JOIN accounts AS a
    ON c.customer_id = a.customer_id
JOIN cards AS ca
    ON a.account_id = ca.account_id
GROUP BY
    c.customer_id,
    c.first_name,
    ca.status
ORDER BY c.customer_id, ca.status;
#22.List all customers along with their beneficiaries (name and bank).#
SELECT
    c.customer_id,
    c.first_name AS customer_name,
    b.beneficiary_name,
    b.bank_name
FROM customers AS c
LEFT JOIN beneficiaries AS b
    ON c.customer_id = b.customer_id
ORDER BY c.customer_id, b.beneficiary_name;
#23.Show the number of transactions per day and the total amount transacted for each day.#
SELECT
    DATE(transaction_date) AS transaction_day,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY DATE(transaction_date)
ORDER BY transaction_day;
#24.Create a view that lists all active customers with their total account balance.#
CREATE VIEW Active_Customers_Balance AS
SELECT
    c.customer_id,
    c.first_name AS customer_name,
    SUM(a.balance) AS total_balance
FROM customers AS c
JOIN accounts AS a
    ON c.customer_id = a.customer_id
WHERE a.account_status = 'Active'
GROUP BY c.customer_id, c.first_name;
SELECT * FROM Active_Customers_Balance;
#25.Create a view showing all loans with the customer name and loan type.#
CREATE VIEW Customer_Loans AS
SELECT
    l.loan_id,
    c.customer_id,
    c.first_name AS customer_name,
    l.loan_type,
    l.principal_amount,
    l.interest_rate,
    l.start_date,
    l.status
FROM loans AS l
JOIN customers AS c
    ON l.customer_id = c.customer_id;
    SELECT * FROM Customer_Loans;
    #26.Write a procedure GetCustomerLoans that returns all loans for a given customer, including loan type, principal, and status.#
    DELIMITER $$

CREATE PROCEDURE GetCustomerLoans(IN cust_id INT)
BEGIN
    SELECT
        l.loan_id,
        l.loan_type,
        l.principal_amount,
        l.status
    FROM loans AS l
    WHERE l.customer_id = customer_id;
END $$

DELIMITER ;

    