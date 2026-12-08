CREATE TABLE beds (
    bed_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    room_id BIGINT NOT NULL,
    bed_number VARCHAR(20) NOT NULL,
    status VARCHAR(20) DEFAULT 'AVAILABLE',

    CONSTRAINT fk_beds_room
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CONSTRAINT uq_bed_number
        UNIQUE (room_id, bed_number),

    CONSTRAINT uq_bed_room
        UNIQUE (bed_id, room_id),

    CONSTRAINT chk_bed_status
        CHECK (status IN ('AVAILABLE', 'OCCUPIED', 'MAINTENANCE')),

    INDEX idx_beds_room (room_id)
);