--liquibase formatted sql

--changeset admin:3
INSERT INTO empleados (nombre, cargo, fecha_ingreso) VALUES ('Juan Perez', 'Desarrollador', SYSDATE);
INSERT INTO empleados (nombre, cargo, fecha_ingreso) VALUES ('Maria Lopez', 'DBA', SYSDATE);
INSERT INTO empleados (nombre, cargo, fecha_ingreso) VALUES ('Carlos Torres', 'DevOps', SYSDATE);

INSERT INTO productos (nombre, precio, stock) VALUES ('Laptop', 1500.00, 10);
INSERT INTO productos (nombre, precio, stock) VALUES ('Mouse', 25.00, 50);
INSERT INTO productos (nombre, precio, stock) VALUES ('Teclado', 45.00, 30);

COMMIT;
--rollback DELETE FROM empleados WHERE nombre IN ('Juan Perez','Maria Lopez','Carlos Torres');
--rollback DELETE FROM productos WHERE nombre IN ('Laptop','Mouse','Teclado');
