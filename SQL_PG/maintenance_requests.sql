CREATE TABLE maintenance_requests (
    maintenance_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    pg_id BIGINT NOT NULL,
    room_id BIGINT,
    tenant_id BIGINT,
    issue_title VARCHAR(150) NOT NULL,
    issue_description TEXT,
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    status VARCHAR(30) DEFAULT 'OPEN',
    reported_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    resolved_date DATETIME,
    maintenance_cost DECIMAL(10,2) DEFAULT 0.00,

    CONSTRAINT fk_maintenance_pg
        FOREIGN KEY (pg_id)
        REFERENCES pg_properties(pg_id),

    CONSTRAINT fk_maintenance_room
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CONSTRAINT fk_maintenance_tenant
        FOREIGN KEY (tenant_id)
        REFERENCES tenants(tenant_id),

    CONSTRAINT chk_maintenance_priority
        CHECK (
            priority IN (
                'LOW',
                'MEDIUM',
                'HIGH',
                'URGENT'
            )
        ),

    CONSTRAINT chk_maintenance_status
        CHECK (
            status IN (
                'OPEN',
                'IN_PROGRESS',
                'RESOLVED',
                'CLOSED'
            )
        ),

    CONSTRAINT chk_maintenance_cost
        CHECK (maintenance_cost >= 0),

    INDEX idx_maintenance_pg (pg_id),
    INDEX idx_maintenance_room (room_id),
    INDEX idx_maintenance_tenant (tenant_id),
    INDEX idx_maintenance_status (status)
);