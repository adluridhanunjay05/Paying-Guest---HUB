CREATE TABLE tenants (
    tenant_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(20),
    emergency_contact VARCHAR(15),
    permanent_address TEXT,
    occupation VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_tenants_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT uq_tenant_user
        UNIQUE (user_id),

    CONSTRAINT chk_tenant_gender
        CHECK (
            gender IS NULL OR
            gender IN ('MALE', 'FEMALE', 'OTHER', 'PREFER_NOT_TO_SAY')
        ),

    INDEX idx_tenant_user (user_id)
);