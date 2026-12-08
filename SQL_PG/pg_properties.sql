CREATE TABLE pg_properties (
    pg_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    owner_id BIGINT NOT NULL,
    pg_name VARCHAR(150) NOT NULL,
    description TEXT,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    pincode VARCHAR(10),
    contact_number VARCHAR(15),
    total_rooms INT,
    total_beds INT,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_pg_owner
        FOREIGN KEY (owner_id)
        REFERENCES users(user_id),

    CONSTRAINT chk_pg_status
        CHECK (status IN ('ACTIVE', 'INACTIVE')),

    CONSTRAINT chk_pg_rooms
        CHECK (total_rooms IS NULL OR total_rooms >= 0),

    CONSTRAINT chk_pg_beds
        CHECK (total_beds IS NULL OR total_beds >= 0),

    INDEX idx_pg_owner (owner_id),
    INDEX idx_pg_city (city)
);