CREATE TABLE rooms (
    room_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    pg_id BIGINT NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    room_type VARCHAR(30) NOT NULL,
    capacity INT NOT NULL,
    monthly_rent DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'AVAILABLE',

    CONSTRAINT fk_rooms_pg
        FOREIGN KEY (pg_id)
        REFERENCES pg_properties(pg_id),

    CONSTRAINT uq_room_number
        UNIQUE (pg_id, room_number),

    CONSTRAINT uq_room_pg
        UNIQUE (room_id, pg_id),

    CONSTRAINT chk_room_capacity
        CHECK (capacity > 0),

    CONSTRAINT chk_room_rent
        CHECK (monthly_rent IS NULL OR monthly_rent >= 0),

    CONSTRAINT chk_room_status
        CHECK (status IN ('AVAILABLE', 'FULL', 'MAINTENANCE')),

    INDEX idx_rooms_pg (pg_id)
);