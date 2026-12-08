CREATE TABLE payments (
    payment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    stay_id BIGINT NOT NULL,
    tenant_id BIGINT NOT NULL,
    pg_id BIGINT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_for_month VARCHAR(20),
    payment_mode VARCHAR(30) NOT NULL,
    transaction_reference VARCHAR(100),
    payment_status VARCHAR(20) DEFAULT 'PENDING',
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payments_stay
        FOREIGN KEY (stay_id, tenant_id, pg_id)
        REFERENCES tenant_stays(stay_id, tenant_id, pg_id),

    CONSTRAINT chk_payment_amount
        CHECK (amount > 0),

    CONSTRAINT chk_payment_mode
        CHECK (
            payment_mode IN (
                'CASH',
                'UPI',
                'BANK_TRANSFER',
                'OTHER'
            )
        ),

    CONSTRAINT chk_payment_status
        CHECK (
            payment_status IN (
                'PAID',
                'PENDING',
                'FAILED'
            )
        ),

    INDEX idx_payments_stay (stay_id),
    INDEX idx_payments_tenant (tenant_id),
    INDEX idx_payments_pg (pg_id),
    INDEX idx_payments_date (payment_date)
);