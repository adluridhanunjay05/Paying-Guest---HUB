CREATE TABLE menu_items (
    item_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    menu_id BIGINT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    quantity_description VARCHAR(100),

    CONSTRAINT fk_items_menu
        FOREIGN KEY (menu_id)
        REFERENCES food_menus(menu_id)
        ON DELETE CASCADE,

    INDEX idx_items_menu (menu_id)
);