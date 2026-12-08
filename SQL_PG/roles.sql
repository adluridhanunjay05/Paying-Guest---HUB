CREATE TABLE roles (
    role_id BIGINT AUTO_INCREMENT,
    role_name VARCHAR(30) NOT NULL,
    description VARCHAR(255),

    CONSTRAINT pk_roles
        PRIMARY KEY (role_id),

    CONSTRAINT uq_roles_name
        UNIQUE (role_name)
);