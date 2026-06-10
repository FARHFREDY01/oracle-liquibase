--liquibase formatted sql

--changeset admin:2
CREATE TABLE productos (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR2(100),
    precio NUMBER(10,2),
    stock NUMBER
);
--rollback DROP TABLE productos;
