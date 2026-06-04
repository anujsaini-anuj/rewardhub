-- TEST:1 Duplicate external_user_id
 
INSERT INTO users (external_user_id, xoxoday_user_id, points_balance)
VALUES ('user1', 'xoxo1', 100);

INSERT INTO users (external_user_id, xoxoday_user_id, points_balance)
VALUES ('user1', 'xoxo2', 200);

-- Expected Result: Duplicate entry error


-- TEST2: Duplicate idempotency_key(Transactions)

INSERT INTO transactions
(user_id, reference_id, idempotency_key, transaction_type, points, status)
VALUES (1, 'ref1', 'idem1', 'CREDIT', 50, 'PENDING');

INSERT INTO transactions
(user_id, reference_id, idempotency_key, transaction_type, points, status)
VALUES (1, 'ref2', 'idem1', 'CREDIT', 60, 'PENDING');

-- Expected Result: Duplicate entry error


-- TEST3: Invalid Foreign Key

INSERT INTO transactions
(user_id, reference_id, idempotency_key, transaction_type, points, status)
VALUES (999, 'ref3', 'idem3', 'DEBIT', 20, 'PENDING');

-- Expected Result: Foreign Key constraint fails