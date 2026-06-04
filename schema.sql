-- USERS TABLE

CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    external_user_id VARCHAR(100) NOT NULL UNIQUE,
    xoxoday_user_id VARCHAR(100) UNIQUE,
    points_balance BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP
);

--TRANSACTIONS TABLE

CREATE TABLE transactions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    reference_id VARCHAR(100) NOT NULL UNIQUE,
    idempotency_key VARCHAR(100) NOT NULL UNIQUE,
    transaction_type ENUM('CREDIT','DEBIT') NOT NULL,
    points BIGINT NOT NULL,
    status ENUM('PENDING','COMPLETED','FAILED') NOT NULL,
    xoxoday_transaction_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_transactions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
);

--REDEMPTIONS TABLE

CREATE TABLE redemptions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    redemption_id VARCHAR(100) NOT NULL UNIQUE,
    user_id BIGINT NOT NULL,
    product_id VARCHAR(100) NOT NULL,
    idempotency_key VARCHAR(100) NOT NULL UNIQUE,
    points_redeemed BIGINT NOT NULL,
    status ENUM('PENDING','PROCESSING','COMPLETED','FAILED') NOT NULL,
    xoxoday_order_id VARCHAR(100),
    voucher_code TEXT,
    voucher_url TEXT,
    error_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_redemptions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
);

-- USERS INDEXES

CREATE INDEX idx_external_user_id ON users(external_user_id);
CREATE INDEX idx_xoxoday_user_id ON users(xoxoday_user_id);

-- TRANSACTIONS INDEXES

CREATE INDEX idx_user_id ON transactions(user_id);
CREATE INDEX idx_reference_id ON transactions(reference_id);
CREATE INDEX idx_idempotency_key ON transactions(idempotency_key);
CREATE INDEX idx_status ON transactions(status);

-- REDEMPTIONS INDEXES

CREATE INDEX idx_redemption_id ON redemptions(redemption_id);
CREATE INDEX idx_user_id_redemptions ON redemptions(user_id);
CREATE INDEX idx_status_redemptions ON redemptions(status);
CREATE INDEX idx_idempotency_key_redemptions ON redemptions(idempotency_key);    

 