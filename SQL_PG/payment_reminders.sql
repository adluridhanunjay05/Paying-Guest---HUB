CREATE TABLE payment_reminders (
    reminder_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    stay_id BIGINT NOT NULL,
    tenant_id BIGINT NOT NULL,
    due_date DATE NOT NULL,
    reminder_date DATETIME NOT NULL,
    reminder_message TEXT,
    status VARCHAR(20) DEFAULT 'SCHEDULED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_reminders_stay
        FOREIGN KEY (stay_id)
        REFERENCES tenant_stays(stay_id),

    CONSTRAINT chk_reminder_status
        CHECK (
            status IN (
                'SCHEDULED',
                'SENT',
                'FAILED',
                'CANCELLED'
            )
        ),

    INDEX idx_reminders_stay (stay_id),
    INDEX idx_reminders_tenant (tenant_id),
    INDEX idx_reminders_due_date (due_date),
    INDEX idx_reminders_status (status)

) ENGINE=InnoDB;