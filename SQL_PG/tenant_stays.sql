CREATE TABLE tenant_stays (
    stay_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    pg_id BIGINT NOT NULL,
    room_id BIGINT NOT NULL,
    bed_id BIGINT NOT NULL,
    joining_date DATE NOT NULL,
    leaving_date DATE,
    rent_type VARCHAR(20) NOT NULL,
    monthly_base_amount DECIMAL(10,2),
    daily_rent_amount DECIMAL(10,2),
    security_deposit DECIMAL(10,2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'ACTIVE',

    CONSTRAINT fk_stays_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(tenant_id),

    CONSTRAINT fk_stays_pg
        FOREIGN KEY (pg_id)
        REFERENCES pg_properties(pg_id),

    CONSTRAINT fk_stays_room_pg
        FOREIGN KEY (room_id, pg_id)
        REFERENCES rooms(room_id, pg_id),

    CONSTRAINT fk_stays_bed_room
        FOREIGN KEY (bed_id, room_id)
        REFERENCES beds(bed_id, room_id),

    CONSTRAINT uq_stay_reference
        UNIQUE (stay_id, tenant_id, pg_id),

    CONSTRAINT chk_rent_type
        CHECK (rent_type IN ('MONTHLY', 'DAILY')),

    CONSTRAINT chk_stay_status
        CHECK (status IN ('ACTIVE', 'COMPLETED', 'CANCELLED')),

    CONSTRAINT chk_stay_dates
        CHECK (leaving_date IS NULL OR leaving_date >= joining_date),

    CONSTRAINT chk_stay_rent
        CHECK (
            (rent_type = 'MONTHLY'
                AND monthly_base_amount IS NOT NULL
                AND monthly_base_amount >= 0)
            OR
            (rent_type = 'DAILY'
                AND daily_rent_amount IS NOT NULL
                AND daily_rent_amount >= 0)
        ),

    CONSTRAINT chk_security_deposit
        CHECK (security_deposit >= 0),

    INDEX idx_stays_tenant (tenant_id),
    INDEX idx_stays_pg (pg_id),
    INDEX idx_stays_room (room_id),
    INDEX idx_stays_bed (bed_id),
    INDEX idx_stays_status (status)
);