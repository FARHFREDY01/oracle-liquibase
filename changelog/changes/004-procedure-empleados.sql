--liquibase formatted sql

--changeset admin:4 runOnChange:true endDelimiter:/
CREATE OR REPLACE PROCEDURE obtener_empleados AS
BEGIN
    FOR emp IN (SELECT nombre, cargo FROM empleados) LOOP
        DBMS_OUTPUT.PUT_LINE('Empleado: ' || emp.nombre || ' - ' || emp.cargo);
    END LOOP;
END;
/
--rollback DROP PROCEDURE obtener_empleados;
