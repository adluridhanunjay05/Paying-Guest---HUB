CREATE TABLE food_menus (
    menu_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    pg_id BIGINT NOT NULL,
    menu_date DATE NOT NULL,
    meal_type VARCHAR(30) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_menus_pg
        FOREIGN KEY (pg_id)
        REFERENCES pg_properties(pg_id),

    CONSTRAINT uq_pg_daily_meal
        UNIQUE (pg_id, menu_date, meal_type),

    CONSTRAINT chk_meal_type
        CHECK (
            meal_type IN (
                'BREAKFAST',
                'LUNCH',
                'SNACKS',
                'DINNER'
            )
        ),

    INDEX idx_menus_pg (pg_id),
    INDEX idx_menus_date (menu_date)
);