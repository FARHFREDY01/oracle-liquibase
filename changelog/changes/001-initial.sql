--liquibase formatted sql

--changeset admin:1
CREATE TABLE empleados (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR2(100),
    cargo VARCHAR2(100),
    fecha_ingreso DATE
);

--rollback DROP TABLE empleados;
