--liquibase formatted sql

--changeset admin:4 runOnChange:true endDelimiter:/
CREATE OR REPLACE PROCEDURE obtener_empleados AS
BEGIN
    FOR emp IN (SELECT nombre, cargo, fecha_ingreso FROM empleados) LOOP
        DBMS_OUTPUT.PUT_LINE('Empleado: ' || emp.nombre || 
                             ' - Cargo: ' || emp.cargo ||
                             ' - Ingreso: ' || emp.fecha_ingreso);
    END LOOP;
END;
/
--rollback DROP PROCEDURE obtener_empleados;
