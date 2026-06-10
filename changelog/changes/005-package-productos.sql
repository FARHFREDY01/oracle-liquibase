--liquibase formatted sql

--changeset admin:5 runOnChange:true endDelimiter:/
CREATE OR REPLACE PACKAGE pkg_productos AS
    PROCEDURE listar_productos;
    FUNCTION total_stock RETURN NUMBER;
END pkg_productos;
/

--changeset admin:6 runOnChange:true endDelimiter:/
CREATE OR REPLACE PACKAGE BODY pkg_productos AS

    PROCEDURE listar_productos AS
    BEGIN
        FOR prod IN (SELECT nombre, precio, stock FROM productos) LOOP
            DBMS_OUTPUT.PUT_LINE('Producto: ' || prod.nombre || ' Precio: ' || prod.precio);
        END LOOP;
    END;

    FUNCTION total_stock RETURN NUMBER AS
        v_total NUMBER;
    BEGIN
        SELECT SUM(stock) INTO v_total FROM productos;
        RETURN v_total;
    END;

END pkg_productos;
/
--rollback DROP PACKAGE pkg_productos;
